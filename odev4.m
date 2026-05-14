yunus_image = imread('yunus220912027.png'); 

% Parlaklık artırma değeri
brightness_increase = 2027/20;

% Parlaklığı artırma
Artmis_image = yunus_image + brightness_increase;

% Parlaklığı azaltma
Azalmis_image = yunus_image - brightness_increase;


figure;
%subplot(1,3,1);
imshow(yunus_image);
title('Orijinal Görüntü');

figure;
%subplot(1,3,2);
imshow(Artmis_image);
title('Parlaklığı Artırılmış Görüntü');

figure;
%subplot(1,3,3);
imshow(Azalmis_image);
title('Parlaklığı Azalmış Görüntü');
