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
M_2 = A2 + B2

M_2eig = eig(M_2)
H2 = histogram(M_2eig, [-.5,.5, 1.5, 2.5, 3.5, 4.5])
ylabel("Multiplicites")
xlabel("Eigenvalues of M2")
