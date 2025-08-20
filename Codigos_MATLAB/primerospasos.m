clc % limpia ventana
clear % limpia workspace
close all % cierra todas las figuras

y = rand(1, 1000); % mil valores aleatorios entre 0 y 1

yg = y + 0.1*ones(1,1000); % Anadimos ruido ficticio 

t = linspace(0,30,1000); % vector de mil números aleatorios entre 0 y 30 
% espaciados unfiformemente

figure
plot(t,y)
hold on 
plot(t,yg)
legend('Real', 'Estimado')
xlabel('tiempo')
ylabel('MV')

resultados = benchmark(yg,y)
