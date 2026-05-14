img=imread("lena_color.tiff");

gray_img=rgb2gray(img);
 b=0.1;

[rows, cols, channels] =size(img);

translated_img=zeros(size(img),"uint8");

    for x1=1:rows
        for y1=1:cols
            x2=round(x1+b*y1);
            y2=y1;
           
            if x2 <= rows && x2 > 0
                translated_img(y2,x2, :) = gray_img(y1,x1, :);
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
