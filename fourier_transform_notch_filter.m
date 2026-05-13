clc;
clear;
close all;

% Task 1: Fourier transform and DC component

% Read the image
I = imread('peppers_gray.tif');
I = mat2gray(I(:,:,1));

% Convert image to double
I = im2double(I);

% Compute Fourier transform
F = fft2(I);

% Shift Fourier transform to the center
F_shift = fftshift(F);

% Compute Fourier spectrum
S = log(1 + abs(F));
S_shift = log(1 + abs(F_shift));

% Display Fourier spectrum without shifting
figure;
imagesc(S);
colormap gray;
colorbar;
title('Fourier Spectrum Without Shifting');

% Display Fourier spectrum with shifting
figure;
imagesc(S_shift);
colormap gray;
colorbar;
title('Fourier Spectrum With Shifting');

% Remove the DC component from the shifted Fourier transform
[m1, n1] = size(F_shift);
F_shift(round(m1/2), round(n1/2)) = 0;

% Transform back to the spatial domain
I_noDC = real(ifft2(ifftshift(F_shift)));

% Display original image
figure;
imshow(I);
title('Original Image');

% Display image after removing DC component
figure;
imshow(I_noDC, []);
title('Image after Removing DC Component');


% Task 2: Periodic noise removal using notch filter

% Read the noisy image
I2 = imread('newspaper_shot.tif');
I2 = mat2gray(I2(:,:,1));

% Convert image to double
I2 = im2double(I2);

% Compute Fourier transform
F2 = fft2(I2);

% Shift Fourier transform to the center
F2_shift = fftshift(F2);

% Compute and display Fourier spectrum
S2 = log(1 + abs(F2_shift));

figure;
imagesc(S2);
colormap gray;
colorbar;
title('Fourier Spectrum of Noisy Image');

% Create notch filter
[m2, n2] = size(F2_shift);
H = ones(m2, n2);

% Find center of the spectrum
cx = round(m2 / 2);
cy = round(n2 / 2);

% Filter parameters
radius = 15;
step = 45;
rangeVals = -135:step:135;

% Remove repeated frequency components
for i = rangeVals
    for j = rangeVals
        if ~(i == 0 && j == 0)
            x = cx + i;
            y = cy + j;

            if x >= 1 && x <= m2 && y >= 1 && y <= n2
                x1 = max(1, x - radius);
                x2 = min(m2, x + radius);
                y1 = max(1, y - radius);
                y2 = min(n2, y + radius);

                H(x1:x2, y1:y2) = 0;
            end
        end
    end
end

% Apply notch filter
F2_filtered = F2_shift .* H;

% Transform back to the spatial domain
I2_filtered = real(ifft2(ifftshift(F2_filtered)));

% Compute removed noise
noise = I2 - I2_filtered;

% Display original noisy image
figure;
imshow(I2, []);
title('Original Noisy Image');

% Display denoised image
figure;
imshow(I2_filtered, []);
title('Denoised Image');

% Display noise image
figure;
imshow(noise, []);
title('Noise Image');
