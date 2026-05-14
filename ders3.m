lena_image = imread('lena_color.tiff');

[height, width,num_channels] = size(lena_image)


imshow(lena_image);
title('Lena Görüntüsü');

x = 50;
y = 50;

pixsel_value = lena_image(y,x, :); 

fprintf('(%d, %d) konumundaki pixselin RGB değerleri: R = %d, G =%d, B =%d')
x,y,pixsel_value(1), pixsel_value(2), pixsel_value(3);

red_channel = lena_image(:, :, 1);
green_channel = lena_image(:, :, 2);
blue_channel = lena_image(:, :, 3);