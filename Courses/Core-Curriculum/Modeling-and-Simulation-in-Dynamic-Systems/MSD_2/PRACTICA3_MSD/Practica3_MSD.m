%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% BLOQUE II - CAP III - Practica 3 %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 3.2 Adimensionalización de ecuaciones funcionales. Introducción 
clear all
close all 
vl = 1:10:1000;                         % Lista de velocidades iniciales [m/s]
gl = linspace(0.62,24.79,100);          % Gravedad de Plutón a Júpiter [m/s^2]
R = linspace(1400, 71398,100)*1000;     % Radio de Pluton a Jupiter [m]


% Simulación sin adimensionalización: dibujamos la superficice de la altura maxima
[gridX, gridY]= meshgrid(vl,gl);        % Crear malla de velocidades y gravedades
for i = 1: length(vl)
    for j = 1: length(gl)
        Tm(j,i) = vl(i)/gl(j);           % Caclcular altura maxima 
    end 
end 

figure
surface(gridX,gridY, Tm,'EdgeColor','none')  %  Mostrar superficie 
xlabel('Velocidad [m/s]')
ylabel('Gravedad [m/s^2]')
zlabel('Altura maxima [m]')
box on 
grid on 
axis tight
view([45,45])

% Simulacion con adimensiocnalizacion 
v = 100;                                        % Velocidad incial [m/s]
Tel = (v./gl).*(1+(1-2*rand(size(gl)))*0.1);    % Altura experimental con perturbacion 
tal = Tel./(R*v^(-1));                          % Tiempo solucion adimensional = T*
pal = v^2./(R.*gl);                             % Parametro adimensuional = p*
figure 
hold on 
plot (tal, pal,'b')
plot(pal,pal,'-.r')
legend({'p*(T*)','y=x'})
xlabel('T*')
ylabel('p*')
box on 
grid on 
axis tight 