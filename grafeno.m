clear; clc; close all;


distancia_ligacao = 1;      
num_celulas_x = 12;
num_celulas_y = 12;


vetor1 = distancia_ligacao * [sqrt(3), 0];
vetor2 = distancia_ligacao * [sqrt(3)/2, 3/2];

%subrede
deslocamento = distancia_ligacao * [0, 1];

atomos_A = [];
atomos_B = [];

%rede
for i = 0:num_celulas_x-1
    for j = 0:num_celulas_y-1
        
        base = i*vetor1 + j*vetor2;
        
        
        atomos_A = [atomos_A; base];
        
        
        atomos_B = [atomos_B; base + deslocamento];
    end
end

figure;
hold on;


for i = 1:size(atomos_A,1)
    for j = 1:size(atomos_B,1)
        
        dx = atomos_A(i,1) - atomos_B(j,1);
        dy = atomos_A(i,2) - atomos_B(j,2);
        distancia = sqrt(dx^2 + dy^2);
        
        if distancia < 1.1 * distancia_ligacao
            plot([atomos_A(i,1), atomos_B(j,1)], ...
                 [atomos_A(i,2), atomos_B(j,2)], ...
                 'Color', [0.6 0.6 0.6], 'LineWidth', 1.2);
        end
    end
end


scatter(atomos_A(:,1), atomos_A(:,2), 40, 'k', 'filled');
scatter(atomos_B(:,1), atomos_B(:,2), 40, 'k', 'filled');

axis equal;
axis off;

title('Camada Bidimensional de Grafeno', 'FontSize', 14);
