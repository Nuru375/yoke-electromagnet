% example_120
% illustration of a time harmonic voltage signal
clear; clf;
cst=pi/180;
f=60
omega=2*pi*f;
T=1/f;
dt=T/100;
t=[0:dt:T];
% phasor
V=3+j*4
A=abs(V);
phi=angle(V);
% time-harmonic function
x=omega.*t;
v=A*cos(x+phi);
plot(x,v);
grid;
xlabel('\omegat (rad)','fontsize',18);
ylabel('v (V)','fontsize',18);
set(gca,'fontsize',18);