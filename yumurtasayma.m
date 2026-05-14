x = imread('yumurta.png');

% Yapı elemanı oluşturma (5x5 boyutunda dikdörtgen eleman)
y_elm1 = strel('rectangle', [5, 5]);

% Aşındırma işlemi
elips5_5 = imerode(x, y_elm1);

% Görüntüleri karşılaştırma
subplot(1, 2, 1);
imshow(x);
title('Orijinal Görüntü');

subplot(1, 2, 2);
imshow(elips5_5);
title('Aşındırılmış (5x5)');