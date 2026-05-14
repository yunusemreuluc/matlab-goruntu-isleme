
gr = imread('lena_color.tiff');
[ResimYuksekligi, ResimGenisligi, ~] = size(gr);

CikisResmi = zeros(ResimYuksekligi, ResimGenisligi, 3, 'uint8');
 
% 5x5 Gauss filtresi
Matris = [1, 4, 7, 4, 1 
          4, 20, 33, 20, 4
          7, 33, 55, 33, 7
          4, 20, 33, 20, 4
          1, 4, 7, 4, 1];
      
MatrisToplami = sum(Matris(:)); % Normalizasyon için toplam deðeri hesaplama
SablonBoyutu = 5; % Çekirdek boyutu
yaricap = (SablonBoyutu - 1) / 2; % Þablon yarýçapý
 
% Her bir renk kanalý için iþlemi ayrý ayrý yapacaðýz
for x = (1 + yaricap):(ResimGenisligi - yaricap)
    for y = (1 + yaricap):(ResimYuksekligi - yaricap)
        toplamR = 0;
        toplamG = 0;
        toplamB = 0;
        
        % 5x5 pencere üzerinde gezinme
        k = 1; % Matris eleman sayacý
        for i = -yaricap:yaricap
            for j = -yaricap:yaricap
                OkunanRenk = double(gr(y + j, x + i, :)); % RGB deðerlerini al
 
                toplamR = toplamR + OkunanRenk(1) * Matris(k);
                toplamG = toplamG + OkunanRenk(2) * Matris(k);
                toplamB = toplamB + OkunanRenk(3) * Matris(k);
                
                k = k + 1; % Matris elemanýný ilerlet
            end
        end
        
        % Ortalama deðeri hesaplayarak çýkýþ görüntüsüne ata
        ortalamaR = toplamR / MatrisToplami;
        ortalamaG = toplamG / MatrisToplami;
        ortalamaB = toplamB / MatrisToplami;
        
        % Çýkýþ görüntüsünün ilgili pikseline atama
        CikisResmi(y, x, :) = uint8([ortalamaR, ortalamaG, ortalamaB]);
    end
end
 
 
% Sonuç görüntüsünü gösterme
imshow(CikisResmi);
title('Gauss Filtre ile Bulanýklaþtýrýlmýþ Görüntü');