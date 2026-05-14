img = imread('yunus220912027.png');
gray_img=rgb2gray(img);

Basbolgesi = [475, 50; 780, 50; 750, 400; 475, 400];
yenikoseler = [431, 2; 783, 4; 785, 445; 435, 445];


X = fitgeotrans(Basbolgesi, yenikoseler, 'projective');
perspektif = imwarp(gray_img, X);

figure;
subplot(1, 2, 1); 
imshow(gray_img); 
title('Orijinal Görüntü');

subplot(1, 2, 2); 
imshow(perspektif);
title('Perspektif görüntü');

