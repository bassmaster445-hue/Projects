syms x
%Edit histogram appearance
%build smaller matrices
A1 = [1 0; 0 1]
B1 = [1 1; 1 1]
Z1 = [0 0; 0 0]
Z2 = zeros(4)
Z3 = zeros(8)
Z4 = zeros(2^4)
Z5 = zeros(2^5)
Z6 = zeros(2^6)
Z7 = zeros(2^7)
Z8 = zeros(2^8)
Z9 = zeros(2^9)
I1 = [1 0; 0 1]
I2 = eye(4)
I3 = eye(8)
I4 = eye(2^4)
I5 = eye(2^5)
I6 = eye(2^6)
I7 = eye(2^7)
I8 = eye(2^8)
I9 = eye(2^9)

%Build A2/B2/M2
A2 = [A1 Z1 ; Z1 B1]
B2 = [B1 I1; I1 A1]

%Build A3/B3/M3
A3 = [A2 Z2; Z2 B2]
B3 = [B2 I2; I2 A2]

%Build A4/B4/M4
A4 = [A3 Z3; Z3 B3]
B4 = [B3 I3; I3 A3]
M4 = A4 + B4

%Build A5/B5/M5
A5 = [A4 Z4; Z4 B4]
B5 = [B4 I4; I4 A4]
M5 = A5 + B5

%Build A6/B6/M6
A6 = [A5 Z5; Z5 B5]
B6 = [B5 I5; I5 A5]
M6 = A6 + B6

%Build A7/B7/M7
A7 = [A6 Z6; Z6 B6]
B7 = [B6 I6; I6 A6]
M7 = A7 + B7

%Build A8/B8/M8
A8 = [A7 Z7; Z7 B7]
B8 = [B7 I7; I7 A7]
M8 = A8 + B8

%Build A9/B9/M9
A9 = [A8 Z8; Z8 B8]
B9 = [B8 I8; I8 A8]
M9 = A9 + B9

%Build A10/B10/M10
A10 = [A9 Z9; Z9 B9]
B10 = [B9 I9; I9 A9]
M10 = A10 + B10

m10_eig = eig(M10)
histogram(m10_eig, [-8.5, -7.5, -6.5, -5.5, -4.5, -3.5, -2.5, -1.5, -.5, .5, 1.5, 2.5, 3.5, 4.5, 5.5, 6.5, 7.5, 8.5, 9.5, 10.5, 11.5, 12.5])
ylabel("Multiplicities")
xlabel("Eigenvalues of M10")
%M10_char = charpoly(M10, x)
%factor(M10_char, x)