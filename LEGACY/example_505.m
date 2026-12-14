% example 505
% calculation of the mutual inductance between two coils
clear; clf;
R=0.5
FUN=inline('cos(x)./sqrt(3-cos(x))');
Q=quad(FUN,0,2*pi);
C=Q/2/sqrt(2)
M=C*R