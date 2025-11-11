clear
clc

fprintf("PROBLEMA 3. (a)\n\n");

% ---------------------- DADOS -----------------------

% Definição das funções fornecidas
Q = @(t) 9 + 5*cos(0.45*t).^2; % Fluxo (m^3/min)
c = @(t) 5.1*exp(-0.5*t) + 2*exp(0.15*t); % Concentração (mg/m^3)

% Intervalo de integração
t1 = 2; % minutos
t2 = 8; % minutos
n = 6; % Número de subintervalos

% Passo de integração
h = (t2 - t1) / n;

% Pontos de integração
t_values = linspace(t1, t2, n+1);
f_values = Q(t_values) .* c(t_values);

% Calcular a integral pela regra dos trapézios
a_trapezios = (h / 2) * (f_values(1) + 2 * sum(f_values(2:end-1)) + f_values(end));

fprintf('Massa total (Regra dos Trapézios): %.4f mg\n', a_trapezios);


% ---------------------- PLOTTING -----------------------

f = @(t) Q(t) .* c(t); % Função a integrar

% Ponto contínuo para a curva real
t_fine = linspace(t1, t2, 1000); % Mais pontos para uma curva suave
f_fine = f(t_fine);

figure;
hold on;

% Plotar a curva contínua da função real
plot(t_fine, f_fine, 'b-', 'LineWidth', 2, 'DisplayName', 'f(t) = Q(t) * c(t)');

% Plotar os trapézios
for i = 1:n
    x_trap = [t_values(i), t_values(i), t_values(i+1), t_values(i+1)];
    y_trap = [0, f_values(i), f_values(i+1), 0];
    fill(x_trap, y_trap, 'cyan', 'FaceAlpha', 0.5, 'EdgeColor', 'black', 'DisplayName', 'Trapézio');
end

% Destaque nos pontos utilizados
plot(t_values, f_values, 'ro', 'MarkerSize', 8, 'DisplayName', 'Pontos utilizados');

% Legendas e configurações do gráfico
title('Regra dos Trapézios para Integração Numérica');
xlabel('t (min)');
ylabel('f(t) (mg/min)');
legend('Location', 'Best');
grid on;
hold off;