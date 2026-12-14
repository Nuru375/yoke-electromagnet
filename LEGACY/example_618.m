% example 618
% attenuation of a plane wave in a lossy medium
clear; clf;
mu0=4*pi*1e-7;
Ey0=10;
f=3e9
sigma=5.8e7   % Cu
delta=1/sqrt(pi*f*mu0*sigma)
alpha=1/delta;
beta=alpha;
lambda=2*pi/beta
z=0:0.2e-6:12e-6;
Ey=Ey0.*exp(-alpha.*z).*cos(beta.*z);
plot(10^5*z,Ey); grid;
xlabel('z (\mum)','fontsize', 18); 
ylabel('E_y(z) (V/m)','fontsize', 18);
set (gca,'fontsize', 18);
axis ([0 1 -2 10])