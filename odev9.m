img=imread('yunus220912027.png');
gray_img= rgb2gray(img);
[rows, cols] = size(gray_img);

 theta = pi / 6; 
 x0 = round(cols / 2);
 y0 = round(rows / 2);
 
 transformed_img =zeros(size(gray_img));

 T1 = [1 -tan(theta / 2); 0 1];
 T2 = [1 0; sin(theta) 1];

 for i = 1:rows
    for j = 1:cols
        x1 = j;
        y1 = i;
       a = [x1 - x0; y1 - y0];
 
        b = T1 * T2 * T1 * a + [x0; y0];
        x2 = round(b(1));
        y2 = round(b(2));
 
        if x2 > 0 && x2 <= cols && y2 > 0 && y2 <= rows
            transformed_img(y2, x2) = gray_img(y1, x1);
        end
    end
 end

 % Boş piksellerin çevresindeki piksellerin ortalamasını alarak doldurma
for y = 2:rows-1
    for x = 2:cols-1
        if transformed_img(y, x) == 0 
            R = mean(mean(transformed_img(y-1:y+1, x-1:x+1)));
            transformed_img(y, x) = uint8(R);
        end
    end
end

figure;
subplot(1, 2, 1);
imshow(gray_img);
title('Orjinal Resim');

subplot(1, 2, 2); 
imshow(uint8(transformed_img)); 
title('Aliasları düzeltilmiş resim');