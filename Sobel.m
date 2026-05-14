img = imread("lena_color.tiff");
gr=rgb2gray(img);
sobel_kenar=edge(gr,'sobel');
figure;
subplot(1,1,1);
imshow(sobel_kenar);
title("Sobel Kenar");
