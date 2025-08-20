clear;
clc;
close all;

function newton = NEWTON(f, fd, x0, n)
    newton = x0;  % Inicializamos la variable en el punto inicial
    for i = 1:n  % Iteramos n veces
        newton = newton - f(newton) / fd(newton);  % Actualizamos el valor usando la fórmula de Newton
    end
end


