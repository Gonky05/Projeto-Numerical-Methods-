function coeficientes = minimos_quadrados(valoresDeX, valoresDeY, grau, show_matrices)

    % Função para ajuste por mínimos quadrados
    % Parâmetros:
    % valoresDeX: vetor com os valores de x
    % valoresDeY: vetor com os valores de y
    % grau: grau do polinômio a ajustar
    % show_matrices: 1 para mostrar as matrizes, 0 se não
    %
    % Retorna:
    % coeficientes: vetor de coeficientes do polinômio ajustado


    % Número de elementos
    num_elementos = length(valoresDeX);

    % Validar se há pontos suficientes para o grau desejado
    if grau + 1 > num_elementos
        error('Número de pontos insuficiente para o ajuste ao grau especificado.');
    end

    % Construir a matriz de Vandermonde (Z)
    Z = zeros(num_elementos, grau + 1);
    for i = 1:num_elementos
        for j = 0:grau
            Z(i, j + 1) = valoresDeX(i)^j; % x^j
        end
    end

    % Resolver o sistema B = (Z^T*Z)^-1 * (Z^T*Y)
    Y = valoresDeY(:); % Vetor coluna de valores de Y
    coeficientes = flip(((Z' * Z) \ (Z' * Y)).'); % Z' é a transposta de Z

    if show_matrices == 1
        disp("Matriz de Vandermonde:");
        disp(Z);
        disp("Matriz de Y:");
        disp(Y);
    end
end