n=512;
A=zeros(n,n)
center=256;
for i=1:n
    for j=1:n
        if sqrt((i - center)^2 + (j - center)^2) <100
            A(i,j) = 1;
        else 
            A(i,j) = 0;

        end
    end
end

imshow(A);
title(['n =', num2str(n)]);
