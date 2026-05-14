yunus_image = imread('yunus220912027.png');

negative_image =255 - yunus_image;

figure;
subplot(2,1,1 );
imshow(yunus_image);
title('Ornijal  Görüntüsü');

subplot(2,1,2);
imshow(negative_image);
title('Negatif  Görüntüsü');