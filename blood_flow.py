import numpy as np
import matplotlib.pyplot as plt

# Step 1: Define parameters for blood flow
# Typical values for a coronary artery
r = 0.002  # Radius in meters (2 mm)
L = 0.1    # Length in meters (10 cm)
mu = 0.0035  # Viscosity of blood in Pa·s
pi = np.pi

# Step 2: Function for Poiseuille's Law (steady flow)
def poiseuille_flow(radius, delta_P, mu, L):
    """
    Calculate the flow rate using Poiseuille's Law.
    
    Parameters:
    - radius (m): Radius of the artery
    - delta_P (Pa): Pressure difference
    - mu (Pa·s): Viscosity of blood
    - L (m): Length of the artery
    
    Returns:
    - Q (m³/s): Flow rate
    """
    return (pi * radius**4 * delta_P) / (8 * mu * L)

# Step 3: Steady flow calculation
# Pressure difference for steady flow (e.g., 100 mmHg)
delta_P_steady = 13332  # 100 mmHg in Pa (1 mmHg ≈ 133.32 Pa)
Q_steady = poiseuille_flow(r, delta_P_steady, mu, L)
Q_steady_ml_min = Q_steady * 6e7  # Convert to mL/min (1 m³/s = 6e7 mL/min)

print(f"Steady flow rate for r = 2 mm: {Q_steady_ml_min:.2f} mL/min")

# Step 4: Plot flow rate vs. radius for steady flow
radii = np.linspace(0.001, 0.003, 100)  # Radius range: 1 mm to 3 mm
flow_rates = [poiseuille_flow(radius, delta_P_steady, mu, L) * 6e7 for radius in radii]

plt.figure(figsize=(10, 6))
plt.plot(radii * 1000, flow_rates, color='#1f77b4')  # Convert radius to mm
plt.xlabel('Artery Radius (mm)')
plt.ylabel('Flow Rate (mL/min)')
plt.title('Blood Flow Rate vs. Artery Radius (Steady Flow)')
plt.grid(True)
plt.show()

# Step 5: Pulsatile flow simulation
# Define time-varying pressure difference
# Mean pressure: 100 mmHg, Amplitude: 50 mmHg, Heart rate: 60 bpm (1 Hz)
delta_P_mean = 13332  # 100 mmHg in Pa
delta_P_amp = 6666    # 50 mmHg in Pa
f = 1  # Frequency (1 Hz for 60 bpm)
T = 1 / f  # Period (s)

t = np.linspace(0, 5, 1000)  # Time range: 5 seconds
delta_P_t = delta_P_mean + delta_P_amp * np.sin(2 * pi * f * t)

# Compute time-dependent flow rate
Q_t = [poiseuille_flow(r, dp, mu, L) * 6e7 for dp in delta_P_t]  # Flow rate in mL/min

# Step 6: Plot pulsatile flow
plt.figure(figsize=(10, 6))
plt.plot(t, Q_t, color='#ff7f0e')
plt.xlabel('Time (s)')
plt.ylabel('Flow Rate (mL/min)')
plt.title('Pulsatile Blood Flow Rate')
plt.grid(True)
plt.show()