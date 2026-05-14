yunus_img=imread('yunus220912027odev2.png');

if size(yunus_img, 3) == 3
    yunus_img = rgb2gray(yunus_img);
end

[ResimYuksekligi, ResimGenisligi] = size(yunus_img);

Dizipixelsayilari = zeros(1, 256);

figure;
imhist(yunus_img);

% xlabel('Gri Ton Değerleri (0-255)');
% ylabel('Piksel Sayısı');
% title('Yunus Görüntüsünün Histogramı');
% 
% xlim([0 255]);

