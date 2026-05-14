img = imread("lena_color.tiff");
gr=rgb2gray(img);

sobel_kenar=edge(gr,'sobel');
prewitt_kenar=edge(gr,"prewitt");
robets_kenar=edge(gr,"roberts");
canyy_kenar=edge(gr,"canny");
log_kenar=edge(gr,"log");

figure;
subplot(2,3,1);
imshow(gr);
title("Gri resim");

subplot(2,3,2);
imshow(sobel_kenar);
title("Sobel resim");

subplot(2,3,3);
imshow(prewitt_kenar);
title("Prewitt resim");

subplot(2,3,4);
imshow(robets_kenar);
title("Robets resim");

subplot(2,3,5);
imshow(canyy_kenar);
title("Canyy resim");

subplot(2,3,6);
imshow(log_kenar);
title("Log resim");