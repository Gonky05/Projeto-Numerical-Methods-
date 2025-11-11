function coef = newton_interpolacao(x, fx)
    % newton_interpolation - Calcula os coeficientes do polinômio interpolador
    % usando o método de interpolação de Newton.
    %
    %   x - Vetor dos valores de x (n x 1 ou 1 x n)
    %   fx - Vetor dos valores de f(x) correspondentes (n x 1 ou 1 x n)
    %
    %   coef - Coeficientes do polinômio interpolador em ordem de maior
    %          para menor potência.


    n = length(x);
    if length(fx) ~= n
        error('Os vetores x e fx devem ter o mesmo comprimento.');
    end

    % Constrói a tabela de diferenças divididas
    div_diff = zeros(n, n);
    div_diff(:, 1) = fx(:); % Primeira coluna é f(x)

    for j = 2:n
        for i = 1:n-j+1
            div_diff(i, j) = (div_diff(i+1, j-1) - div_diff(i, j-1)) / (x(i+j-1) - x(i));
        end
    end

    % Coeficientes do polinômio interpolador na forma de Newton
    % ou seja, f[x0], f[x0, x1], f[x0, x1, x2] ...
    newton_coeff = div_diff(1, :);

    % Monta o polinómio interpolador P(x) (coeficientes em ordem de
    % maior para menor potência)
    coef = montaPolinomioInterpolador(newton_coeff, x);

end


function coefs = montaPolinomioInterpolador(newton_coeff, x)
    % montaPolinomioInterpolador (FUNC. AUXILIAR) - Converte os coeficientes 
    % da forma de Newton para a forma padrão do polinômio.
    %
    %   newton_coeff - Coeficientes do polinômio na forma de Newton.
    %   x - Vetor de pontos x utilizados na interpolação.
    %
    %   coefs - Coeficientes do polinômio P(x) (ordem de maior para menor potência).

    n = length(newton_coeff);
    coefs = zeros(1, n);

    % Polinômio inicial é apenas o coeficiente inicial de Newton
    current_poly = 1;
    coefs(n) = newton_coeff(1); % Coeficiente de maior potência

    % adiciona os termos de Newton ao polinômio
    for k = 2:n
        current_poly = conv(current_poly,[1, -x(k-1)]); % Multiplica por (x - x_k)
        coefs = coefs + newton_coeff(k) * [zeros(1, n-length(current_poly)), current_poly];
    end
end

