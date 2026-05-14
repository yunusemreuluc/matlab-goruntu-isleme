
sigma = 2;    % Standart sapma (sigma)
 
% X ve Y koordinatlarý oluþturma
[x, y] = meshgrid(-2:0.1:2, -2:0.1:2);
 
% 2D Gauss fonksiyonu
A=(1/(2*pi*sigma^2));
B=exp(-(x.^2 + y.^2) / (2*sigma^2));
%z = (1/(2*pi*sigma^2)) * exp(-(x.^2 + y.^2) / (2*sigma^2));
 z=A*B;
% 3D yüzey grafiði
figure;
surf(x, y, z);
 
% Grafiði etiketleme
title('3 Boyutlu Gauss Daðýlýmý');
xlabel('X Ekseni');
ylabel('Y Ekseni');
zlabel('Z Deðeri');
colorbar; % Renk çubuðu ekleme
shading interp; % Yüzeyin daha yumuþak görünmesi için
 
% Görüntüleme açýsýný ayarlama
view(45, 30);