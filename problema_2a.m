clear
clc

% ------------------ TESTE ------------------

fprintf("PROBLEMA 2. (a)\n\n");

% Dados fornecidos
T = [0, 8, 16, 24, 32, 40, 48];
CO2 = [14.650, 11.853, 9.871, 8.428, 7.300, 6.433, 5.484];

grau = 3;
coeficientes = minimos_quadrados(T, CO2, grau, 1);

% Exibir os coeficientes
fprintf("Coeficientes do polinômio ajustado de grau %d (potências descendentes) :\n", grau);
disp(coeficientes);


% ------------------ PLOTTING ----------------


% Para visualizar o polinômio ajustado e os pontos
T_plot = linspace(0, 48, 100); % Pontos para o gráfico
CO2_plot = polyval(coeficientes, T_plot);

% Plottar os resultados
figure;
plot(T, CO2, 'o', 'MarkerSize', 8, 'DisplayName', 'Dados'); hold on;
plot(T_plot, CO2_plot, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Polinômio Ajustado');
xlabel('Temperatura (°C)');
ylabel('CO2 (mg/L)');
title('Ajuste Polinomial de Grau 3');
legend;
grid on;
