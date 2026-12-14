% example_420
% this program develops the finite element method for
% calculating the voltage of an unknown node of a triangle.
% this is an extension of Example (4.17).
clear;clf
known_voltages_transpose= [8;0;0]'
% location of the nodes of the known triangle.
xy1= [4 0,
    0 0,
    4 3];
x1= xy1(:,1); y1= xy1(:,2);
x =x1;y =y1;
plot (x1,y1,'o')
text (x1(1)-0.3,y1(1)+0.3,'1','fontsize', 18)
text (x1(2)+0.6,y1(2)+0.3,'2','fontsize', 18)
text (x1(3)-0.3,y1(3)-0.3,'3','fontsize', 18)
hold on
line (x1,y1,'linewidth',3)
line ([x1(1) x1(3)], [y1(1) y1(3)],'linewidth',3)
% location of the nodes of the unknown triangle
xy2= [0 3,
    0 0,
    4 3];
x2= xy2(:,1); y2= xy2(:,2);
xx=xy2(:,1);yy=xy2(:,2);
plot (x2,y2,'o','color','r')
text (x2(1)+0.3,y2(1)-0.3,'4','color','r','fontsize', 18)
text (x2(2)+0.3,y2(2)+0.6,'5','color','r','fontsize', 18)
text (x2(3)-0.6,y2(3)-0.3,'6','color','r','fontsize', 18)
line (x2,y2,'color','r','linewidth',3)
line ([x2(1) x2(3)], [y2(1) y2(3)],'color','r','linewidth',3)
% location of the unknown triangle's node
xu= 0;yu= 3;
% the following are the S matrix elements for the known triangle.
S(1, 1) = (y(2) -y(3))^2 + (x(2) -x(3))^2;
S(1, 2) = (y(2) -y(3))*(y(3) -y(1)) + (x(2) -x(3))*(x(3) -x(1));
S(2, 1) = S(1, 2);
S(1, 3) = (y(3) -y(2))*(y(2) -y(1)) + (x(3) -x(2))*(x(2) -x(1));
S(3, 1) = S(1, 3);
S(2, 2) = (y(3) -y(1))^2 + (x(3) -x(1))^2;
S(2, 3) = (y(3) -y(1))*(y(1) -y(2)) + (x(3) -x(1))*(x(1) -x(2));
S(3, 2) = S(2, 3);
S(3, 3) = (y(1) -y(2))^2 + (x(1) -x(2))^2;
% this is the second triangle
S(4, 4) = (yy(2) -yy(3))^2 + (xx(2) -xx(3))^2;
S(4, 5) = (yy(2) -yy(3))*(yy(3) -yy(1)) + (xx(2) -xx(3))*(xx(3) -xx(1));
S(5, 4) = S(4, 5);
S(4, 6) = (yy(3) -yy(2))*(yy(2) -yy(1)) + (xx(3) -xx(2))*(xx(2) -xx(1));
S(6, 4) = S(4, 6);
S(5, 5) = (yy(3) -yy(1))^2 + (xx(3) -xx(1))^2;
S(5, 6) = (yy(3) -yy(1))*(yy(1) -yy(2)) + (xx(3) -xx(1))*(xx(1) -xx(2));
S(6, 5) = S(5, 6);
S(6, 6) = (yy(1) -yy(2))^2 + (xx(1) -xx(2))^2;
% display of the uncoupled matrix
Suncoupled_matrix_times_24 = S
% display of the coupling matrix
coupling_matrix = [1 0 0 0,
                   0 1 0 0,
                   0 0 1 0,
                   0 0 0 1,
                   0 1 0 0,
                   0 0 1 0]
% calculation of the global matrix              
Sglobal_times_24= coupling_matrix'* Suncoupled_matrix_times_24*coupling_matrix
Skk = [Sglobal_times_24(1, 1) Sglobal_times_24(1, 2) Sglobal_times_24(1, 3)
    Sglobal_times_24(2, 1) Sglobal_times_24(2, 2) Sglobal_times_24(2, 3)
    Sglobal_times_24(3, 1) Sglobal_times_24(3, 2) Sglobal_times_24(3, 3)];
Suk = [0 Sglobal_times_24(2, 4) Sglobal_times_24(3, 4)];
Sku = [0 Sglobal_times_24(4, 2) Sglobal_times_24(4, 3)];
Suu = Sglobal_times_24(4, 4);
% calculation of the unknown voltage
unknown_voltage = - (1/24)*(1/24)*[Suu]'*[Suk]*known_voltages_transpose'








