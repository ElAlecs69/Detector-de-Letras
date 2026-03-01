all clear;

% Cargar la imagen
img = imread('letras.jpg');  % Carga la imagen de letras

% Convertir a escala de grises si es necesario
if size(img, 3) == 3
    img = rgb2gray(img);  % Convertir la imagen RGB a escala de grises
end

% Umbralizar la imagen para obtener una imagen binaria
bw = imbinarize(img);  % Convertir la imagen a binaria

% Invertir la imagen si es necesario (dependiendo de si el fondo es negro o blanco)
bw = ~bw;

% Rellenar agujeros en la imagen binaria
bw = imfill(bw, 'holes');

% Obtener los contornos de las letras
stats = regionprops(bw, 'BoundingBox', 'Area', 'Perimeter', 'Centroid', 'Eccentricity', 'EulerNumber');

% Inicializar el contador de letras
letras_detectadas = [];

% Definir los patrones de letras (los contadores de agujeros y vértices por letra)
% En este ejemplo, usaremos un patrón simple basado en el número de agujeros.
letra_patrones = containers.Map(...
    {2, 1, 0, 2, 1, 0, 0, 1, 1, 1}, ... % Aquí puedes agregar más patrones si es necesario
    {'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J'} ...
);

% Iterar sobre cada objeto detectado (cada letra)
for i = 1:length(stats)
    % Contar los agujeros en la letra
    holes = stats(i).EulerNumber; % EulerNumber = Componentes - Bordes (agujeros)
    
    % Si quieres un análisis más preciso, puedes contar los vértices aquí
    
    % Determinar la letra según el número de agujeros (EulerNumber)
    letra_detectada = letra_patrones(holes);
    
    % Almacenar el resultado
    letras_detectadas = [letras_detectadas, letra_detectada];
    
    % Mostrar los resultados (si lo deseas)
    fprintf('Letra detectada: %s con %d agujeros\n', letra_detectada, holes);
end

% Mostrar la imagen original
imshow(img);
title('Imagen original con letras');
