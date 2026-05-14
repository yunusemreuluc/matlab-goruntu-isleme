img=imread("lena_color.tiff");

T_x = 50;
T_y=50;

[rows, cols, channels] =size(img);

translated_img=zeros(rows,cols,channels,'uint8');

% Taşıma işlemi
for channel=1:channels
    for x1=1:rows
        for y1=1:cols
            x2=x1+T_x;
            y2=y1+T_y;
            
            % Koordinatlar görüntü sınırları içinde mi kontrol et
            if x2 <= rows && y2 <= cols && x2 > 0 && y2 > 0
                translated_img(y2,x2,channel) = img(y1,x1,channel);
            end
        end
    end
end

figure;
subplot(1,2,1);
imshow(img);
title("Orjinal görüntü");

subplot(1,2,2);
imshow(translated_img);
title("taşınmış görüntü");