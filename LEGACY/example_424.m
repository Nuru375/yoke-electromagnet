% example 4-24
% simple MoM (4 point charges)
clear
V=[-1 -1 1 1]';
P=[2 1 0.3333 0.3162;
   1 2 0.3162 0.3333;
   0.3333 0.3162 2 1;
   0.3162 0.3333 1 2];
Q=P\V
