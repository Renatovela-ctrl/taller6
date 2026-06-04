num = [0 1];
den = [1 2 3 4 5];

pole(G)
zero(G)

G = tf(num, den);

subplot(1, 2, 1)
step(G)
subplot(1, 2, 2)
[p, z] = pzmap(G);
plot(real(p), imag(p), 'rx', 'MarkerSize', 15, 'LineWidth', 2);
hold on;
plot(real(z), imag(z), 'bo', 'MarkerSize', 8, 'LineWidth', 2);
sgrid;
title("Diagrama de polos y ceros");
hold off;