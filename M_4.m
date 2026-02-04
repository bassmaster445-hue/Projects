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
I1 = [1 0; 0 1]
I2 = eye(4)
I3 = eye(8)
I4 = eye(2^4)
I5 = eye(2^5)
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

M4eig = eig(M4)
H4 = histogram(M4eig, [-2.5,-1.5,-.5,.5,1.5,2.5,3.5,4.5,5.5,6.5])
ylabel("Multiplicites")
xlabel("Eigenvalues of M4")
M4_char = charpoly(M4,x)
