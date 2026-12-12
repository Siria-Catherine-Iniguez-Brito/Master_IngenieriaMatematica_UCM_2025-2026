%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% BLOQUE II - CAP II - Practica 2 %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 3.2 Adimensionalización de ecuaciones diferenciales
clear all
close all 
clc

vlist = linspace(100,1000,5); % Listas de veocidades iniciales [m/s]
for j=1:length(vlist)
    disp(' ')
    disp(['Caso v=' num2str(vlist(j))]);
    disp(' ')

    % Parametros del modelo original
    v=vlist(j);   % Velocidad inicial [m/s]
    g=9.8;        % Acceleración gravedad [ms-2]
    R=6371000;    % Radio tierra [m]
    dt=0.001;      % Paso de tiempo [s]
    x(1)=0;       % Posición inicial objeto [m]
    x(2)=v*dt;    % Aproximación de Taylor de primer orden de la posición al tiempo
    tf=3600;      % Tiempo final de la simulación [s]
    tline=0:dt:tf;  % Tiempos discretos considerados [s]
   
    %Parametros del modelo adimensional

    epsilon = v^2/(g*R);
    dta = dt*v/R;
    xa(1) = 0;
    xa(2) = dta;
    tfa = tf * v/R;
    tlinea = 0:dta:tfa; 
    % Modelo completo con esquema de discretización de Taylor de order 2
    tic
    for i=3:length(tline)
        x(i)=max(2*x(i-1)-x(i-2)+dt^2*((-g*R^2)/(x(i-1)+R)^2),0);
        if x(i) == 0
            break
        end
    end
    tmpo(j) = toc; 
    disp(['Tiempo resolucion modelo original: ' num2str(tmpo(j)) 's'])
    
    % Modelo adimensional con esquema de discretizacion de Taylor de orden
    % 2
    tic; 
    for k =3:length(tlinea)
        xa(k) = max(2*xa(k-1) - xa(k-2) + dta^2*(-1/(epsilon*(xa(k-1)+1)^2)),0);
        if xa(k) == 0 
            break 
        end 
    end 
    tmpa(j) = toc; 
    disp(['Tiempo resolucion modelo adimensional:' num2str(tmpa(j)) 's'])
    %Calculamos el error 
    err(j)= 100*norm(x-xa*R,2)/norm(x,2); 
    disp(['Error relativo Original/Adimensonal =' num2str(err(j)) '%'])
    gant(j) = 100*(tmpa(j)-tmpo(j))/tmpo(j);
    disp(['Ganancia relativa de tiempo Adimensional vs Original: ' num2str(gant(j)) '%'])
    
    % Pintamos para cada caso las soluciones exactas y aproximadas
    figure(2*j-1)
    %figure(1);subplot(ceil(sqrt(length(vlist))),ceil(sqrt(length(vlist))),j)
    %%Para pintar todo en una sola figura
    hold on
    plot(tline(1:i),x(1:i),'linewidth',3,'color',[0.3 0.5 0])
    plot(tlinea(1:k)*(R/v),xa(1:k)*R,'--','linewidth',2,'color',[0.3 0 0.5])
    
    title(['Velocidad = ' num2str(vlist(j)) ' [m/s]'])
    legend('Original','Adimensional')
    xlabel('Tiempo t [s]')    
    ylabel('Altura [m]')
    axis tight
    box on
    grid on

    figure(2*j)
    hold on 
    plot (tlinea(1:k), xa(1:k),'LineWidth',3,'Color',[0.3 0.5 0])
    title(['Velocidad = ' num2str(vlist(j)) '[m/s]'])
    xlabel('Tiempo adimensional')
    ylabel('Altura adimensional')
    axis tight
    box on 
    grid on 
end
