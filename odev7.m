yunus_img=imread("lena_color.tiff");

gray_img=rgb2gray(yunus_img);

X1=0;
X2=255;
Y1=0;
Y2=255;

konstrast_img = uint8((double(gray_img) - X1) / (X2 - X1) * (Y2 - Y1) + Y1);

figure;
subplot(1, 2, 1);
imshow(gray_img);
title('Gri Tonlama Görüntü');
 
subplot(1, 2, 2);
imshow(konstrast_img);
title('Kontrast Artırılmış Görüntü');
