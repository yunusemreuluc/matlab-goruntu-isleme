img=imread("lena_color.tiff");
gray=rgb2gray(img);

sobel_x=[ -1 0 1 :-2 0 2 : -1 0 1];
sobel_y=[ 1 2 1 : 0 0 0 : -1 -2 -1];

Gx = imfilter(double(gray), sobel_x, 'replicate');
Gy = imfilter(double(gray), sobel_y, 'replicate');
Gxy = sqrt(Gx.^2 + Gy.^2);

Gx = uint8(abs(Gx));
Gy = uint8(abs(Gy));
Gxy = uint8(mat2gray(Gxy)*255);

figure;
subplot(1,3,1);
imshow(Gx);
title("dikey");
subplot(1,3,2);
imshow(Gy);
title("yatay");
subplot(1,3,3);
imshow(Gxy);
title("kenaralgilama");