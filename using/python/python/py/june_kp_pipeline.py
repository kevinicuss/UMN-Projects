#import plotly.express as px # A plotting library that makes it easy to create interactive and visually appealing charts and graphs. It's often used for data visualization and exploratory data analysis.
from PIL import Image # A library for opening, manipulating, and saving many different image file formats. It's widely used for image processing tasks.
import matplotlib.pyplot as plt
#import cv2 # A library focused on real-time computer vision. It provides tools for image and video analysis, including object detection, face recognition, and motion analysis.
import spectral.io.envi as envi # A module in the spectral library specifically for reading and writing ENVI-format hyperspectral image files, commonly used in remote sensing and geospatial analysis.
import spectral as spy # A Python library for processing hyperspectral image data. It's useful for tasks like image classification and spectral analysis in remote sensing applications.
from scipy import ndimage # A submodule of SciPy focused on image processing. It provides functions for multi-dimensional image processing, such as filtering and morphology operations.
import numpy as np # A fundamental package for scientific computing with Python. It offers powerful N-dimensional array objects, and tools for integrating C/C++ and Fortran code.
import pandas as pd # A data manipulation and analysis library. It provides data structures like DataFrame and Series, making it easy to manipulate and analyze tabular data.
import json # A module for working with JSON data. It can parse JSON strings and files, and convert Python objects to JSON and vice versa.
import sys # A module that provides access to some variables used or maintained by the Python interpreter and to functions that interact strongly with the interpreter.
import os # A module that provides a way of using operating system dependent functionality like reading or writing to a file, manipulating paths, etc.
sys.path.append('..')
from util.ParseHeader import parse_header
from util.Preprocess import preprocess
import matplotlib.pyplot as plt # A plotting library that provides a MATLAB-like plotting framework. It's widely used for creating static, interactive, and animated visualizations in Python.
plt.style.use('default') 
from keras.models import load_model # Part of TensorFlow, Keras is an open-source software library that provides a Python interface for artificial neural networks. Keras runs on top of TensorFlow and is used for building and training deep learning models.
from skimage.filters import threshold_otsu
from skimage import exposure # A collection of algorithms for image processing in Python. It's used for tasks like image segmentation, geometric transformations, color space manipulation, analysis, filtering, morphology, etc.
from skimage.morphology import binary_erosion, binary_dilation
from sklearn.model_selection import train_test_split # library for machine learning in Python. It provides simple and efficient tools for data mining and data analysis, including classification, regression, clustering, and dimensionality reduction.
from sklearn.metrics import mean_absolute_error, mean_squared_error, accuracy_score, f1_score
import seaborn as sns # A Python data visualization library based on matplotlib. It provides a high-level interface for drawing attractive and informative statistical graphics.
from skimage import feature
from skimage.measure import label, regionprops
import glob
from scipy.ndimage import label
import spectral
import spectral.io.envi as envi
from scipy import ndimage
import numpy as np
import pandas as pd
import csv
from pathlib import Path
import plotly.graph_objects as go

spectral.settings.envi_support_nonlowercase_params = True

# Define the directory path
#plot_directory = '/Volumes/Extreme SSD/conrad_test/reflectance_plots'
directory_path = '/Volumes/Extreme SSD/conrad_test/conrad_may_2025'
header_written = False

# Get a list of all .raw files in the directory
file_list = glob.glob(f'{directory_path}/*.raw')

