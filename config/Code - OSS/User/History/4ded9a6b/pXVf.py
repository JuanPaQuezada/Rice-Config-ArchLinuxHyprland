import numpy as np
import matplotlib.pyplot as plt
import matplotlib
matplotlib.use('Qt5Agg')  # Usar backend Qt
from mpl_toolkits.mplot3d import Axes3D

t = np.linspace(-2, 2, 200)

# Parametrización x = i y -> x_real=0, x_imag = t, y_real=t, y_imag=0
x_real_1 = np.zeros_like(t)
x_imag_1 = t
y_real_1 = t
y_imag_1 = np.zeros_like(t)

# Parametrización x = -i y -> x_real=0, x_imag=-t, y_real=t, y_imag=0
x_real_2 = np.zeros_like(t)
x_imag_2 = -t
y_real_2 = t
y_imag_2 = np.zeros_like(t)

fig = plt.figure(figsize=(7,5))
ax = fig.add_subplot(111, projection='3d')

ax.plot(x_imag_1, y_real_1, np.zeros_like(t), label="x = i y")
ax.plot(x_imag_2, y_real_2, np.zeros_like(t), label="x = -i y")

ax.set_xlabel("Im(x)")
ax.set_ylabel("Re(y)")
ax.set_zlabel("Altura ficticia")
ax.legend()
plt.show()
