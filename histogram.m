GirisResmi = imread("lena_color.tiff");

GirisResmi = rgb2gray(GirisResmi);

% Resmin Boyutlarını alın
[ResimYuksekligi, ResimGenisligi] = size(GirisResmi);

% Piksel Sayılarını tutmak için bir dizi oluştur(0-255 arası gri tonlar)
DiziPikselSayilari = zeros(1, 256);

% Gri ton Değerlerini hesaplayın ve piksel sayısını bulun

%for x = 1:ResimGenisligi
   % for y=1:ResimYuksekligi
    %    Gri=GirisResmi(y,x);
     %   DiziPikselSayilari(Gri + 1) = DiziPikselSayilari(Gri + 1) + 1;
   % end
%end

% Tek Komut ile histogramı çıkarma
figure;
imhist(GirisResmi);


% Histogramı çizmek için bar grafiğini kullanın

%figure;
%bar(0:255,DiziPikselSayilari,'BarWidth',0.5,'FaceColor','r');



% X ve Y eksenlerıne etiketler ekleyin
xlabel('Gri Ton Değerleri (0-255)');
ylabel('Piksel Sayısı');
title('Lena Görüntüsünün Histogramı');

xlim([0 255]);
