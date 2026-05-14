img=imread("lena_color.tiff");
gray_img=rgb2gray(img);

%3x3 boyutunda 1/9 değerlerinden oluşan ortalama filtre
meanFilter= 1/9 * ones(3, 3);
filteredImg = imfilter(gray_img, meanFilter);

figure;
subplot(1,2,1);
imshow(gray_img);
title("Orjinal Görüntü");

subplot(1,2,2);
imshow(filteredImg);
title("Filtrelenmiş Görüntü");
