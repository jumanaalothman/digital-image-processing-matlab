clc;
clear;
close all;


% Task 1 - Counting circles in the image

% Read the image
img1 = imread('im1_A3.png');

% Convert to grayscale if needed
if size(img1,3) == 3
    img1 = rgb2gray(img1);
end

im1 = img1;

% (a) Display the original image
figure;
imshow(im1);
title('Original Image (im1)');

% (b) Enhance the image using high-pass filtering
im1_double = im2double(im1);

% Create blurred version
blurred = imgaussfilt(im1_double, 8);

% High-pass result
im2 = im1_double - blurred;
im2 = mat2gray(im2);
im2 = imadjust(im2);

% Show original and enhanced image
figure;
subplot(1,2,1);
imshow(im1);
title('Original Image (im1)');

subplot(1,2,2);
imshow(im2);
title('Enhanced Image (im2)');

% (c) Convert im2 to binary image im3 using thresholding
% Smooth the image first to reduce noise
im2_smooth = imgaussfilt(im2, 1);

% Apply thresholding
level = graythresh(im2_smooth);
im3 = im2_smooth < level;

% Remove border artifacts and very small noise
im3 = imclearborder(im3);
im3 = bwareaopen(im3, 50);

% Show im2 and im3
figure;
subplot(1,2,1);
imshow(im2);
title('Enhanced Image (im2)');

subplot(1,2,2);
imshow(im3);
title('Binary Image (im3)');

% (d) Apply morphological operations to clean the image
se = strel('disk', 1);
im4 = imopen(im3, se);
im4 = bwareaopen(im4, 100);

% Show im3 and im4
figure;
subplot(1,2,1);
imshow(im3);
title('Binary Image (im3)');

subplot(1,2,2);
imshow(im4);
title('Cleaned Image (im4)');

% Separate joined circles and count them
% Distance transform
D = bwdist(~im4);
D = imgaussfilt(D, 1);

% Find markers for watershed
markers = imextendedmax(D, 21);
markers = bwareaopen(markers, 5);

% Apply watershed
L = watershed(-D);

im4_final = im4;
im4_final(L == 0) = 0;

% Remove very small regions after separation
im4_final = bwareaopen(im4_final, 500);

% (e) Count the circles using connected component analysis
cc = bwconncomp(im4_final);
numCircles = cc.NumObjects;

fprintf('Number of circles = %d\n', numCircles);

% Show cleaned image and separated result
figure;
subplot(1,2,1);
imshow(im4);
title('Cleaned Image (im4)');

subplot(1,2,2);
imshow(label2rgb(labelmatrix(cc), 'jet', 'k', 'shuffle'));
title(['Final Separated Result - Count = ', num2str(numCircles)]);

% Show final image with numbering
stats = regionprops(cc, 'Centroid');

figure;
imshow(im4_final);
title(['Final Result after Separation - Number of circles = ', num2str(numCircles)]);
hold on;

for k = 1:length(stats)
    c = stats(k).Centroid;
    text(c(1), c(2), num2str(k), ...
        'Color', 'y', ...
        'FontSize', 12, ...
        'FontWeight', 'bold', ...
        'HorizontalAlignment', 'center');
end

hold off;

% Task 2 - Separating circles and lines

% Read the image
img2 = imread('Circle_with_Lines.png');

% Convert to grayscale if needed
if size(img2,3) == 3
    gray = rgb2gray(img2);
else
    gray = img2;
end

% (a) Display the original image
figure;
imshow(gray);
title('Original Image');

% Convert image to binary
BW = imbinarize(gray);

% Make objects white and background black
if mean(BW(:)) > 0.5
    BW = ~BW;
end

figure;
imshow(BW);
title('Original Binary Image');

% (c) Test three different structuring elements
se_disk = strel('disk', 5);
se_square = strel('square', 7);
se_diamond = strel('diamond', 4);

res_disk = imopen(BW, se_disk);
res_square = imopen(BW, se_square);
res_diamond = imopen(BW, se_diamond);

% Show the effect of the three structuring elements
figure;
subplot(2,2,1);
imshow(BW);
title('Original Binary Image');

subplot(2,2,2);
imshow(res_disk);
title('Opening with Disk SE');

subplot(2,2,3);
imshow(res_square);
title('Opening with Square SE');

subplot(2,2,4);
imshow(res_diamond);
title('Opening with Diamond SE');

% (b) Separate circles from lines
% Detect circles from the grayscale image
[centers, radii] = imfindcircles(gray, [10 18], ...
    'ObjectPolarity', 'bright', ...
    'Sensitivity', 0.93, ...
    'EdgeThreshold', 0.10);

[rows, cols] = size(gray);
[X, Y] = meshgrid(1:cols, 1:rows);

circle_img = false(rows, cols);

for k = 1:length(radii)
    mask = (X - centers(k,1)).^2 + (Y - centers(k,2)).^2 <= radii(k)^2;
    circle_img = circle_img | mask;
end

% Keep only circle regions that belong to the binary image
circle_img = circle_img & BW;

% Clean the circle image
circle_img = imfill(circle_img, 'holes');
circle_img = imopen(circle_img, strel('disk', 1));
circle_img = bwareaopen(circle_img, 80);

% Extract lines from the original binary image
line_img = BW & ~imdilate(circle_img, strel('disk', 2));
line_img = bwareaopen(line_img, 30);

% Light repair for line segments
line_img = imclose(line_img, strel('line', 5, 0)) | ...
           imclose(line_img, strel('line', 5, 45)) | ...
           imclose(line_img, strel('line', 5, 90)) | ...
           imclose(line_img, strel('line', 5, 135));

% Save the final results
imwrite(circle_img, 'circle.png');
imwrite(line_img, 'line.png');

% Show the final separated images
figure;
subplot(1,2,1);
imshow(circle_img);
title('circle.png');

subplot(1,2,2);
imshow(line_img);
title('line.png');
