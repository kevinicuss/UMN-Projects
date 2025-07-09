# This pipeline is well-structured for processing hyperspectral images in a batch format and extracting meaningful spectral data for each detected seed. 
# The data is saved in an easy-to-analyze format (CSV), making it suitable for further statistical or machine learning analyses.

from PIL import Image  # Optional, can be removed if not used elsewhere.
import matplotlib.pyplot as plt
import spectral.io.envi as envi
import spectral as spy
from scipy import ndimage
import numpy as np
import pandas as pd
import os
from sklearn.model_selection import train_test_split
from skimage.filters import threshold_otsu
from skimage.morphology import binary_erosion, binary_dilation
from skimage.measure import regionprops
import glob
import plotly.graph_objects as go


#spectral.settings.envi_support_nonlowercase_params = True


# Define the directory path
directory_path = '/Volumes/Extreme SSD/conrad_test/conrad_june_2024'
header_written = False

# Get a list of all .raw files in the directory
file_list = glob.glob(f'{directory_path}/*.raw')

# Loop through each file
for file in file_list:
    # Get the file name without extension
    file_name = os.path.basename(file)
    file_name, _ = os.path.splitext(file_name)
    
    # Set the file paths
    im_path = file
    white_path = f'/Volumes/Extreme SSD/conrad_test/white/white_060624.raw'
    dark_path = f'/Volumes/Extreme SSD/conrad_test/dark/dark_060524.raw'
    
    # Strip the '.raw' extension and prepare file names
    im_path_1 = im_path.rstrip(".raw")
    white_path_1 = white_path.rstrip(".raw")
    dark_path_1 = dark_path.rstrip(".raw")
    
    # Parse header files
    hdr_data = parse_header(f'{im_path_1}.hdr')
    image = envi.open(f'{im_path_1}.hdr', f'{im_path_1}.raw')
    white = envi.open(f'{white_path_1}.hdr', f'{white_path_1}.raw')
    dark = envi.open(f'{dark_path_1}.hdr', f'{dark_path_1}.raw')
    
    # Show RGB image
    wavelengths = np.array(hdr_data['Wavelength'])
    r = np.abs(wavelengths - 668).argmin()  # red
    g = np.abs(wavelengths - 541).argmin()  # green
    b = np.abs(wavelengths - 470).argmin()  # blue
    rgb = image[:, :, [r, g, b]]  # isolate rgb wavelengths
    rgb = (rgb - rgb.min()) / (rgb.max() - rgb.min() + np.finfo(float).eps)
    rgb = exposure.equalize_adapthist(rgb)
    #plt.imshow(rgb)
    #plt.show()
    
    # Normalize with white and dark reference
    image = image.load()
    white = white.load()
    dark = dark.load()
    epsilon = np.finfo(float).eps  # A small constant to prevent division by zero
    image = image.astype(float)
    white = white.astype(float).mean(axis=0)
    dark = dark.astype(float).mean(axis=0)

    image_norm = (image - dark) / (white - dark)

    #print(f"Image dimensions: {image.shape}")
    normalized_image = (image - dark.mean(axis=0)) / (white.mean(axis=0) - dark.mean(axis=0))

    # Detect seeds
    greyscale = image_norm[:, :, (r, g, b)].mean(axis=2)
    threshold = threshold_otsu(greyscale)
    bw = binary_erosion(greyscale > threshold)

    # plt.imshow(bw, cmap='binary_r')
    # plt.show()

    binary_dilated = bw

    # Label individual seeds
    labeled, n_obj = ndimage.label(binary_dilated)
    print(f"Number of objects: {n_obj}")

            # Assume labeled is the labeled image array with individual objects labeled with unique integers
    regions = regionprops(labeled)

    # Get centroids of each region
    centroids = np.array([prop.centroid for prop in regions])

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
    for i in range(len(row_breaks)-1):
        row = sorted_by_y[row_breaks[i]:row_breaks[i+1]]
        row_sorted = sorted(row, key=lambda x: x[1])
        sorted_centroids.extend(row_sorted)

    # Plot the labels on the image
    # plt.imshow(binary_dilated, cmap='gray')

    # Plot each seed's label number next to it in sorted order
    for i, centroid in enumerate(sorted_centroids, 1):
        plt.text(centroid[1], centroid[0], str(i), color='cyan', size=8, ha='center', va='center')

    # plt.axis('off')
    # plt.show()
    seed_numbers = list(range(1, len(sorted_centroids) + 1))

        # Assume labeled is the labeled image array with individual objects labeled with unique integers
    regions = regionprops(labeled)

    # Get centroids of each region
    centroids = np.array([prop.centroid for prop in regions])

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
    for i in range(len(row_breaks)-1):
        row = sorted_by_y[row_breaks[i]:row_breaks[i+1]]
        row_sorted = sorted(row, key=lambda x: x[1])
        sorted_centroids.extend(row_sorted)

    # Plot the labels on the image
    plt.imshow(binary_dilated, cmap='gray')

    # Plot each seed's label number next to it in sorted order
    for i, centroid in enumerate(sorted_centroids, 1):
        plt.text(centroid[1], centroid[0], str(i), color='cyan', size=8, ha='center', va='center')

    # plt.axis('off')
    # plt.show()

    #seed_numbers = list(range(1, len(sorted_centroids) + 1))

    # Create a DataFrame
    df_seeds = pd.DataFrame(sorted_centroids, columns=['Centroid_Y', 'Centroid_X'])

    # Add the seed numbers as a new column
    df_seeds['Seed_Number'] = seed_numbers

    # Average the pixels in each seed
    seed_avs = np.zeros((n_obj, 580))
    for i in range(1, n_obj+1):
        seed_loc = np.where(labeled==i)
        seed = image_norm[seed_loc]
        seed_avs[i-1, :] = seed.mean(0)

    # Put in dataframe with wavelength info
    seed_df = pd.DataFrame(data=seed_avs, columns=wavelengths)
    seed_df.insert(0, 'seed_num', range(1, n_obj + 1))

    seed_df.head()
    #seeds_av.drop(columns=['seed_num'])

    df_no_outliers = seed_df

    transposed_df = df_no_outliers.transpose().reset_index()

    fig = go.Figure()

     # Iterate over each column in the transposed dataframe with an enumeration for label tracking
    for seed_num, col in zip(df_no_outliers['seed_num'], transposed_df.columns[1:]):
        fig.add_trace(
            go.Scatter(x=transposed_df['index'],
                       y=transposed_df[col],
                       mode='lines',
                       name=str(seed_num))  # Use the seed_num values for naming the traces
        )


    #seeds_df_g = seed_df.drop(columns=['seed_num'])

    file_name_with_extension = os.path.basename(im_path)
    file_name, _ = os.path.splitext(file_name_with_extension)

    #print(file_name)
    # Setting a spectral configuration
    spy.settings.envi_support_nonlowercase_params = True

    filename = file_name

    def filename_to_dataframe(filename, num_rows):
        # Split the filename on the underscore character
        parts = filename.split('_')
        
        # If the filename has three parts, the 'side' is missing
        if len(parts) == 3:
            parts.insert(2, None)  # Insert None in the third position for 'side'
            parts[3] = parts[3].split('.')[0]  # Split the date from the file extension
        
        # If the filename has four parts, split the date from the file extension
        if len(parts) == 4:
            parts[3] = parts[3].split('.')[0]
        
        # Create a dictionary with the parts
        data = {
            'genotype': [parts[0]] * num_rows,
            'timepoint': [parts[1]] * num_rows,
            'side': [parts[2]] * num_rows,
            'stage': [parts[3]] * num_rows,
            'date': [parts[4]] * num_rows
        }

     # Convert the dictionary to a pandas DataFrame
        df = pd.DataFrame(data)
        
        return df



    hyperspectral_df = df_no_outliers

    num_rows = len(hyperspectral_df)
    df = filename_to_dataframe(filename, num_rows)

    # Now, combine the file info DataFrame with the hyperspectral DataFrame
    combined_df = pd.concat([df, hyperspectral_df], axis=1)
    combined_df.head()
# Write DataFrame to CSV, managing the header
    if not header_written:
        combined_df.to_csv('/Users/propst/Desktop/kp_seed_raw_june_2024.csv', mode='a', header=True, index=False)
        header_written = True
    else:
        combined_df.to_csv('/Users/propst/Desktop/kp_seed_raw_june_2024.csv', mode='a', header=False, index=False)
