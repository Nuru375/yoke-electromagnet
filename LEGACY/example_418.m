% example_418
% this program develops the finite element method for
% the second triangular element
clear;clf
% location of the nodes
xy1= [4 0,
    0 0,
    4 3];
xy2= [0 3,
    0 0,
    4 3];
x1= xy1(:,1); y1= xy1(:,2);
x2= xy2(:,1); y2= xy2(:,2);
% plot of the triangular element along with the nodes
plot (x1,y1,'o')
text (x1(1)-0.3,y1(1)+0.3,'1','fontsize', 18)
text (x1(2)+0.6,y1(2)+0.3,'2','fontsize', 18)
text (x1(3)-0.3,y1(3)-0.3,'3','fontsize', 18)
hold on
line (x1,y1,'linewidth',3)
line ([x1(1) x1(3)], [y1(1) y1(3)],'linewidth',3)
% calculation of the voltage profile within the triangular element
square_matrix1 = [1 x1(1) y1(1);1 x1(2) y1(2);1 x1(3) y1(3)];
voltages1= [8;0;0];
inverse_matrix1 = inv(square_matrix1);
voltage_distribution1 = inverse_matrix1*voltages1
area1= (1/2)*abs(det(square_matrix1));
% plot of the triangular element along with the nodes
plot (x2,y2,'o','color','r')
text (x2(1)+0.3,y2(1)-0.3,'4','color','r','fontsize', 18)
text (x2(2)+0.3,y2(2)+0.6,'5','color','r','fontsize', 18)
text (x2(3)-0.6,y2(3)-0.3,'6','color','r','fontsize', 18)
pause
hold on
line (x2,y2,'color','r','linewidth',3)
line ([x2(1) x2(3)], [y2(1) y2(3)],'color','r','linewidth',3)
% calculation of the voltage profile within the triangular element
square_matrix2 = [1 x2(1) y2(1);1 x2(2) y2(2);1 x2(3) y2(3)];
voltages2= [0;8;0];
inverse_matrix2 = inv(square_matrix2);
voltage_distribution2 = inverse_matrix2*voltages2
area2= (1/2)*abs(det(square_matrix2));