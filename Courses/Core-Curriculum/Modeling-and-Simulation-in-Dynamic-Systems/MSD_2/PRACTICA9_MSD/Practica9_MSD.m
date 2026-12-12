% Practica 6- Soluciones autosimilares.

clear all
close all
val2t = 0;
intento = 0;
err(intento+1)=inf;

%% --- PARTE 2: VARIABLE ETA = X / SQRT(T) ---
while(err(intento+1)>0.01)&(intento<1000) % intentamos ajustar el resultado final
    intento=intento+1;
    val2t=val2t+0.00001;
    
    % Resolución de la EDO
    thet(1) = 0; % Condición inicial de la EDO
    thete(1) = 0; % Solución exacta
    
    deta = 0.001; % Paso de discretizacion de eta
    
    thet(2)=val2t; % Segunda condición inicial de la EDO
    thete(2)=erf(deta); % Solución exacta
    
    etaf = 5; % Valor final de eta
    eline = 0:deta:etaf; % Discretisacion de eta

    for i=3:length(eline)
        thet(i)= 2*thet(i-1)-thet(i-2)+deta^2*(-(eline(i)/2)*((thet(i-1)-thet(i-2))/deta));
        thete(i)=erf(deta*(i-1)/2);
    end

    err(intento+1)=abs(thet(end)-1); % Función de ajuste del valor final

    if err(intento+1)>=err(intento)
        break 
    end
end

errortot=norm(thet-thete,2)/norm(thete,2);
disp(['Error: ', num2str(100*errortot) '%']) %

figure 
hold on
plot(eline, thet) 
plot(eline, thete, 'r') 
xlabel('\eta') 
ylabel('\Theta') 
box on 
grid off 

% Extrapolación de la solución de la EDO al problema EDP
% simplificado
Lf = 5; % Distancia maxima
tf = 10; % Tiempo final
dx = 0.1; % Paso espacial
dt = 0.1; % Paso Temporal

xline=0:dx:Lf; % Discretización espacial
tline=dt:dt:tf; % Discretización Temporal

% Reconstrucción de la matriz de solución para la superficie
for j=1:length(tline)
    for i=1:length(xline)
        val=xline(i)/(sqrt(tline(j))); 
        [a,b]=min(abs(eline-val)); 
        sol(i,j)=thet(b); 
    end
end

[XG, YG]=meshgrid (tline, xline); 
figure(2)
clf
surface (XG,YG,sol) 
view([45,45]) 
xlabel('t^{*}') 
ylabel('x^{*}') 
	


%% --- PARTE 2: VARIABLE MU = X^2 / T ---
val2t_mu = 0;
intento_mu = 0;
err_mu(1) = inf;

while(err_mu(intento_mu+1)>0.01 & intento_mu<10000) % intentamos ajustar el resultado final
    intento_mu = intento_mu + 1;
    val2t_mu = val2t_mu + 0.0001;
    
    % Resolución de la EDO
    thet_mu(1) = 0; % Condición inicial de la EDO
    thet_mu(2) = val2t_mu;
    
    dmu = 0.001; % Paso de discretizacion de mu
    
    thet_mu(2)=val2t_mu; % Segunda condición inicial de la EDO
    
    
    muf = 250; % Valor final de eta
    muline = 0:dmu:muf; % Discretisacion de eta

    for i=3:length(muline)
        thet_mu(i)= 2*thet_mu(i-1)-thet_mu(i-2)+dmu^2*(-(2+muline(i))/(4*muline(i))*((thet_mu(i-1)-thet_mu(i-2))/dmu));
    end
    err_mu(intento_mu+1) = abs(thet_mu(end) - 1);

    if err_mu(intento_mu+1) >= err_mu(intento_mu)
        break
    end
end

% Extrapolación de la solución de la EDO al problema EDP simplificado
Lf = 5; % Distancia maxima
tf = 10; % Tiempo final
dx = 0.1; % Paso espacial
dt = 0.1; % Paso Temporal

xline=0:dx:Lf; % % Discretización espacial
tline=dt:dt:tf; % Discretización Temporal

% Reconstrucción de la matriz de solución para la superficie
for j=1:length(tline)
    for i=1:length(xline)
        val=xline(i).^2/(tline(j)); 
        [a,b]=min(abs(muline-val)); 
        sol_mu(i,j)=thet_mu(b); 
    end
end

[XG, YG]=meshgrid (tline, xline); 
figure
clf
surface (XG,YG,sol_mu) 
view([45,45]) 
xlabel('t^{*}') 
ylabel('x^{*}') 