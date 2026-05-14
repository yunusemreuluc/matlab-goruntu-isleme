img = imread('lena_color.tiff');
grayImg = rgb2gray(img);

% Görüntüye tuz ve biber gürültüsü ekleyin
noisyImg = imnoise(grayImg, 'salt & pepper', 0.02); % 0.02 yoğunlukta gürültü
% Medyan filtreyi 3x3 boyutunda gürültülü görüntüye uygulayın
filteredImg = medfilt3(noisyImg, [3 3 3]);

figure;
subplot(1, 3, 1);
imshow(grayImg);
title('Gri Tonlamalı Orijinal Görüntü');
subplot(1, 3, 2);
imshow(noisyImg);
title('Tuz ve Biber Gürültülü Görüntü');
subplot(1, 3, 3);
imshow(filteredImg);
title('Medyan Filtre Uygulanmış Görüntü');