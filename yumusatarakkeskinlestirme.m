orjinalResim=imread("lena_color.tiff");

bulanikresim = imgaussfilt(orjinalResim,2);

olcekleme = 0.7;
kenargoruntusu = abs(orjinalResim - bulanikresim) * olcekleme ; 

kenargoruntusu(kenargoruntusu > 255) = 255;
kenargoruntusu(kenargoruntusu < 0) = 0;

netlesmisresim = orjinalResim + kenargoruntusu;

netlesmisresim(netlesmisresim>255)=255;
netlesmisresim(netlesmisresim<0)=0;

figure;
subplot(2,2,1);
imshow(orjinalResim);
title("orjinalResim")

subplot(2,2,2);
imshow(bulanikresim);
title("bulanikresim");

subplot(2,2,3);
imshow(kenargoruntusu);
title("kenargoruntusu");

subplot(2,2,4);
imshow(netlesmisresim);
title("netlesmisresim");

