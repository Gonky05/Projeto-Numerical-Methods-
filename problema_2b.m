clear
clc

% ----------------- Dados --------------------

fprintf("PROBLEMA 2. (b)\n\n");

T = [0, 8, 16, 24, 32, 40, 48];
CO2 = [14.650, 11.853, 9.871, 8.428, 7.300, 6.433, 5.484];

fprintf("Coeficientes do polinomio interpolador:\n");
coeficientes = newton_interpolacao(T, CO2);
disp(coeficientes);


% ------------------ PLOTTING ----------------


% Para visualizar o polinômio ajustado e os pontos
T_plot = linspace(0, 48, 100); % Pontos para o gráfico
CO2_plot = polyval(coeficientes, T_plot);

% Plottar os resultados
figure;
plot(T, CO2, 'o', 'MarkerSize', 8, 'DisplayName', 'Dados'); hold on;
plot(T_plot, CO2_plot, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Polinômio Ajustado');
xlabel('Temperatura (°C)');
ylabel('CO2 (mg/L)');
title('Função do polinomio de interpolaçãoo de newton');
legend;
grid on;
