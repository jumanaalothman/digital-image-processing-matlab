clc;
clear;
close all;

% =====================================================
% Assignment 1 - Histogram Equalization
% =====================================================

% -------------------------------
% Read the image
% -------------------------------
I = imread('pout.tif');

% Convert to grayscale if the image is RGB
if size(I,3) == 3
    I = rgb2gray(I);
end

% -------------------------------
% Task 1(a): Built-in Histogram Equalization
% -------------------------------
I_histeq = histeq(I);

% -------------------------------
% Task 1(b): Manual Histogram Equalization
% -------------------------------

% Step 1: Compute histogram
[counts, ~] = imhist(I);

% Step 2: Compute PDF
pdf = counts / numel(I);

% Step 3: Compute CDF
cdf = cumsum(pdf);

% Step 4: Transformation function (keep as double during calculation)
T = round(255 * cdf);          % T remains double for precision
T = min(T, 255);               % Clip to [0, 255]

% Step 5: Apply transformation THEN convert to uint8
I_manual = uint8(T(double(I) + 1));  % Single conversion

% -------------------------------
% Task 2: Visualization and Comparison
% -------------------------------

figure('Name','Histogram Equalization Comparison','NumberTitle','off');

% ----- Images -----
subplot(2,3,1);
imshow(I);
title('Original Image');

subplot(2,3,2);
imshow(I_histeq);
title('Built-in Histogram Equalization');

subplot(2,3,3);
imshow(I_manual);
title('Manual Histogram Equalization');

% ----- Histograms -----
subplot(2,3,4);
imhist(I);
title('Histogram - Original Image');

subplot(2,3,5);
imhist(I_histeq);
title('Histogram - Built-in Method');

subplot(2,3,6);
imhist(I_manual);
title('Histogram - Manual Method');






