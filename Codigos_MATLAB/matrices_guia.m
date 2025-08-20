clc %limpia la ventana de comandso
clear %limpialos valores de las variables works space
close all %Cierra todad las figuras

A = [1 2 3; 4 5 6; 7 8 9];
B = [9 8 7; 6 5 4; 3 2 1];

%suma de matrices 
A + B;

%Resta de Matices 
 A- B ;
 
 % Multiplicación dMatrices 
 A*B;

 %Multiplicacion elemento a elemento 
 A.*B;

 %Transpuesta 
 A';

 %Determinante
 det(A); 

 % Inversa 
 inv(A);

 % Norma
 norm(A);

 % Traza
 trace(A);

 % Identidad
 eye(size(A));