Ejemplo 
N = 10; % Numerador 
D = [1,4,7,22]; %Es el denominador 
roots(D)
G= tf(N,D); %funcion de tranferencia
pzmap(G)%
impulse(G);
rlocus(G) % Te da todo el plano logaritmico hacia donde tiende el polo