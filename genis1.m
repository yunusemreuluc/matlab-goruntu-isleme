img=imread("lena_color.tiff");
gray=rgb2gray(img);

EsikResmi=gray > 128;

YapiElemani = [0 1 0; 1 1 1; 0 1 0];

GenislemeSonucu = imdilate(EsikResmi, YapiElemani);

figure;
subplot(1, 3, 1);
imshow(img);
title("Orjinal Görüntü");

subplot(1, 3, 2);
imshow(EsikResmi);
title('Eşiklenmiş  Görüntü');

subplot(1, 3, 3);
imshow(GenislemeSonucu);
title("Genişletilmiş Görüntü");