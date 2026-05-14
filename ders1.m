A= zeros(256, 256); 
for i=1:256
    A (i, :)=0:255;
end

imshow(A, []);
colormap('gray')