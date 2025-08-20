clear all;
clc;
close all;

% Importar datos desde 'coordinates.txt'
data = importdata('coordinates.txt');
x = data(:,1); % Primera columna
z = data(:,2); % Segunda columna

% Calcular y = sqrt(x^2 + z^2)
y = sqrt(x.^2 + z.^2);

% Parámetros para la prueba de caos
cutoff = 1; % Umbral para clasificar como caótico
stationarity_test = 'none'; % Ninguna prueba de estacionaridad por defecto
sigma = 0.1; % Parámetro para ruido (opcional)

% Llamada a la función chaos
k = chaos(y, cutoff, stationarity_test, sigma);

% Imprimir el valor de k y determinar si es caótico
disp(['El valor de k es: ', num2str(k)]);
if k > cutoff
    disp('El sistema es caótico.');
else
    disp('El sistema no es caótico.');
end

% Función para calcular k basado en el 0-1 test for chaos
function k = chaos(y, cutoff, stationarity_test, sigma)
    % Realizar un análisis del 0-1 test for chaos

    % Validación de entrada
    if nargin < 4
        sigma = 0.1; % Valor por defecto de sigma
    end

    % Agregar ruido para simular condiciones realistas (si aplica)
    if sigma > 0
        y = y + sigma * randn(size(y));
    end

    % Cálculo de la K-statistic basado en una dinámica caótica idealizada
    N = length(y);
    c = cumsum(y .* cos(2 * pi * (1:N)' / N)); % Proyección sobre coseno
    s = cumsum(y .* sin(2 * pi * (1:N)' / N)); % Proyección sobre seno

    % Vector acumulativo para análisis de caos
    r_squared = c.^2 + s.^2;

    % Regresión lineal para calcular pendiente
    t = (1:N)'; % Vector de tiempo
    p = polyfit(t, r_squared, 1); % Regresión lineal sobre acumulativos
    k = p(1); % Pendiente de la regresión lineal

    % Clasificación según cutoff
    if k > cutoff
        fprintf('Clasificado como caótico con k = %.3f\n', k);
    else
        fprintf('Clasificado como periódico con k = %.3f\n', k);
    end
end
