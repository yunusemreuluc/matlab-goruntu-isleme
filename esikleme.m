% Lena görüntüsünü yükleme
lena_image = imread('lena_color.tiff');  % Lena görüntüsünü okuma
 
% Gri tonlama işlemi
gray_image = 0.2989 * double(lena_image(:, :, 1)) + ...
             0.5870 * double(lena_image(:, :, 2)) + ...
             0.1140 * double(lena_image(:, :, 3));
 
% Gri tonlu görüntüyü uint8 formatına çevirme
gray_image = uint8(gray_image);
 
% Eşik değeri belirleme
threshold = 230;  % Eşik değeri, 0-255 aralığında
 
% Eşikleme işlemi
binary_image = gray_image >= threshold;  % Eşit veya büyükse beyaz (1), değilse siyah (0)
binary_image = uint8(binary_image) * 255;  % 0-1 aralığını 0-255 aralığına çevirme
 
% Orijinal, gri tonlu ve eşiklenmiş görüntüleri gösterme
figure;
subplot(1, 3, 1);
imshow(lena_image);
title('Orijinal Lena Görüntüsü');
 
subplot(1, 3, 2);
imshow(gray_image);
title('Gri Tonlama Lena Görüntüsü');
 
subplot(1, 3, 3);
imshow(binary_image);
title('Eşiklenmiş Görüntü');

