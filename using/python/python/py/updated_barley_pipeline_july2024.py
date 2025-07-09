import os
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from skimage import io, color, filters, morphology, measure
from skimage.filters import threshold_otsu
from skimage.morphology import binary_erosion
from skimage.measure import regionprops
from scipy import ndimage
import spectral.io.envi as envi
import spectral as spy

# Helper function to parse header (assuming it's in util.ParseHeader)
from util.ParseHeader import parse_header

# Define paths
path = '/Volumes/Extreme SSD/conrad_test/conrad_dec/'
june_germination_path = os.path.join(path, 'germination')
white_path = os.path.join(june_germination_path, 'calibration/white_120524')
dark_path = os.path.join(june_germination_path, 'calibration/dark_120524')

# Set ENVI settings
spy.settings.envi_support_nonlowercase_params = True

# Load calibration images
white_hdr = parse_header(f'{white_path}.hdr')
dark_hdr = parse_header(f'{dark_path}.hdr')
white = envi.open(f'{white_path}.hdr', f'{white_path}.raw').load()
dark = envi.open(f'{dark_path}.hdr', f'{dark_path}.raw').load()
white = white.mean(axis=0)
dark = dark.mean(axis=0)

# Function to process each image
def process_image(im_path, file_info):
    hdr_data = parse_header(f'{im_path}.hdr')
    image = envi.open(f'{im_path}.hdr', f'{im_path}.raw').load()

    # Normalize with white and dark reference
    image_norm = (image - dark) / (white - dark)

    # Get indices of wavelengths closest to RGB
    wavelengths = np.array(hdr_data['Wavelength'])
    r = np.abs(wavelengths - 668).argmin()  # red
    g = np.abs(wavelengths - 541).argmin()  # green
    b = np.abs(wavelengths - 470).argmin()  # blue

    # Detect seeds
    greyscale = image_norm[:, :, (r, g, b)].mean(axis=2)
    threshold = threshold_otsu(greyscale)
    bw = binary_erosion(greyscale > threshold)

    # Apply binary dilation
    binary_dilated = morphology.binary_dilation(bw)

    # Label connected components
    label_image = measure.label(binary_dilated)

    # Filter out small objects
    min_size = 100  # Set the minimum size threshold
    filtered_image = morphology.remove_small_objects(label_image, min_size)

    # Convert filtered image back to binary
    filtered_binary = filtered_image > 0

    # Label individual seeds
    labeled, n_obj = ndimage.label(filtered_binary)

    # Calculate region properties
    regions = regionprops(labeled)

    # Filtering criteria
    min_area = 20  # Minimum area to consider

    # Filter regions by area
    filtered_regions = [region for region in regions if region.area > min_area]

    # Get centroids of each region
    centroids = np.array([prop.centroid for prop in filtered_regions])

    # Sort centroids top to bottom by y-coordinate
    sorted_by_y = sorted(centroids, key=lambda x: x[0])

    # Determine row breaks by analyzing y-coordinate differences
    row_breaks = [0]
    row_tolerance = 15  # This value may need to be adjusted based on seed distribution
    for i in range(1, len(sorted_by_y)):
        if (sorted_by_y[i][0] - sorted_by_y[i-1][0]) > row_tolerance:
            row_breaks.append(i)
    row_breaks.append(len(sorted_by_y))

    # Sort centroids within each row left to right by x-coordinate
    sorted_centroids = []
    for i in range(len(row_breaks) - 1):
        row = sorted_by_y[row_breaks[i]:row_breaks[i+1]]
        row_sorted = sorted(row, key=lambda x: x[1])
        sorted_centroids.extend(row_sorted)

    # Find the center location of each of the detected seeds to find location of seeds on the board.
    seed_numbers = list(range(1, len(sorted_centroids) + 1))

    # Create a DataFrame
    df_seeds = pd.DataFrame(sorted_centroids, columns=['Centroid_Y', 'Centroid_X'])

    # Add the seed numbers as a new column
    df_seeds['Seed_Number'] = seed_numbers

    # Add file information columns before seed_num
    for key, value in file_info.items():
        df_seeds.insert(0, key, value)

    # Average the pixels in each seed
    seed_avs = np.zeros((len(filtered_regions), image_norm.shape[2]))

    for i, region in enumerate(filtered_regions, start=1):
        seed_loc = np.where(labeled == region.label)
        seed = image_norm[seed_loc]

        if seed.size > 0:
            # Ensure the mean is calculated correctly across the appropriate axis
            seed_mean = seed.mean(axis=0)

            # Assign only if the shapes match
            if seed_mean.shape == (image_norm.shape[2],):
                seed_avs[i - 1, :] = seed_mean
            else:
                print(f"Region {i} mean shape mismatch: {seed_mean.shape}")
        else:
            print(f'Region {i} is empty.')

    # Put in dataframe with wavelength info
    seed_df = pd.DataFrame(data=seed_avs, columns=wavelengths)
    seed_df.insert(0, 'seed_num', range(1, len(filtered_regions) + 1))

    # Add file information columns before seed_num
    for key, value in file_info.items():
        seed_df.insert(0, key, value)

    return df_seeds, seed_df

# Function to extract file information
def extract_file_info(filename):
    parts = filename.split('_')
    file_info = {
        'genotype': parts[0],
        'timepoint': parts[1],
        'date': parts[2],
        'stage': parts[3],
        'side': parts[4],
        #'rep': parts[5].split('.')[0]  # Remove file extension
    }
    return file_info

# Iterate over all .raw files in the directory
all_seeds_df = []
all_hyperspectral_df = []

for file in os.listdir(june_germination_path):
    if file.endswith('.raw'):
        file_info = extract_file_info(file)
        im_path = os.path.join(june_germination_path, file[:-4])  # Remove the .raw extension
        df_seeds, seed_df = process_image(im_path, file_info)
        all_seeds_df.append(df_seeds)
        all_hyperspectral_df.append(seed_df)

# Combine all dataframes
combined_seeds_df = pd.concat(all_seeds_df, ignore_index=True)
combined_hyperspectral_df = pd.concat(all_hyperspectral_df, ignore_index=True)

#Save the combined dataframes to CSV files
combined_seeds_df.to_csv('combined_seeds_dec.csv', index=False)
combined_hyperspectral_df.to_csv('combined_hyperspectral_dec.csv', index=False)

# print('Processing complete. Combined data saved to CSV files.')
