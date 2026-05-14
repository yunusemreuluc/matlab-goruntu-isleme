img=imread("lena_color.tiff");


filteredImg = zeros(size(img), 'uint8');
for i = 1:size(img, 3)
    filteredImg(:, :, i) = medfilt2(img(:, :, i), [3 3]);
end

figure;
subplot(1,2,1);
imshow(img);
title("Orjinal Görüntü");

subplot(1,2,2);
imshow(filteredImg);
title("Filtrelenmiş Görüntü");

