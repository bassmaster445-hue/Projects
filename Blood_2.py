import numpy as np
from scipy.integrate import odeint
import matplotlib.pyplot as plt

# Constants
pi = np.pi
R = 0.002  # Radius in meters (2 mm)
L = 0.1    # Length in meters (10 cm)
mu = 0.0035  # Viscosity in Pa·s
rho = 1050  # Density of blood in kg/m³
S = pi * R**2  # Cross-sectional area

# Time-varying pressure drop parameters
delta_P_mean = 13332.2  # Mean pressure drop in Pa (100 mmHg)
delta_P_amp = 6666.1    # Pressure amplitude in Pa (50 mmHg)
f = 1  # Frequency in Hz (60 bpm)

# Define the ODE for Q(t)
def flow_rate_ode(Q, t, R, L, rho, S):
    delta_P_t = delta_P_mean + delta_P_amp * np.sin(2 * pi * f * t)
    dQdt = - (4 * pi * R / S) * Q - (S / (2 * rho)) * (delta_P_t / L)
    return dQdt

# Time array
t = np.linspace(0, 5, 1000)  # 5 seconds

# Initial condition
Q0 = 0  # Initial flow rate

# Solve ODE
Q_solution = odeint(flow_rate_ode, Q0, t, args=(R, L, rho, S))

# Convert to mL/min
Q_ml_min = Q_solution * 6e7  # 1 m³/s = 6e7 mL/min

# Plot the result
plt.figure(figsize=(10, 6))
plt.plot(t, Q_ml_min, color='#ff7f0e')
plt.xlabel('Time (s)')
plt.ylabel('Flow Rate (mL/min)')
plt.title('Pulsatile Blood Flow Rate')
plt.grid(True)
plt.show()