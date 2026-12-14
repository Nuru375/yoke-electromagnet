% example_213
% numerical integration using trapezoid
clear;clf
a= 0;b=4;
x= a: .001:b;
y=x.^2;
ztrapezoidal= trapz(x,y)
f= inline('x.^2')
zquadrature = quad(f, 0, 4)