% example_419
% this program develops the finite element method for
% calculating the stored electrostatic energy in the triangle.
% this is an extension of Example (4.17).
clear;clf
voltages1= [8;0;0]
% location of the nodes
xy1= [4 0,
    0 0,
    4 3];
x=xy1(:,1);y=xy1(:,2);
S(1, 1) = (y(2) -y(3))^2 + (x(2) -x(3))^2;
S(1, 2) = (y(2) -y(3))*(y(3) -y(1)) + (x(2) -x(3))*(x(3) -x(1));
S(2, 1) = S(1, 2);
S(1, 3) = (y(3) -y(2))*(y(2) -y(1)) + (x(3) -x(2))*(x(2) -x(1));
S(3, 1) = S(1, 3);
S(2, 2) = (y(3) -y(1))^2 + (x(3) -x(1))^2;
S(2, 3) = (y(3) -y(1))*(y(1) -y(2)) + (x(3) -x(1))*(x(1) -x(2));
S(3, 2) = S(2, 3);
S(3, 3) = (y(1) -y(2))^2 + (x(1) -x(2))^2;
Smatrix = (1/24)*S
intermediate =Smatrix*voltages1;
electrostatic_energy = (1/2)*voltages1'*intermediate

