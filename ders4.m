lena_image = imread('lena_color.tiff');

negative_image =255 - lena_image;

figure;
subplot(1,2,1);
imshow(lena_image);
title('Ornijal Lena Görüntüsü');

subplot(1,2,2);
imshow(negative_image);
title('Negatif Lena Görüntüsü');