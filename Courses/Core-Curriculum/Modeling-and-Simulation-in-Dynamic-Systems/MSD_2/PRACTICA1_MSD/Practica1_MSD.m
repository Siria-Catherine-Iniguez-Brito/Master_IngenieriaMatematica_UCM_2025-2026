%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% BLOQUE II - CAP II - Practica 1 %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 2.2 Ejemplos sencillos - Ejemplo 2
clear all
close all
clc
vlist = linspace(100,10000,15); % Listas de veocidades iniciales [m/s]
for j=1:length(vlist)
disp(' ')
disp(['Caso v=' num2str(vlist(j))]);
disp(' ')
v=vlist(j);   % Velocidad inicial [m/s]
g=9.8;        % Acceleración gravedad [ms-2]
R=6371000;    % Radio tierra [m]
dt=0.01;      % Paso de tiempo [s]
x(1)=0;       % Posición inicial objeto [m]
x(2)=v*dt;    % Aproximación de Taylor de primer orden de la posición al tiempo
tf=3600;      % Tiempo final de la simulación [s]
tline=0:dt:tf;  % Tiempos discretos considerados [s]
estim(j)=100*(v^2)/(g*R); % Estimación de magnitud de la aproximación (%)
disp(['(v^2)/(gR)=' num2str(estim(j)) ' (%)']) 

% Modelo completo con esquema de discretización de Taylor de order 2
for i=3:length(tline)
    x(i)=max(2*x(i-1)-x(i-2)+dt^2*((-g*R^2)/(x(i-1)+R)^2),0);
    if x(i) <= 0
        break
end
end

% Modelo simplificado
xs(1:i)=max(-0.5*g*tline(1:i).^2+v*tline(1:i),0);
error(j)=100*norm(x-xs,2)/norm(x,2); % Error entre los modelos (%)
disp(['Error relativo Exacto/Simplificado=' num2str(error(j)) ' (%)'])
% Pintamos para cada caso las soluciones exactas y aproximadas
figure(j)
%figure(1);subplot(ceil(sqrt(length(vlist))),ceil(sqrt(length(vlist))),j)
%%Para pintar todo en una sola figura
hold on
plot(tline(1:i),x(1:i),'linewidth',3,'color',[0.3 0.5 0])
plot(tline(1:i),xs(1:i),'--','linewidth',2,'color',[0.3 0 0.5])
title(['Velocidad = ' num2str(vlist(j)) ' [m/s]'])
legend('Exacto','Simplificado')
xlabel('Tiempo [s]')

ylabel('Altura [m]')
axis tight
box on
grid on
end


% Representamos la relación entre el Estimador de magnitud y el Error
figure(j+1)
clf
plot(estim,error)
xlabel('Estimador (%)')
ylabel('Error (%)')
title('Estimador vs. Error')
axis tight
box on
grid on