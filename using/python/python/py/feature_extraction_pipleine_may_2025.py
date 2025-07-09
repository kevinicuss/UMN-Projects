from PIL import Image
import matplotlib.pyplot as plt
import spectral.io.envi as envi
import spectral as spy
from scipy import ndimage
import numpy as np
import pandas as pd
import sys
import os
import glob
import csv
from pathlib import Path
import plotly.graph_objects as go
from skimage.filters import threshold_otsu
from skimage import exposure
from skimage.morphology import binary_erosion
from skimage.measure import regionprops
from util.ParseHeader import parse_header
from util.Preprocess import preprocess

# Enable non-lowercase support in spectral ENVI headers
spy.settings.envi_support_nonlowercase_params = True

# Define file paths
header_written = False
visualized = False
directory_path = '/Volumes/Extreme SSD/conrad_test/conrad_fall_2023/conrad_2023/Sept'
file_list = glob.glob(f'{directory_path}/*.raw')
white_path = '/Volumes/Extreme SSD/conrad_test/white/white_100523.raw'
dark_path = '/Volumes/Extreme SSD/conrad_test/dark/dark_100523.raw'

# Helper function to parse filename metadata
def filename_to_dataframe(filename, num_rows):
    parts = filename.split('_')

    if len(parts) < 6:
        parts += ['a']  # Default for rep if missing

    if len(parts) >= 3:
        parts[2] = parts[2].split('.')[0]  # Strip file extension from date

    while len(parts) < 6:
        parts.append('')  # Pad any other missing fields

    data = {
        'genotype': [parts[0]] * num_rows,
        'timepoint': [parts[1]] * num_rows,
        'date': [parts[2]] * num_rows,
        'stage': [parts[3]] * num_rows,
        'side': [parts[4]] * num_rows,
        'rep': [parts[5]] * num_rows
    }

    return pd.DataFrame(data)

# Process each file
for file in file_list:
    file_name = os.path.splitext(os.path.basename(file))[0]
    print(file_name)

    # Load spectral data
    hdr_data = parse_header(f'{os.path.splitext(file)[0]}.hdr')
    image = envi.open(f'{os.path.splitext(file)[0]}.hdr', file).load()
    white = envi.open(f'{os.path.splitext(white_path)[0]}.hdr', white_path).load().astype(float).mean(axis=0)
    dark = envi.open(f'{os.path.splitext(dark_path)[0]}.hdr', dark_path).load().astype(float).mean(axis=0)

    image = image.astype(float)
    image_norm = (image - dark) / (white - dark + np.finfo(float).eps)

    # Create RGB composite
    wavelengths = np.array(hdr_data['Wavelength'])
    r, g, b = [np.abs(wavelengths - wl).argmin() for wl in [668, 541, 470]]
    rgb = image[:, :, [r, g, b]]
    rgb = (rgb - rgb.min()) / (rgb.max() - rgb.min() + np.finfo(float).eps)
    rgb = exposure.equalize_adapthist(rgb)

    # Binarize and segment seeds
    greyscale = image_norm[:, :, [r, g, b]].mean(axis=2)
    threshold = threshold_otsu(greyscale)
    binary_dilated = binary_erosion(greyscale > threshold)

    # Label connected components
    labeled, n_obj = ndimage.label(binary_dilated)
    print(f"Initial number of objects: {n_obj}")

    # Area filter
    min_area = 40
    filtered_label = np.zeros_like(labeled)
    new_label = 1
    for region in regionprops(labeled):
        if region.area >= min_area:
            for coord in region.coords:
                filtered_label[coord[0], coord[1]] = new_label
            new_label += 1

    labeled = filtered_label
    n_obj = new_label - 1
    print(f"Filtered number of objects (area ≥ {min_area} px): {n_obj}")

    # Extract and sort centroids
    regions = regionprops(labeled)
    centroids = np.array([prop.centroid for prop in regions])
    sorted_by_y = sorted(centroids, key=lambda x: x[0])

    row_breaks = [0]
    row_tolerance = 15
    for i in range(1, len(sorted_by_y)):
        if (sorted_by_y[i][0] - sorted_by_y[i - 1][0]) > row_tolerance:
            row_breaks.append(i)
    row_breaks.append(len(sorted_by_y))

    sorted_centroids = []
    for i in range(len(row_breaks) - 1):
        row = sorted_by_y[row_breaks[i]:row_breaks[i + 1]]
        sorted_centroids.extend(sorted(row, key=lambda x: x[1]))

    seed_numbers = list(range(1, len(sorted_centroids) + 1))
    df_seeds = pd.DataFrame(sorted_centroids, columns=['Centroid_Y', 'Centroid_X'])
    df_seeds['Seed_Number'] = seed_numbers

    # Extract spectral data per seed
    seed_avs = np.zeros((n_obj, image.shape[2]))
    for i in range(1, n_obj + 1):
        seed_loc = np.where(labeled == i)
        seed = image_norm[seed_loc]
        seed_avs[i - 1, :] = seed.mean(0)

    seed_df = pd.DataFrame(data=seed_avs, columns=wavelengths)
    seed_df.insert(0, 'seed_num', range(1, n_obj + 1))

    # Visualize reflectance for the first image only
    if not visualized:
        transposed_df = seed_df.transpose().reset_index()
        fig = go.Figure()
        for seed_num, col in zip(seed_df['seed_num'], transposed_df.columns[1:]):
            fig.add_trace(go.Scatter(x=transposed_df['index'], y=transposed_df[col], mode='lines', name=str(seed_num)))
        fig.show()
        visualized = True

    # Append metadata from filename
    filename = file_name
    num_rows = len(seed_df)
    df_meta = filename_to_dataframe(filename, num_rows)
    combined_df = pd.concat([df_meta, seed_df], axis=1)

    # Write to CSV
    output_path = '/Users/propst/Desktop/kp_seed_raw_sept_2023.csv'
    if not header_written:
        combined_df.to_csv(output_path, mode='a', header=True, index=False)
        header_written = True
    else:
        combined_df.to_csv(output_path, mode='a', header=False, index=False)
