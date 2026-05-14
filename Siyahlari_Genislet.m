function Siyahlari_Genislet()
    GirisResmi = imread('lena_color.tiff'); % Giriş resmi yüklenir
    GirisResmi = rgb2gray(GirisResmi); % Giriş resmi gri tonlamaya dönüştürülür
    [ResimYuksekligi, ResimGenisligi] = size(GirisResmi);
    CikisResmi = zeros(size(GirisResmi), 'uint8');
    
    SablonBoyutu = 3;
    Yaricap = floor(SablonBoyutu / 2);

    for x = (1 + Yaricap):(ResimGenisligi - Yaricap)
        for y = (1 + Yaricap):(ResimYuksekligi - Yaricap)
            KendiRengi = GirisResmi(y, x);
            
            if KendiRengi > 128 % Beyaz piksel
                KomsuBolge = GirisResmi((y - Yaricap):(y + Yaricap), (x - Yaricap):(x + Yaricap));
                if any(KomsuBolge(:) < 128) % Komşularda siyah varsa
                    CikisResmi(y, x) = 0; % Pikseli siyaha çevir
                else
                    CikisResmi(y, x) = 255; % Pikseli beyaz bırak
                end
            else
                CikisResmi(y, x) = 0; % Pikseli siyah bırak
            end
        end
    end

    imwrite(CikisResmi, 'output_image_siyahlari_genislet.jpg'); % Çıktıyı kaydet
end