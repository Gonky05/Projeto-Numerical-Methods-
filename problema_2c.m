clear
clc

% --------------------- Dados ---------------------

fprintf("PROBLEMA 2. (c)\n\n");

T = [0, 8, 16, 24, 32, 40, 48];
CO2 = [14.650, 11.853, 9.871, 8.428, 7.300, 6.433, 5.484];
grau = 3; % Grau do polinímio ajustado dos minimos quadrados
temp = 27; % Temperatura escolhida

coeficientes_minimos_quadrados = minimos_quadrados(T, CO2, grau, 0);
coeficientes_interpolacao_newton = newton_interpolacao(T, CO2);

fprintf("Coeficientes do polinômio ajustado de grau %d (potências descendentes) :\n", grau);
disp(coeficientes_minimos_quadrados);
fprintf("MINfwIMOS QUADRADOS -> Concentração de O2 a %d graus: ", temp);
disp(polyval(coeficientes_minimos_quadrados, temp));

fprintf("\n\nCoeficientes do polinomio interpolador:\n");
disp(coeficientes_interpolacao_newton);
fprintf("INTERPOLAÇÃO DE NEWTON -> Concentração de O2 a %d graus: ", temp);
disp(polyval(coeficientes_interpolacao_newton, temp));



% --------------------- PLOTTING -------------------


% Para visualizar o polinômio ajustado e os pontos
T_plot = linspace(0, 48, 100); % Pontos para o gráfico
CO2_plot1 = polyval(coeficientes_minimos_quadrados, T_plot);
CO2_plot2 = polyval(coeficientes_interpolacao_newton, T_plot);


% Plottar os resultados
figure;
plot(T, CO2, 'o', 'MarkerSize', 8, 'DisplayName', 'Dados'); hold on;
plot(T_plot, CO2_plot1, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Polinômio dos minimos quadrados');
plot(T_plot, CO2_plot2, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Polinômio da interpolacao de newton');
xlabel('Temperatura (°C)');
ylabel('CO2 (mg/L)');
title('Comparação entre os dois poliníomios');
legend;
grid on;