gr = imread('lena_color.tiff');
gr_gray = rgb2gray(gr);
 
% Gauss gürültüsü ekleme
gr_noise = imnoise(gr_gray, 'gaussian'); % Ortalama 0, varyans 0.01
 
% Sigma 1 ile Gauss filtresi uygulama
gr_filtered = imgaussfilt(gr_noise, 3);
 
subplot(1, 3, 1), imshow(gr_gray), title('Orijinal Gri Tonlamalý Görüntü');
subplot(1, 3, 2), imshow(gr_noise), title('Gauss Gürültüsü Eklenmiþ Görüntü');
subplot(1, 3, 3), imshow(gr_filtered), title('Sigma 1 ile Filtrelenmiþ Görüntü');