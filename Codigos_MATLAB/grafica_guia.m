% Resolviendo sistemas de ecuaciones de forma gráfica
clc
clear
close all

% Definimos el rango para la gráfica
x = -10:0.1:10;
% Dejamos las ecuaciones en términos de y
y1 = (-2*x + 8) / 5; % Ecuación 2x + 5y = 8
y2 = (3*x + 7) / 2; % Ecuación 3x - 2y = -7

% Resolver el sistema de ecuaciones para encontrar el punto de intersección
A = [2 5; 3 -2]; 
B = [8; -7]; 
intersection = A\B; 

% Hacemos la gráfica
figure; 
plot(x, y1, 'b-', 'LineWidth', 2); % Grafica de ecuacion 1 en azul
hold on; 
plot(x, y2, 'r-', 'LineWidth',2); % Grafica de ecuacion 2 en rojo

% Añadir el punto de intersección
plot(intersection(1), intersection(2), 'ko', 'MarkerSize', 10, 'MarkerFaceColor', 'k'); % Punto de intersección

% Añadir etiquetas y título 
xlabel('tiempo'); 
ylabel('ye'); 
title('Grafica de las ecucaciones');

% Añadir una leyenda
legend('Ecuacion 1 = 2x + 5 y = 8', 'Ecuacion 2 = 3x - 2y = --7', 'Interseccion', 'Location', 'best');

% Añadir lineas de cuadrícula 
grid on; 

% Ajustar los ejes para que se vean mejor las intersecciones
axis([-10 10 -10 10]);

% Mostrar la gráfica
hold off; 
