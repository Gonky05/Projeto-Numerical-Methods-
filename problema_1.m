clear
clc

function root = newton_method(f, f_prime, x0, TOL, NMAX, show_exec)

    % f: função anónima
    % f_prime: derivada de f como função anónima
    % x0: estimativa inicial
    % TOL: tolerância para a convergência
    % NMAX: número máximo de iteradas
    % show_exec: 1 para mostrar execução passo a passo, 0 caso contrário

    xn = x0;
    
    if (show_exec == 1)
        fprintf("\nIteração\tAproximação (xn)\n");
    end

    for i = 1:NMAX
        fxn = f(xn);
        fpxn = f_prime(xn);
        
        % Verificar a divisão por zero
        if abs(fpxn) < eps
            fprintf("Derivada próxima de zero na iteração %d.\n", i);
            root = NaN;
            return;
        end
        
        % iterada do método de newton
        xn_next = xn - (fxn / fpxn);
        
        if show_exec == 1
            fprintf("%d\t\t%.10f\n", i, xn_next);
        end
        
        % Critério de convergência
        if abs(xn_next - xn) < TOL
            root = xn_next;
            return;
        end
        
        xn = xn_next;
    end
    
    % Caso não convirga
    fprintf("O método não convergiu após %d iterações.\n", NMAX);
    root = NaN;
end


% ------------------------ DADOS -------------------

fprintf("PROBLEMA 1.\n\n");

g = 9.8; 
h0 = 5000; 
m = 3e-5; 
k = 2.53e-7;

% Definição da função h(t) como symbolic
syms t;
h_sym = h0 - (m*g/k)*t + (m^2 * g / k^2) * (1 - exp(-k*t/m));

% Converter para funções anônimas
h = matlabFunction(h_sym);
h_prime_sym = diff(h_sym, t);
h_prime = matlabFunction(h_prime_sym);

% exibir a função iteradora
iteradora = matlabFunction(t - h(t) / h_prime(t), 'vars', {t});
fprintf("\nFunção iteradora: t_{n+1} = t_n - h(t_n)/h'(t_n) = \n");
disp(vpa(iteradora(t), 4));


% Parametros do método de Newton
TOL = 1e-5;
NMAX = 100;
x0 = 10; % Estimativa inicial (escolher próximo do tempo estimado)


% Resolver com o método de Newton
root = newton_method(h, h_prime, x0, TOL, NMAX, 1);


% Mostrar resultado
if isnan(root)
    fprintf("\nO método falhou em encontrar uma solução.\n");
else
    fprintf("\nA gota atingiu o solo após %.4f segundos.\n", root);
end