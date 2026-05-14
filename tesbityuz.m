img = imread("yunus220912027.png"); % Yüzlerin olduğu resim

% Yüz algılama işlemi
faceDetector = vision.CascadeObjectDetector(); % Yüz algılama aracı
bboxes = step(faceDetector, img); % Yüzler için kutular

figure;
imshow(img);
hold on;
rectangle('Position', bboxes, 'EdgeColor', 'r', 'LineWidth', 2); % Kırmızı çerçeve
title('Yüz Algılama');
hold off;