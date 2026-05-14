% Lena Color Image Multiple Linear Contrast Enhancement in Grayscale
 
% 1. Görüntüyü oku
img = imread('lena_color.tiff');
 
% 2. Görüntüyü gri tonlamaya çevir
gray_img = rgb2gray(img);
 
% 3. Manuel sınır belirleme (eşik değerleri)
thresholds = [0, 85, 170, 255]; % 3 aralık için eşik değerleri
Y1 = [0, 85, 170]; % Çıkış aralığı minimum değerleri
Y2 = [85, 170, 255]; % Çıkış aralığı maksimum değerleri
 
% 4. Yeni görüntü için boş bir matris oluştur
[m, n] = size(gray_img);
enhanced_img = zeros(m, n, 'uint8');
 
% 5. Her bir aralık için kontrast artırma işlemi
for i = 1:length(thresholds)-1
    % Eşik değerleri arasındaki pikseller
    mask = gray_img >= thresholds(i) & gray_img < thresholds(i+1);
    
    % Kontrast artırma formülü
    enhanced_img(mask) = uint8((double(gray_img(mask)) - thresholds(i)) / ...
                                (thresholds(i+1) - thresholds(i)) * ...
                                (Y2(i) - Y1(i)) + Y1(i));
end
 
% 6. Orijinal ve artırılmış görüntüleri göster
figure;
subplot(1, 2, 1);
imshow(gray_img);
title('Orijinal Gri Tonlama Görüntü');
 
subplot(1, 2, 2);
imshow(enhanced_img);
title('Çoklu Kontrast Artırılmış Görüntü');
