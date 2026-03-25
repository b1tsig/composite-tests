clear; clc;
 
temperatura_K = 300;  

densidade_portadores_cm2 = linspace(1e11, 1e13, 100);  
 
constante_boltzmann_eV = 8.617e-5;  
 

 
mobilidade_intrinseca_300K = 2e5;  % cm^2/V·s em 300K
 
mobilidade_fonons_acusticos = ...

    mobilidade_intrinseca_300K * (300 / temperatura_K);
 
 
energia_fonon_remoto_eV = 0.06;  
 
mobilidade_fonons_remotos = ...

    5e4 ./ (exp(energia_fonon_remoto_eV / (constante_boltzmann_eV * temperatura_K)) - 1);
 
 
constante_espalhamento_impurezas = 1e15;  
 
mobilidade_impurezas = ...

    constante_espalhamento_impurezas ./ densidade_portadores_cm2;
 
 
mobilidade_total_inversa = ...

    (1 ./ mobilidade_fonons_acusticos) + ...

    (1 ./ mobilidade_fonons_remotos) + ...

    (1 ./ mobilidade_impurezas);
 
mobilidade_total = 1 ./ mobilidade_total_inversa;
 
 
figure;

plot(densidade_portadores_cm2, mobilidade_total, 'LineWidth', 2);
 
xlabel('Densidade de portadores (cm^{-2})');

ylabel('Mobilidade (cm^2/V·s)');

title('Mobilidade do Grafeno sobre Substrato de SiO2');

grid on;
 
