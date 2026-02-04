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
eig(D2)
% hist(D)

Z2 = zeros(4)
A3 = [Z2 C2; G2 Z2]
B3 = [A2 Z2; Z2 G2]
C3 = [A2 Z2; Z2 B2]
G3 = [G2 Z2; Z2 C2]
M3 = A3 + B3 + C3 + G3
M3'
D3 = M3 + M3'
eig(D3)

Z3 = zeros(8)
A4 = [Z3 C3; G3 Z3]
B4 = [A3 Z3; Z3 G3]
C4 = [A3 Z3; Z3 B3]
G4 = [G3 Z3; Z3 C3]

M4 = A4 + B4 + C4 + G4
M4'
D4 = M4 + M4'
eig(D4)

Z4 = zeros(16)
A5 = [Z4 C4; G4 Z4]
B5 = [A4 Z4; Z4 G4]
C5 = [A4 Z4; Z4 B4]
G5 = [G4 Z4; Z4 C4]

M5 = A5 + B5 + C5 + G5
M5'
D5 = M5 + M5'
eig(D5)

Z5 = zeros(32)
A6 = [Z5 C5; G5 Z5]
B6 = [A5 Z5; Z5 G5]
C6 = [A5 Z5; Z5 B5]
G6 = [G5 Z5; Z5 C5]

M6 = A6 + B6 + C6 + G6
M6'
D6 = M6 + M6'
eig(D6)

Z6 = zeros(64)
A7 = [Z6 C6; G6 Z6]
B7 = [A6 Z6; Z6 G6]
C7 = [A6 Z6; Z6 B6]
G7 = [G6 Z6; Z6 C6]

M7 = A7 + B7 + C7 + G7
M7'
D7 = M7 + M7'
eig(D7)

Z7 = zeros(128)
A8 = [Z7 C7; G7 Z7]
B8 = [A7 Z7; Z7 G7]
C8 = [A7 Z7; Z7 B7]
G8 = [G7 Z7; Z7 C7]

M8 = A8 + B8 + C8 + G8
M8'
D8 = M8 + M8'
eig(D8)

Z8 = zeros(256)
A9 = [Z8 C8; G8 Z8]
B9 = [A8 Z8; Z8 G8]
C9 = [A8 Z8; Z8 B8]
G9 = [G8 Z8; Z8 C8]

M9 = A9 + B9 + C9 + G9
M9'
D9 = M9 + M9'
eig(D9)

Z9 = zeros(512)
A10 = [Z9 C9; G9 Z9]
B10 = [A9 Z9; Z9 G9]
C10 = [A9 Z9; Z9 B9]
G10 = [G9 Z9; Z9 C9]

M10 = A10 + B10 + C10 + G10
M10'
D10 = M10 + M10'
eig(D10)



