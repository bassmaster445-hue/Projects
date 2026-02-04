% Initialize base case
A0 = 1;
B0 = 1;
C0 = 1;
G0 = 1;

% n = 1
M1 = A0 + B0 + C0 + G0;
D1 = M1 + M1';
eig_D1 = eig(D1);

% Recursive matrices
Z1 = zeros(2);
A1 = [0 C0; G0 0];
B1 = [A0 0; 0 G0];
C1 = [A0 0; 0 B0];
G1 = [G0 0; 0 C0];
M2 = A1 + B1 + C1 + G1;
D2 = M2 + M2';
eig_D2 = eig(D2);

Z2 = zeros(4);
A2 = [Z1 C1; G1 Z1];
B2 = [A1 Z1; Z1 G1];
C2 = [A1 Z1; Z1 B1];
G2 = [G1 Z1; Z1 C1];
M3 = A2 + B2 + C2 + G2;
D3 = M3 + M3';
eig_D3 = eig(D3);

Z3 = zeros(8);
A3 = [Z2 C2; G2 Z2];
B3 = [A2 Z2; Z2 G2];
C3 = [A2 Z2; Z2 B2];
G3 = [G2 Z2; Z2 C2];
M4 = A3 + B3 + C3 + G3;
D4 = M4 + M4';
eig_D4 = eig(D4);

Z4 = zeros(16);
A4 = [Z3 C3; G3 Z3];
B4 = [A3 Z3; Z3 G3];
C4 = [A3 Z3; Z3 B3];
G4 = [G3 Z3; Z3 C3];
M5 = A4 + B4 + C4 + G4;
D5 = M5 + M5';
eig_D5 = eig(D5);

Z5 = zeros(32);
A5 = [Z4 C4; G4 Z4];
B5 = [A4 Z4; Z4 G4];
C5 = [A4 Z4; Z4 B4];
G5 = [G4 Z4; Z4 C4];
M6 = A5 + B5 + C5 + G5;
D6 = M6 + M6';
eig_D6 = eig(D6);

Z6 = zeros(64);
A6 = [Z5 C5; G5 Z5];
B6 = [A5 Z5; Z5 G5];
C6 = [A5 Z5; Z5 B5];
G6 = [G5 Z5; Z5 C5];
M7 = A6 + B6 + C6 + G6;
D7 = M7 + M7';
eig_D7 = eig(D7);

Z7 = zeros(128);
A7 = [Z6 C6; G6 Z6];
B7 = [A6 Z6; Z6 G6];
C7 = [A6 Z6; Z6 B6];
G7 = [G6 Z6; Z6 C6];
M8 = A7 + B7 + C7 + G7;
D8 = M8 + M8';
eig_D8 = eig(D8);

Z8 = zeros(256);
A8 = [Z7 C7; G7 Z7];
B8 = [A7 Z7; Z7 G7];
C8 = [A7 Z7; Z7 B7];
G8 = [G7 Z7; Z7 C7];
M9 = A8 + B8 + C8 + G8;
D9 = M9 + M9';
eig_D9 = eig(D9);

Z9 = zeros(512);
A9 = [Z8 C8; G8 Z8];
B9 = [A8 Z8; Z8 G8];
C9 = [A8 Z8; Z8 B8];
G9 = [G8 Z8; Z8 C8];
M10 = A9 + B9 + C9 + G9;
D10 = M10 + M10';
eig_D10 = eig(D10);

% Store eigenvalues
eig_list = {eig_D1, eig_D2, eig_D3, eig_D4, eig_D5, eig_D6, eig_D7, eig_D8, eig_D9, eig_D10};

% Plot histograms with exact eigenvalues
figure;
for n = 1:10
    subplot(5, 2, n);
    eigenvalues = eig_list{n};
    % Get unique eigenvalues and their counts
    [unique_eigs, ~, idx] = unique(round(eigenvalues, 6));
    counts = histc(idx, 1:length(unique_eigs));
    bar(unique_eigs, counts, 0.5, 'FaceColor', 'b', 'EdgeColor', 'none'); % Width 0.5 for clarity
    title(['D_' num2str(n) ' Eigenvalue Histogram']);
    xlabel('Eigenvalue');
    ylabel('Multiplicity');
    grid on;
end
sgtitle('Histograms of Eigenvalues for D_n, n=1 to 10');