% Lena görüntüsünü yükleyin
img = imread('lena_color.tiff');
% Görüntüyü gri tonlamaya çevirin
grayImg = rgb2gray(img);
% Gürültü eklemek için görüntünün boyutlarını alın
[rows, cols] = size(grayImg);
% Gürültü noktalarının sayısını belirleyin
numNoisySpots = 100; % Eklemek istediğiniz gürültü noktası sayısı
% Gürültü ekleme işlemi
noisyImg = grayImg; % Gürültü eklenmiş görüntü
for i = 1:numNoisySpots
% Rastgele bir konum belirleyin
x = randi([1, rows]);
y = randi([1, cols]);
% Gürültü noktasının boyutunu ayarlayın
spotSize = 5; % Gürültü noktasının boyutu (15x15)
% Gürültü noktasını ekleyin
% Sınır kontrolü yaparak gürültü noktasını ekleyin
noisyImg(max(1, x - floor(spotSize/2)):min(rows, x + floor(spotSize/2)), ...
max(1, y - floor(spotSize/2)):min(cols, y + floor(spotSize/2))) = 255; % Beyaz nokta
end
% 5x5 boyutunda medyan filtreyi gürültülü görüntüye uygulayın
filteredImg = medfilt2(noisyImg, [11 11]);
% Sonuçları gösterin
figure;
subplot(1, 3, 1);
imshow(grayImg);
title('Gri Tonlamalı Orijinal Görüntü');
subplot(1, 3, 2);
imshow(noisyImg);
title('Büyük Boyutlu Tuz ve Biber Gürültülü Görüntü');
subplot(1, 3, 3);
imshow(filteredImg);
title('5x5 Medyan Filtre Uygulanmış Görüntü');