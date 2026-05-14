% 1. Görüntüyü oku
img = imread('lena_color.tiff');
 
% 2. Görüntüyü gri tonlamaya çevir
gray_img = rgb2gray(img);
 
% 3. Gri tonlamalı görüntü için min ve max değerleri bul
X1 = 100; % Minimum piksel değeri
X2 = 200; % Maksimum piksel değeri
Y1 = 0;                        % Çıkış aralığı minimum değeri
Y2 = 255;                      % Çıkış aralığı maksimum değeri
 
% 4. Kontrast artırma işlemi
enhanced_img = uint8((double(gray_img) - X1) / (X2 - X1) * (Y2 - Y1) + Y1);
 
% 5. Orijinal ve artırılmış görüntüleri göster
figure;
subplot(1, 2, 1);
imshow(gray_img);
title('Orijinal Gri Tonlama Görüntü');
 
subplot(1, 2, 2);
imshow(enhanced_img);
title('Kontrast Artırılmış Görüntü (Formül ile)');