# Loop through each file
for file in file_list:
    # Get the file name without extension
    file_name = os.path.basename(file)
    file_name, _ = os.path.splitext(file_name)
    print(file_name)
    
    # Set the file paths
    im_path = file
    white_path = '/Volumes/Extreme SSD/conrad_test/white/white_050825.raw'
    dark_path = '/Volumes/Extreme SSD/conrad_test/dark/dark_050525.raw'
    
    # Parse header files
    hdr_data = parse_header(f'{os.path.splitext(im_path)[0]}.hdr')
    image = envi.open(f'{os.path.splitext(im_path)[0]}.hdr', im_path)
    white = envi.open(f'{os.path.splitext(white_path)[0]}.hdr', white_path)
    dark = envi.open(f'{os.path.splitext(dark_path)[0]}.hdr', dark_path)

    # Now you can proceed with the rest of your processing steps using `image`, `white`, and `dark`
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
    print(f"Initial number of objects: {n_obj}")

    # === AREA FILTERING ADDED HERE ===
    min_area = 150  # Adjust as needed for your seed size
    filtered_label = np.zeros_like(labeled)

    new_label = 1
    for region in regionprops(labeled):
        if region.area >= min_area:
            coords = region.coords
            for coord in coords:
                filtered_label[coord[0], coord[1]] = new_label
            new_label += 1

    labeled = filtered_label
    n_obj = new_label - 1
    print(f"Filtered number of objects (area ≥ {min_area} px): {n_obj}")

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

    plt.figure()
    plt.imshow(binary_dilated, cmap='gray')
    for i, centroid in enumerate(sorted_centroids, 1):
        plt.text(centroid[1], centroid[0], str(i), color='cyan', size=8, ha='center', va='center')

    # Define the full path for saving the plot
    #plot_filename = os.path.join(plot_directory, f'{file}_plot.png')

    # Save the plot to the designated directory
    # plt.savefig(plot_filename)
    plt.close()  # Close the plot to free up memory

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


    seeds_df_g = seed_df.drop(columns=['seed_num'])

    # Apply ggplot style
    # plt.style.use('ggplot')

    # # Set figure size
    # plt.figure(figsize=(16, 8))  # Set the dimensions of the plot (width, height)

    # # Plot all seeds' reflectance data
    # # Transpose if necessary (depends on how your data is structured)
    # # Here, assuming columns are wavelengths and each row is a different seed
    # ax = seeds_df_g.T.plot(legend=False, alpha=0.7)  # 'alpha' is for transparency

    # # Set labels and title
    # plt.xlabel('Wavelength (nm)')
    # plt.ylabel('Reflectance')
    # plt.title('Reflectance Spectra of Multiple Seeds')

    # # Optionally, adjust limits and grid
    # plt.xlim([400, 1000])  # Adjust based on your wavelength range
    # plt.ylim([0, 1])       # Reflectance typically ranges from 0 to 1

    # # Save the plot to a file in a specified directory
    # #plt.savefig(f'/Volumes/Extreme SSD/conrad_test/reflectance_plots/{file_name}_reflectance_plot.png', dpi=300)
    # plt.close() 

    file_name_with_extension = os.path.basename(im_path)
    file_name, _ = os.path.splitext(file_name_with_extension)

    #print(file_name)
    # Setting a spectral configuration
    spy.settings.envi_support_nonlowercase_params = True

    filename = file_name

     def filename_to_dataframe(filename, num_rows):
    # Split the filename on the underscore character
        parts = filename.split('_')

        # If fewer than 6 parts, append 'a' as the default rep
        if len(parts) < 6:
            parts += ['a']  # Ensure 'rep' is present

        # If the filename has at least 5 parts, strip file extension from 'date' field
        if len(parts) >= 3:
            parts[2] = parts[2].split('.')[0]

        # Ensure we don't index out of range
        while len(parts) < 6:
            parts.append('')  # Fill any other missing fields with empty string

        # Create a dictionary with the parts
        data = {
            'genotype': [parts[0]] * num_rows,
            'timepoint': [parts[1]] * num_rows,
            'date': [parts[2]] * num_rows,
            'stage': [parts[3]] * num_rows,
            'side': [parts[4]] * num_rows,
            'rep': [parts[5]] * num_rows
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
        combined_df.to_csv('/Users/propst/Desktop/kp_seed_raw_may_2025.csv', mode='a', header=True, index=False)
        header_written = True
    else:
        combined_df.to_csv('/Users/propst/Desktop/kp_seed_raw_may_2025.csv', mode='a', header=False, index=False)

