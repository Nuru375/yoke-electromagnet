% example 4-3
% this program illustrates the potential profile caused 
% image charges to a grounded corner
clear;clf
[x,y] =meshgrid(.1: .1: 1, 0: .1: 1);
[xx,yy] =meshgrid(.1: .1: 1, 0: .1: 1);
z1 =sqrt((x- .45).^2+ (y- .45).^2);
z2 =sqrt((x- .45).^2+ (y+ .45).^2);
z3 =sqrt((x+ .45).^2+ (y- .45).^2);
z4 =sqrt((x+ .45).^2+ (y+ .45).^2);
V= (1./z1)- (1./z2) - (1./z3) + (1./z4);
    contour(x,y,V, 10)
    hold on
    axis square 
    [u,v] = gradient (V, .2);
    quiver(xx,yy,-u,-v)
    line ([0 1], [0 0])
    line ([0 0], [0 1])
    line ([0 .47], [.45 .45],'linestyle','--') 
    line ([.45 .45], [.47 0],'linestyle','--')
    axis equal
    axis off
    hold off
    text(-.07, .9, 'y','fontsize', 18)
    text(.85, -.05, 'x','fontsize', 18)
    text(-.07, .45, 'a','fontsize', 18)
    text(.42, -.05, 'a','fontsize', 18)
