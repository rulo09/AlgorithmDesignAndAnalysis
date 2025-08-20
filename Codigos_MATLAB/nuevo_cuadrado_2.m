%% Limpieza
clear vars
close all
clc

a = 2.2;
b = -3.1;
c = -4.2;
x = 0:0.1:10;
probM = 0.3;
% Ahora tomando los valores de referencia...
y = a*x.^2 + b*x + c;

%% Hiperparámetros
P = 1000; % Tamaño de la población
N = 3; % Tamaño del problema
ul = 10; % Límite superior de búsqueda
ll = -10; % Límite inferior de búsqueda

%% Función para crear población
function pob = crearpob(P, N, ul, ll)
    pob = rand(P, N) * (ul - ll) + ll;
end

%% Crear la población
pob = crearpob(P, N, ul, ll);

% Inicializar vectores para guardar el mejor MSE y el promedio de MSE en cada generación
best_mse_history = zeros(1, 100);
mean_mse_history = zeros(1, 100);

%% Función para calcular el MSE
function mse = MSE(individual, x, y)
    a = individual(1);
    b = individual(2);
    c = individual(3);
    
    y_predicted = a*x.^2 + b*x + c;
    
    % Calculate MSE
    mse = mean((y_predicted - y).^2);
end

for i = 1:100

    disp('Población generada:');
    disp(pob);

    %% Evaluar el MSE para cada individuo
    mse_values = zeros(P, 1); 
    for k = 1:P
        mse_values(k) = MSE(pob(k, :), x, y);
    end
    
    fprintf('MSE para cada individuo:\n');
    disp(mse_values);

    %% Selección de los individuos más fuertes
    [sorted_mse, indices] = sort(mse_values);
    stronger = pob(indices, :);
    disp('El individuo más fuerte es')
    disp(stronger(1, :))

    %% Sumar MSE para el total fitness
    TF = sum(mse_values);
    disp('El total fitness es')
    disp(TF)

    %% Relative fitness
    RF = mse_values ./ TF; 
    disp('El relative fitness es ')
    disp(RF)

    %% Probabilidad acumulada
    PA = cumsum(RF); % Simplified cumulative sum

    disp('La probabilidad acumulada es')
    disp(PA)

    %% Selección de los primeros 70 individuos
    n_seleccionados = 70; 
    seleccionados = stronger(1:n_seleccionados, :);

    disp('Los seleccionados son ')
    disp(seleccionados)

    %% Selección de dos padres aleatorios
    padres = zeros(n_seleccionados, N); 

    for j = 1:n_seleccionados
        indice1 = randi(n_seleccionados);
        indice2 = randi(n_seleccionados);

        padres(j, :) = (seleccionados(indice1, :) + seleccionados(indice2, :)) / 2;
    end

    disp("Las parejas de padres son ")
    disp(padres)

    %% Creando hijos a partir de los padres
    hijos = padres; % Initialize hijos with padres (N=3)

    % Mutación
    
    for j = 1:n_seleccionados
        if rand() < probM
            mutation = randn(1, N) * 0.1; % Mutación pequeña en [a, b, c]
            hijos(j, :) = hijos(j, :) + mutation;
        end
    end

    disp("Los hijos creados son")
    disp(hijos)

    %% Reemplazar los peores 70 individuos con los hijos
    pob(indices(end-n_seleccionados+1:end), :) = hijos;

    disp('Población actualizada después de reemplazo:')
    disp(pob);

    % Guardar el mejor MSE y el promedio de MSE de la generación actual
    best_mse_history(i) = min(mse_values);
    mean_mse_history(i) = mean(mse_values);
end

% Graficar la evolución del mejor MSE y el promedio de MSE
figure;
plot(1:100, best_mse_history, 'b-', 'LineWidth', 2);
hold on;
plot(1:100, mean_mse_history, 'r-', 'LineWidth', 2);
xlabel('Generación');
ylabel('MSE');
legend('Mejor MSE', 'Promedio de MSE');
title('Evolución del MSE');
grid on;
