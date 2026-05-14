
yunus_image = imread('yunus220912027.png'); 

% R, G ve B kanallarını ayırma
R = yunus_image(:,:,1); % Kırmızı kanal
G = yunus_image(:,:,2); % Yeşil kanal
B = yunus_image(:,:,3); % Mavi kanal

% Gri tonlu görüntüyü hesaplama (formüle göre)
gray_image = 0.2989 * R + 0.5870 * G + 0.1140 * B;


figure;
subplot(1,2,1); % 1 satır, 2 sütun; ilk sütunda renkli görüntü
imshow(yunus_image);
title('Renkli Görüntü');


subplot(1,2,2); % 1 satır, 2 sütun; ikinci sütunda gri tonlu görüntü
imshow(gray_image); 
title('Gri Tonlu Görüntü');
