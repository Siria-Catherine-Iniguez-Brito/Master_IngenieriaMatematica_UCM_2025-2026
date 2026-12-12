%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% BLOQUE II - CAP IV - Practica 1 %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% PRACTICA 6

% 4.1 Procesos con decaimiento exponencial

close all
clear all

lamb=input('Introducir el coeficiente A(2,2)>0.1 [I/T]: ');
disp(' ')
A=[0.1,0;0,lamb]; % Matriz de coeficientes de decaimiento [I/T]
dt=0.001; % Paso de tiempo [T]
tf=10; % Tiempo final [T]
tline=0:dt:tf; % Tiempos discretos [T]

% Estudiando la Matriz A
[vec,vap]=eig(A);
U1=vec(:,1);U2=vec(:,2);
disp(['Autovalores de A: ' num2str(eig(A)')]);
disp(['Autovectores de A: U1=[' num2str(U1') '] U2=[' num2str(U2') ']']);

c1=2;c2=0.5; % Coeficientes para la condición inicial [I]
N0=[c1*U1+c2*U2]; % Numeros de particulas iniciales [I]

%%%% Modelo Original
NO(:,1)=N0;

for i=2:length(tline)
    NO(:,i)=NO(:,i-1)-dt*A*NO(:,i-1);
end

figure(1)
clf
hold on
title('Modelo Original')
plot(tline,NO(1,:),'--r','linewidth',3)
plot(tline,NO(2,:),':b','linewidth',3)
xlabel('Time [T]')
ylabel('Individuos [I]')
legend('Pop 1','Pop 2')
grid on
box on

%%%% Modelos Adimensional y Simplificado
for jj=1:2
    clear NA tlinea NS
    tau=1/vap(jj,jj); %segundo caso para hacer 1/vap(2,2) [1/T]
    dta=dt/tau; % Paso de tiempo [1]
    tfa=10; % Tiempo final [1]
    tlinea=0:dta:tfa; % Tiempos discretos [1]
    NA(:,1)=NO(:,1)./N0;
    NS(1)=1; % Modelo simplificado

    for i=2:length(tlinea)
        NA(:,i)=NA(:,i-1)-dta*tau*(vap)*NA(:,i-1);
        NS(i)=NS(i-1)-dta*NS(i-1);
    end
    
    figure(1+jj)
    clf
    hold on
    title(['Modelo Adimensional con \tau=' num2str(tau)])
    plot(tlinea,NA(1,:),'--r','linewidth',3)
    plot(tlinea,NA(2,:),'-.b','linewidth',3)

    if tau>1
        error=norm([norm(NS-NA(1,:),2),norm(NA(2,:),2)],2)/norm([norm(NA(2,:),2),norm(NA(1,:),2)],2);
        plot(tlinea,NS,':c','linewidth',3)
        plot(tlinea,ones(size(NS)),':m','linewidth',3) % Modelo simplificado
        legend('Pop A. 1','Pop A. 2','Pop S. 1','Pop S. 2')
    else
        error=norm([norm(NS-NA(2,:),2),norm(1-NA(1,:),2)],2)/norm([norm(NA(2,:),2),norm(NA(1,:),2)],2);
        plot(tlinea,zeros(size(NS)),':c','linewidth',3) % Modelo simplificado
        plot(tlinea,NS,':m','linewidth',3)
        legend('Pop A. 1','Pop A. 2','Pop S. 1','Pop S. 2')
    end

    xlabel('A. Time [1]')
    ylabel('A. Individuos [1]')
    grid on
    box on
    disp(['Error relativo del modelo aproximado con tau=' num2str(tau) ' es ' num2str(100*error) ' (%)'])
end