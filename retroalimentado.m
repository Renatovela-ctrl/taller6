G1 = tf([3], [1 0]);
G2 = tf([1], [1 0 1]);
H1 = 3,

pole(G1);
zero(G1);
pole(G2);
zero(G2);

Gs = series(G1, G2);
Geq = feedback(Gs, H1)

pole(Geq)
zero(Geq)

subplot(1, 2, 1)
step(Geq)
subplot(1, 2, 2)
[p, z] = pzmap(Geq);
plot(real(p), imag(p), 'rx', 'MarkerSize', 15, 'LineWidth', 2);
hold on;
plot(real(z), imag(z), 'bo', 'MarkerSize', 8, 'LineWidth', 2);
sgrid;
title("Diagrama de polos y ceros");
hold off;