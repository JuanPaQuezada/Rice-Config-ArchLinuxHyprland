import numpy as np
import matplotlib.pyplot as plt

x = np.linspace(-5, -0.1, 200)
x2 = np.linspace(0.1, 5, 200)

plt.figure(figsize=(6,6))
# y = 1/x
plt.plot(x, 1/x, label="y = 1/x", color="blue")
plt.plot(x2, 1/x2, color="blue")

# x = 1/y -> equivalente a y = 1/x reflejada
y = np.linspace(-5, -0.1, 200)
y2 = np.linspace(0.1, 5, 200)
plt.plot(1/y, y, label="x = 1/y", color="red")
plt.plot(1/y2, y2, color="red")

plt.axhline(0, color="black", linewidth=0.8)
plt.axvline(0, color="black", linewidth=0.8)
plt.grid(True)
plt.legend()
plt.show()
