function CikisResmi = OrjinalResimdenGenislemisResmiCikar(SiyahBeyazResim, GenislemisResim)
    % Gri tonlamalı hale çevir
    if size(SiyahBeyazResim, 3) == 3
        SiyahBeyazResim = rgb2gray(SiyahBeyazResim);
    end
    if size(GenislemisResim, 3) == 3
        GenislemisResim = rgb2gray(GenislemisResim);
    end
    
    % Görüntü boyutlarını al
    [ResimYuksekligi, ResimGenisligi] = size(SiyahBeyazResim);
    
    % Çıkış görüntüsünü oluştur
    CikisResmi = zeros(ResimYuksekligi, ResimGenisligi, 'uint8');
    
    % Fark hesaplaması
    for x = 1:ResimGenisligi
        for y = 1:ResimYuksekligi
            Fark = abs(double(SiyahBeyazResim(y, x)) - double(GenislemisResim(y, x)));
            CikisResmi(y, x) = uint8(Fark);
        end
    end
end