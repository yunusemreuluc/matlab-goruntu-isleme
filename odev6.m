yunus_img = imread('yunus220912027.png');

gray_img = rgb2gray(yunus_img);


threshold = 90;

esikleme = gray_img >= threshold;
esikleme = uint8(esikleme) *255;

figure;
subplot(1,2,1);
imshow(yunus_img);
title("Orjinal ");

subplot(1,2,2)
imshow(esikleme);
title("Eşiklenmiş");


