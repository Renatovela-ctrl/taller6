import numpy as np
import matplotlib.pyplot as plt
import control as ctrl

# ==========================================
# SECCIÓN 6.5: ACTIVIDAD RETO (PYTHON)
# ==========================================

# 1. Reemplaza con los valores de tus talleres anteriores

R = 5.0; 
L = 0.1; 
C_val = 220e-6; 
Kp = 8.55; 
Ki = 637.33; 
Kd = 0.02;

# Planta RLC
num_planta = [1]
den_planta = [L * C_val, R * C_val, 1]
G_planta = ctrl.tf(num_planta, den_planta)

# Controlador PID: C(s) = Kp + Ki/s + Kd*s = (Kd*s^2 + Kp*s + Ki)/s
num_pid = [Kd, Kp, Ki]
den_pid = [1, 0]
C_pid = ctrl.tf(num_pid, den_pid)

# Armar el lazo cerrado
Lazo_abierto = ctrl.series(C_pid, G_planta)
G_lazo_cerrado = ctrl.feedback(Lazo_abierto, 1)

print("--- Actividad Reto (Python) ---")
print("Polos del sistema a lazo cerrado:")
print(ctrl.poles(G_lazo_cerrado))

# Generar gráficas
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10, 5))

# Respuesta al escalón
t, y = ctrl.step_response(G_lazo_cerrado)
ax1.plot(t, y)
ax1.set_title('Respuesta al Escalón Lazo Cerrado (PID-RLC)')
ax1.set_xlabel('Tiempo (s)')
ax1.set_ylabel('Amplitud')
ax1.grid(True)

# Diagrama de polos y ceros
ctrl.pzmap(G_lazo_cerrado, ax=ax2, plot=True)
ax2.set_title('Diagrama de Polos y Ceros')

plt.tight_layout()

# Guardar imagen automáticamente
plt.savefig('reto_pid_rlc_python.png')
print("Imagen 'reto_pid_rlc_python.png' guardada con éxito en el directorio actual.")

plt.show()