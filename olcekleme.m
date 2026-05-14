% Giriş resmini oku
GirisResmi = imread('lena_color.tiff');
ResimGenisligi = size(GirisResmi, 1);
ResimYuksekligi = size(GirisResmi, 2);
 
% Büyütme katsayısını belirle
BuyutmeKatsayisi = input('Büyütme katsayısını girin: ');
 
% Çıkış resmini oluştur
CikisResmi = zeros(ResimYuksekligi * BuyutmeKatsayisi, ResimGenisligi * BuyutmeKatsayisi, size(GirisResmi, 3), 'uint8');
 
% Piksel büyütme işlemi
for x1 = 1:ResimGenisligi
    for y1 = 1:ResimYuksekligi
        OkunanRenk = GirisResmi(y1, x1, :); % Giriş resminden rengi al
        
        for i = 0:BuyutmeKatsayisi-1
            for j = 0:BuyutmeKatsayisi-1
                x2 = (x1 - 1) * BuyutmeKatsayisi + i + 1; % Yeni pikselin x koordinatı
                y2 = (y1 - 1) * BuyutmeKatsayisi + j + 1; % Yeni pikselin y koordinatı
                
                % Yeni pikselin rengini ata
                CikisResmi(y2, x2, :) = OkunanRenk;
            end
        end
    end
end
 
% Çıkış resmini göster
imshow(CikisResmi);