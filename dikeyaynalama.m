img=imread("lena_color.tiff");

[rows, cols, channels] =size(img);
x0=round(rows/2);
y0=round(cols/2);

mirrored_img=zeros(size(img),'uint8');
for x1=1:rows
    for y1=1:cols
        x2=x1;
        y2=-y1+2*y0;

        if y2 <= cols && y2 > 0
            mirrored_img(y2,:,:) = img(y1,:,:);
        end
    end
end
figure;
subplot(2,1,1);
imshow(img);
title("Orjinal görüntü");

subplot(2,1,2);
imshow(mirrored_img);
title("taşınmış görüntü");
