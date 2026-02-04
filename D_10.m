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

Z1 = zeros(2)
A2 = [Z1 C1; G1 Z1]
B2 = [A1 Z1; Z1 G1]
C2 = [A1 Z1; Z1 B1]
G2 = [G1 Z1; Z1 C1]

Z2 = zeros(4)
A3 = [Z2 C2; G2 Z2]
B3 = [A2 Z2; Z2 G2]
C3 = [A2 Z2; Z2 B2]
G3 = [G2 Z2; Z2 C2]

Z3 = zeros(8)
A4 = [Z3 C3; G3 Z3]
B4 = [A3 Z3; Z3 G3]
C4 = [A3 Z3; Z3 B3]
G4 = [G3 Z3; Z3 C3]

Z4 = zeros(16)
A5 = [Z4 C4; G4 Z4]
B5 = [A4 Z4; Z4 G4]
C5 = [A4 Z4; Z4 B4]
G5 = [G4 Z4; Z4 C4]

Z5 = zeros(32)
A6 = [Z5 C5; G5 Z5]
B6 = [A5 Z5; Z5 G5]
C6 = [A5 Z5; Z5 B5]
G6 = [G5 Z5; Z5 C5]


Z6 = zeros(64)
A7 = [Z6 C6; G6 Z6]
B7 = [A6 Z6; Z6 G6]
C7 = [A6 Z6; Z6 B6]
G7 = [G6 Z6; Z6 C6]

Z7 = zeros(128)
A8 = [Z7 C7; G7 Z7]
B8 = [A7 Z7; Z7 G7]
C8 = [A7 Z7; Z7 B7]
G8 = [G7 Z7; Z7 C7]

Z8 = zeros(256)
A9 = [Z8 C8; G8 Z8]
B9 = [A8 Z8; Z8 G8]
C9 = [A8 Z8; Z8 B8]
G9 = [G8 Z8; Z8 C8]

Z9 = zeros(512)
A10 = [Z9 C9; G9 Z9]
B10 = [A9 Z9; Z9 G9]
C10 = [A9 Z9; Z9 B9]
G10 = [G9 Z9; Z9 C9]

M10 = A10 + B10 + C10 + G10
M10'
D10 = M10 + M10'
D10_eig = eig(D10)
histogram(D10_eig)