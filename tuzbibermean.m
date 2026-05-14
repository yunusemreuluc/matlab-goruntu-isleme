img=imread("lena_color.tiff");
gray_img=rgb2gray(img);

noisyImg=imnoise(gray_img, 'salt & pepper', 0.1); % TuzBiber Gürültüsü 
noisyImg2=imnoise(gray_img, 'gaussian', 0.01); % Gaus Gürültüsü

%3x3 boyutunda 1/9 değerlerinden oluşan ortalama filtre
meanFilter= 1/9 * ones(3, 3);
filteredImg = imfilter(noisyImg, meanFilter, "replicate");
filteredImg2 = imfilter(noisyImg2, meanFilter, "replicate");

figure;
subplot(1,4,1);
imshow(gray_img);
title("Orjinal Görüntü");

subplot(1,4,2);
imshow(noisyImg);
title("Gürültülü Görüntü");


subplot(1,4,3);
imshow(filteredImg);
title("Filtrelenmiş Görüntü");

subplot(1,4,4);
imshow(filteredImg2);
title("Filtrelenmiş Görüntü");