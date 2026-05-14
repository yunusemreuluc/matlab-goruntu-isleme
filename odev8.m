
 img = imread('yunus220912027.png');
 gray_img = rgb2gray(img);  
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

 
 theta = -pi / 6; 
 x0 = round(cols / 2);
 y0 = round(rows / 2);
 
 transformed_img2 =zeros(size(gray_img));

 T1 = [1 -tan(theta / 2); 0 1];
 T2 = [1 0; sin(theta) 1];

 for i = 1:rows
    for j = 1:cols
        x1 = j;
        y1 = i;
       c = [x1 - x0; y1 - y0];
 
        d = T1 * T2 * T1 * c + [x0; y0];
        x2 = round(d(1));
        y2 = round(d(2));
 
        if x2 > 0 && x2 <= cols && y2 > 0 && y2 <= rows
            transformed_img2(y2, x2) = gray_img(y1, x1);
        end
    end
 end
figure;
subplot(1, 3, 1);
imshow(gray_img);
title('Orjinal Resim');

subplot(1, 3, 2); 
imshow(uint8(transformed_img)); 
title('Saat yönünde ');

subplot(1, 3, 3); 
imshow(uint8(transformed_img2)); 
title('Saat tersi yönünde ');