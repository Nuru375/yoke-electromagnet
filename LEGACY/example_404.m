% example 4-4
% charge and electric potential distribution
clear;clf
[x,y] =meshgrid(- 5: 0.2: 5, - 5: 0.2: 5);
voltage =(x.^2+y.^2)/4;
surf(x,y,voltage+ 5)
%mesh(x,y,V+10)
hold on
charge=del2(voltage);
mesh(x,y,charge)
view(-37.5,20)
xlabel('x','fontsize',18)
ylabel('y','fontsize',18)
zlabel('\rho_v  &  V(x, y)','fontsize',18)
axis ([-5 5 -5 5 0 20]) 
set (gca,'fontsize', 18)
set (gca,'zticklabel', [])