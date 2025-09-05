% Charger l'image en niveaux de gris
grayImage = imread('0 sccm - Copie.bmp');

%==============
threshold = graythresh(grayImage); % Calcul du seuil d'Otsu
binaryImage = imbinarize(grayImage, threshold);

% Convertir l'image en binaire (seuillage à un niveau)
%binaryImage = imbinarize(grayImage);

% Compter le nombre de pixels gris (blancs dans l'image binaire)
numPixelsGray = sum(binaryImage(:));

% Calculer le pourcentage de pixels gris dans l'image
totalPixels = numel(binaryImage);
percentageGray = (numPixelsGray / totalPixels) * 100;

% Afficher le pourcentage de gris
fprintf('Le pourcentage de pixels gris dans l''image est : %.2f%%\n', percentageGray);

% Image originale
figure;
imshow(grayImage);
title('Image originale');

% Sauvegarder en SVG
saveas(gcf, 'image_originale.svg');

% Image seuillée
figure;
imshow(binaryImage);
title('Image seuillée');

% Sauvegarder en SVG
saveas(gcf, 'image_seuillee.svg');

