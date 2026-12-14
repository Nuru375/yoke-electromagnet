% example_417
% this program develops the finite element method for
% the first triangular element
clear;clf
% location of the nodes
xy1= [4 0,
    0 0,
    4 3];
x1= xy1(:,1); y1= xy1(:,2);
% plot of the triangular element along with the nodes
plot (x1,y1,'o')
text (x1(1)-0.3,y1(1)+0.3,'1','fontsize', 18)
text (x1(2)+0.6,y1(2)+0.3,'2','fontsize', 18)
text (x1(3)-0.3,y1(3)-0.3,'3','fontsize', 18)
pause
hold on
line (x1,y1,'linewidth',3)
line ([x1(1) x1(3)], [y1(1) y1(3)],'linewidth',3)
% calculation of the voltage profile within the triangular element
square_matrix1 = [1 x1(1) y1(1);1 x1(2) y1(2);1 x1(3) y1(3)]
voltages1= [0;8;0]
inverse_matrix1 = inv(square_matrix1)
voltage_distribution1 = inverse_matrix1*voltages1
area1= (1/2)*abs(det(square_matrix1))