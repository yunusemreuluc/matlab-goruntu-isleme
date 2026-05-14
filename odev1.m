yunus_image = imread('yunus220912027.png');

[height, width,num_channels] = size(yunus_image);


imshow(yunus_image);
title('Yunus Görüntüsü');

x = 27;
y = 27;

pixsel_value = yunus_image(y,x, :); 

fprintf('(%d, %d) konumundaki pixselin RGB değerleri: R = %d, G =%d, B =%d')
x;y;pixsel_value(1), pixsel_value(2), pixsel_value(3);

red_channel = yunus_image(:, :, 1);
green_channel = yunus_image(:, :, 2);
blue_channel = yunus_image(:, :, 3);