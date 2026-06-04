% ==========================================
% SECCIÓN 6.5: ACTIVIDAD RETO (MATLAB)
% ==========================================

R = 5.0; 
L = 0.1; 
C = 220e-6; 
Kp = 8.55; 
Ki = 637.33; 
Kd = 0.02;

% Planta RLC: G(s) = 1 / (LC*s^2 + RC*s + 1)
num_planta = [1];
den_planta = [L*C, R*C, 1];
G_planta = tf(num_planta, den_planta);

% Controlador PID
C_pid = pid(Kp, Ki, Kd);

% Armar el lazo cerrado
Lazo_abierto = series(C_pid, G_planta);
G_lazo_cerrado = feedback(Lazo_abierto, 1);

disp('--- Actividad Reto (MATLAB) ---');
disp('Polos del sistema a lazo cerrado:');
disp(pole(G_lazo_cerrado));

% Generar gráficas
fig3 = figure('Name', 'Reto PID-RLC', 'Position', [200, 200, 800, 400]);

subplot(1, 2, 1);
step(G_lazo_cerrado);
title('Respuesta al Escalón Lazo Cerrado (PID-RLC)');
grid on;

subplot(1, 2, 2);
[p, z] = pzmap(G_lazo_cerrado);
plot(real(p), imag(p), 'rx', 'MarkerSize', 10, 'LineWidth', 2); hold on;
plot(real(z), imag(z), 'bo', 'MarkerSize', 8, 'LineWidth', 2);
sgrid;
title('Diagrama de Polos y Ceros');
hold off;

% Guardar imagen automáticamente
saveas(fig3, 'reto_pid_rlc_matlab.png');
disp('Imagen de la Actividad Reto guardada con éxito.');