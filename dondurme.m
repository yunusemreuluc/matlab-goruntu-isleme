% Lena görüntüsünü yükleyin
img = imread('lena_color.tiff');
gray_img = rgb2gray(img);  % Görüntüyü gri seviyeye çevirin
[rows, cols] = size(gray_img);
 
% Theta açısını tanımlayın (radyan cinsinden)
theta = pi / 6; % 30 derece örnek
 
% Başlangıç noktası (x0, y0) - Görüntü ortasını referans noktası olarak alalım
x0 = round(cols / 2);
y0 = round(rows / 2);
 
% Yeni görüntü matrisi oluştur (boş) ve gri arka planla doldur
transformed_img = 0 * ones(size(gray_img));
 
% Matris çarpanları
T1 = [1 -tan(theta / 2); 0 1];
T2 = [1 0; sin(theta) 1];
 
% Her piksel için dönüşüm uygulayın
for i = 1:rows
    for j = 1:cols
        % Mevcut piksel koordinatlarını al
        x1 = j;
        y1 = i;
        
        % Koordinat farkı vektörü
        delta_coord = [x1 - x0; y1 - y0];
        
        % Yeni koordinatları hesapla
        new_coords = T1 * T2 * T1 * delta_coord + [x0; y0];
        x2 = round(new_coords(1));
        y2 = round(new_coords(2));
        
        % Yeni koordinatlar görüntü boyutları içinde ise atama yap
        if x2 > 0 && x2 <= cols && y2 > 0 && y2 <= rows
            transformed_img(y2, x2) = gray_img(y1, x1);
        end
    end
end
 
% Orijinal ve dönüştürülmüş görüntüleri gösterin
figure;
subplot(1, 2, 1), imshow(gray_img), title('Orijinal Lena Görüntüsü');
subplot(1, 2, 2), imshow(uint8(transformed_img)), title('Matris Dönüşümü Sonucu (Gri Arka Plan)');