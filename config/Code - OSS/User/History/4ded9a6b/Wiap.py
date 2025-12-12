import numpy as np
import matplotlib.pyplot as plt

y = np.linspace(-3, 3, 200)   # valores de y
x = y**2                      # ecuación x = y²

plt.figure(figsize=(6,4))
plt.plot(x, y, label="x = y²")
plt.axhline(0, color="black", linewidth=0.8) # eje x
plt.axvline(0, color="black", linewidth=0.8) # eje y
plt.legend()
plt.grid(True)
plt.show()
