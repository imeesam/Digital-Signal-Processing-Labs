clc;
clear all;
close all;

image_path = 'C:\Users\PMLS\Downloads\NED-University.jpg';
original_image = imread(image_path);

figure;
subplot(2, 3, 1);
imshow(original_image);
title('Original Image (8-bit)');

quantized_image_7bit = uint8(floor(double(original_image) / 2^(8 - 7)) * 2^(8 - 7));
subplot(2, 3, 2);
imshow(quantized_image_7bit);
title('7-bit Image');

quantized_image_6bit = uint8(floor(double(original_image) / 2^(8 - 6)) * 2^(8 - 6));
subplot(2, 3, 3);
imshow(quantized_image_6bit);
title('6-bit Image');

quantized_image_5bit = uint8(floor(double(original_image) / 2^(8 - 5)) * 2^(8 - 5));
subplot(2, 3, 4);
imshow(quantized_image_5bit);
title('5-bit Image');

quantized_image_4bit = uint8(floor(double(original_image) / 2^(8 - 4)) * 2^(8 - 4));
subplot(2, 3, 5);
imshow(quantized_image_4bit);
title('4-bit Image');

quantized_image_2bit = uint8(floor(double(original_image) / 2^(8 - 2)) * 2^(8 - 2));
subplot(2, 3, 6);
imshow(quantized_image_2bit);
title('2-bit Image');