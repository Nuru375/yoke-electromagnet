% example_113
% This illustrates the gradient and contour commands in MATLAB.
clear;clf
[x,y] =meshgrid(-2: .2: 2, -2: .2: 2);
[xx,yy] =meshgrid(-2: .4: 2, -2: .4: 2);
z=exp(-x.^2-y.^2);
zz=exp(-xx.^2-yy.^2);
whitebg('white')
subplot (2, 1, 1)
    surf(x,y,z)
    axis equal
    axis off
    view(- 30,20)
    text(-4.5, -2, 3,'(a)','fontsize', 18)
subplot (2, 1, 2)
    contour(x,y,z, 5)
    hold on
    axis square 
    [u,v] = gradient (zz, .2);
    quiver(xx,yy,u,v)
    axis equal
    axis off
    hold off
    text(-4, 0, '(b)','fontsize', 18)
    
