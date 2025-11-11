clear
clc

fprintf("PROBLEMA 3. (b)\n\n");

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
f_values_simpson = Q(t_values) .* c(t_values);

% Calcular a integral pela regra de Simpson
a_simpson = (h / 3) * (f_values_simpson(1) + f_values_simpson(end) + ...
    4 * sum(f_values_simpson(2:2:end-1)) + 2 * sum(f_values_simpson(3:2:end-2)));


fprintf('Massa total (Regra de Simpson): %.4f mg\n', a_simpson);


% ---------------------- PLOTTING -----------------------


f = @(t) Q(t) .* c(t); % Função total a integrar

% Pontos contínuos para a curva real
t_fine = linspace(t1, t2, 1000); % Mais pontos para uma curva suave
f_fine = f(t_fine);

figure;
hold on;

% Plotar a curva contínua da função real
plot(t_fine, f_fine, 'b-', 'LineWidth', 2, 'DisplayName', 'f(t) = Q(t) * c(t)');

% Plotar as parábolas da Regra de Simpson
for i = 1:2:n-1
    % Pegar nos três pontos do subintervalo (t_i, t_i+1, t_i+2)
    t_parabola = t_values(i:i+2);
    f_parabola = f_values_simpson(i:i+2);
    
    % Construir a parábola que passa pelos três pontos
    t_fit = linspace(t_parabola(1), t_parabola(end), 100); % Mais pontos para suavizar a parábola
    p_coeffs = polyfit(t_parabola, f_parabola, 2); % Ajuste de uma parábola (polinômio de grau 2)
    f_fit = polyval(p_coeffs, t_fit); % Avaliar a parábola nos novos pontos
    
    % Preencher a área da parábola
    fill([t_fit, fliplr(t_fit)], [f_fit, zeros(size(f_fit))], 'cyan', 'FaceAlpha', 0.5, 'EdgeColor', 'black');
end

% Destaque nos pontos utilizados
plot(t_values, f_values_simpson, 'ro', 'MarkerSize', 8, 'DisplayName', 'Pontos utilizados');

% Legendas e configurações do gráfico
title('Regra de Simpson para Integração Numérica');
xlabel('t (min)');
ylabel('f(t) (mg/min)');
legend('Location', 'Best');
grid on;
hold off;