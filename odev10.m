img = imread('yunus220912027.png');
gray_img = rgb2gray(img);

derece = 50; 

rotated_img = imrotate(gray_img, 50);

figure;
subplot(1, 2, 1); 
imshow(gray_img); 
title('Orijinal Görüntü');

subplot(1, 2, 2); 
imshow(rotated_img);
title('50 Derece Döndürülmüş Görüntü');
