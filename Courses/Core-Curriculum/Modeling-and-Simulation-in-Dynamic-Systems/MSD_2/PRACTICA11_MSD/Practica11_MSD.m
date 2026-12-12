% PRACTICA 11

% Expansión asintética y comparación de soluciones

a = 1; % Coeficiente de amortiguación
disp(' ')
disp(['Amortiguación a = ' num2str(a)])

tf = 20; % Tiempo final
dt = 0.1; % Paso de tiempo

tline = 0:dt:tf; % Discretización temporal
epsilon = 1; % Valor inicial

%%%%%%% Solución del problema directo
O(1) = epsilon; % Valor inicial de la solución
O(2) = O(1); % Segundo valor aproximado (velocidad inicial)

for i = 3:length(tline)
    % Esquema de diferencias finitas con el término no lineal
    O(i) = 2*O(i-1) - O(i-2) - dt^2 * (a*(O(i-1) - O(i-2))/dt + sin(O(i-1)));
end

% Graficar la solución directa
figure(1)
clf
plot(tline, O, 'b')
box on
grid on
axis tight
title('Solución directa')
xlabel('Tiempo')
ylabel('Valor')

%%%%%%% Solución con expansión regular (O1)

Oe(1) = 1; % Valor inicial
Oe(2) = Oe(1); % Segundo valor aproximado

for i = 3:length(tline)
    % Esquema con expansión asintótica (sin(O) ≈ O)
    Oe(i) = 2*Oe(i-1) - Oe(i-2) - dt^2 * (a*(Oe(i-1) - Oe(i-2))/dt + Oe(i-1));
end

% Graficar la solución aproximada
figure(2)
clf
plot(tline, Oe, 'r')
box on
grid on
axis tight
title('Solución por expansión asintótica')
xlabel('Tiempo')
ylabel('Valor')

%%%%%%% Cálculo del error relativo
err = 100 * abs(O - Oe) / max(O);

disp(['El error promedio cometido es de ' num2str(mean(err)) ' (%)'])

% Comparación de soluciones
figure(3)
clf
hold on
plot(tline, O, 'b') % Solución directa
plot(tline, Oe, '--r') % Aproximación
plot(tline, O - Oe, 'k:') % Diferencia
box on
grid on
axis tight
title('Comparación entre Solución directa y Expansión')
xlabel('Tiempo')
ylabel('Valor')

legend('Solución directa','Expansión asintótica','Error')