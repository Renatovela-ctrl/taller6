% SECCIÓN 6.3.1: SISTEMAS DE PRIMER ORDEN
num_1 = [1];
den_1 = [2 1]; % Para 2s + 1, tau = 2
G_primer_orden = tf(num_1, den_1);

tau = 2; 
tiempo_estabilizacion = 4 * tau;

disp('--- Sistema de Primer Orden ---');
disp(['Tiempo de estabilización estimado (4*tau): ', num2str(tiempo_estabilizacion), ' segundos']);
disp('Polos del sistema:');
disp(roots(den_1));

[y1, t1] = step(G_primer_orden);

fig1 = figure('Name', 'Primer Orden', 'Position', [100, 100, 600, 400]);
plot(t1, y1, 'LineWidth', 1.5);
hold on;
yline(0.98, 'r--', '98% del valor final');
xline(tiempo_estabilizacion, 'g--', '4\tau (Aprox. estabilización)');
title('Respuesta al escalón - Sistema de primer orden');
xlabel('Tiempo (segundos)');
ylabel('Amplitud');
grid on;
hold off;
saveas(fig1, 'primer_orden_estabilizacion.png');


% SECCIÓN 6.3.2: SISTEMAS INESTABLES
num_g1 = [1]; den_g1 = [1 -0.5 4];
G1 = tf(num_g1, den_g1);

num_g2 = [1]; den_g2 = [25 -12.5 1];
G2 = tf(num_g2, den_g2);

fig2 = figure('Name', 'Sistemas Inestables', 'Position', [150, 150, 800, 600]);

subplot(2, 2, 1);
step(G1);
title('G1: Inestable Oscilante');

subplot(2, 2, 2);
pzmap(G1);
title('Diagrama de polos G1');

subplot(2, 2, 3);
step(G2);
title('G2: Inestable No Oscilante');

subplot(2, 2, 4);
pzmap(G2);
title('Diagrama de polos G2');

saveas(fig2, 'sistemas_inestables.png');
disp('Imágenes de la Sección 6.3 guardadas con éxito.');