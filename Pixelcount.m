% a) 80 ile 120 parlaklık değerleri arasında olan piksellerin sayısı
cameramanImage = imread("lena_color.tiff");  % Resmi okuyun
grayImage = rgb2gray(cameramanImage);     % Gri tonlamalı resim
brightnessRangeLow = 80;                  % Alt sınır
brightnessRangeHigh = 120;                % Üst sınır

pixelCount = 0;
% Döngü ile kontrol
for i = 1:size(grayImage, 1)
    for j = 1:size(grayImage, 2)
        if grayImage(i, j) >= brightnessRangeLow && grayImage(i, j) <= brightnessRangeHigh
            pixelCount = pixelCount + 1;
        end
    end
end
disp(['80 ile 120 arasında parlaklık değerine sahip piksel sayısı: ', num2str(pixelCount)]);