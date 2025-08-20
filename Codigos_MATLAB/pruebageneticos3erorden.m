clearvars
close all
clc

% Hiperparámetros
% Tomando como referencia una ecuación de tercer orden
a = 1; 
b = -6; 
c = 11;
d = -6;
x = 0:0.1:10; 
y = a * x.^3 + b * x.^2 + c * x + d;

P = 100; % Tamaño de la población (aumentado para mayor diversidad)
N = 4; % Tamaño del problema (coeficientes de la función cúbica)
ul = 10; % Límite superior de búsqueda
ll = -10; % Límite inferior de búsqueda
n_repeticiones = 70000; % Número de generaciones
probM = 0.3; % Probabilidad de mutación

% Función para crear la población
function pob = crearpob(P, N, ul, ll)
    pob = rand(P, N) * (ul - ll) + ll;
end

% Función para calcular el MSE
function mse = MSE(individuo, x, y)
    a = individuo(1);
    b = individuo(2); 
    c = individuo(3);
    d = individuo(4);
    y_estimada = a * x.^3 + b * x.^2 + c * x + d;
    mse = mean((y - y_estimada).^2);
end


% Creación de la población
pob = crearpob(P, N, ul, ll);

% Vectores para almacenar el resultado 
best_mse_history = zeros(1, n_repeticiones);
mean_mse_history = zeros(1, n_repeticiones);

% Algoritmo genético 
for rep = 1:n_repeticiones
   
    % Evaluar el MSE para cada individuo
    mse_values = zeros(P, 1); 
    for i = 1:P
        mse_values(i) = MSE(pob(i, :), x, y);
    end
    
    % Guardar el MSE mínimo y el promedio en el historial
    best_mse_history(rep) = min(mse_values);
    mean_mse_history(rep) = mean(mse_values);

    % Selección de los individuos más fuertes
    [~, indices] = sort(mse_values);
    seleccionados = pob(indices(1:70), :); % Seleccionar los mejores 70 individuos

    %% Selección de padres y creación de hijos
    padres = zeros(70, N); 
    for i = 1:70
        indice1 = randi(70);
        indice2 = randi(70);
        indice3 = randi(70); 
        padres(i, :) = (seleccionados(indice1, :) + seleccionados(indice2, :) + seleccionados(indice3, :))/3;
    end

    hijos = padres; % Inicializar hijos con los padres
    for i = 1:70
        if rand() < probM
            mutation = randn(1, N) * 0.1; % Mutación pequeña en [a, b, c, d]
            hijos(i, :) = hijos(i, :) + mutation;
        end
    end

    %% Reemplazar los peores 70 individuos con los hijos
    pob(indices(end-69:end), :) = hijos;
    disp("La nueva población es:")
    disp(pob)


end


