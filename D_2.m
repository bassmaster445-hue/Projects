A0 = [1]
B0 = [1]
C0 = [1]
G0 = [1]
Z1 = zeros
M1 = A0 + B0 + C0 + G0
eig(M1)

A1 = [0 C0; G0 0]
B1 = [A0 0; 0 G0]
C1 = [A0 0; 0 B0]
G1 = [G0 0; 0 C0]

M1 = A1 + B1 + C1 + G1

Z1 = zeros(2)

A2 = [Z1 C1; G1 Z1]
B2 = [A1 Z1; Z1 G1]
C2 = [A1 Z1; Z1 B1]
G2 = [G1 Z1; Z1 C1]
M2 = A2 + B2 + C2 + G2
M2'
D2 = M2 + M2'
D2_eig = eig(D2)
histogram(D2_eig, [-2.5, -2.4, 3.9, 4.1, 6.4, 6.5, 7.9, 8.1])
