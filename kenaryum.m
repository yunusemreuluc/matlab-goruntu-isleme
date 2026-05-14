x = imread("lena_color.tiff");

% Yapı elemanı oluşturma (5x5 elips şekilli yapı elemanı)
y_elm1 = strel('disk', 2); % 'disk' elips benzeri yapı elemanı oluşturur

% Morfolojik genişletme işlemi
elips5_5 = imdilate(x, y_elm1);

% Kenarların bulunması (genişletilmiş - orijinal)
kenar = imsubtract(elips5_5, x);

% Kenar görüntüsünü görselleştirme
imshow(kenar);
title('Kenar');