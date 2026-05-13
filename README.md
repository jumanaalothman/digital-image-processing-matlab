# Digital Image Processing and Analysis

## Overview
This repository contains MATLAB assignments for digital image processing and analysis. The assignments cover image enhancement, frequency domain analysis, periodic noise reduction, segmentation, morphological operations, and object counting.

## Technologies Used
- MATLAB
- Image Processing Toolbox
- Digital Image Processing
- Fourier Transform
- Morphological Operations

## Assignment 1: Histogram Equalization
This assignment focuses on improving image contrast using histogram equalization.

### Main Tasks
- Read and convert images to grayscale when needed
- Apply built-in histogram equalization using `histeq`
- Implement manual histogram equalization using histogram, PDF, CDF, and transformation mapping
- Compare the original image, built-in equalized image, and manually equalized image
- Display and compare the histograms of all images

## Assignment 2: Fourier Transform and Notch Filtering
This assignment focuses on frequency domain image analysis and periodic noise reduction.

### Main Tasks
- Compute the 2D Fourier Transform using `fft2`
- Shift the frequency spectrum to the center using `fftshift`
- Visualize the Fourier spectrum before and after shifting
- Remove the DC component and reconstruct the image
- Design and apply a notch filter to reduce periodic noise
- Reconstruct the denoised image using inverse Fourier Transform
- Display the removed noise image

## Assignment 3: Morphological Operations and Object Detection
This assignment focuses on segmentation, circle counting, and separating circles from lines.

### Main Tasks
- Enhance images using high-pass filtering
- Convert enhanced images to binary images using thresholding
- Apply morphological operations to clean objects
- Use watershed segmentation to separate connected circles
- Count circular objects using connected component analysis
- Compare different structuring elements such as disk, square, and diamond
- Separate circles and lines using circle detection and morphological processing
- Save the separated circle and line images as output files

## What I Learned
- How to improve image contrast using built-in and manual histogram equalization
- How to analyze images in the frequency domain
- How to apply notch filtering for periodic noise removal
- How to use morphological operations for image cleaning and segmentation
- How to count and separate objects using connected component analysis and watershed segmentation# digital-image-processing-matlab
MATLAB image processing assignments covering histogram equalization, Fourier transform, notch filtering, segmentation, and object counting.
