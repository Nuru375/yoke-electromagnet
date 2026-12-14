% example_304
% electric potential distribution between two concentric cylinders
clear;clf
a= 1;b= 4;
radius =a: .01:b;
voltage = [log(radius/b)]/[log(a/b)];
plot (radius, voltage)
axis ([0 4 0 1])
xlabel ('\rho/a', 'fontsize', 18)
ylabel ('V/V_o', 'fontsize', 18)
set (gca, 'fontsize', 18)