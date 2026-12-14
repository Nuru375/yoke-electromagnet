% example 616
% dispersion of the phase and group velocities
clear; clf;
mu0=4*pi*1e-7; 
mur=1
mu=mu0*mur;
eps0=1e-9/(36*pi);
c= 3*10^8;
epsr=9 
eps=eps0*epsr;
sigma=10  
sq2=sqrt(2);
f=(30:30:3000)*1e6;
omega=2.*pi.*f;
v0=sqrt(1/(mu*eps))
soe=(sigma./omega./eps).^2;
gct=sqrt(1+soe);
fct=sqrt(1+gct);
vp=v0.*sq2./fct;
vg=v0.*sq2.*fct.*gct./(fct.*fct.*gct-0.5.*soe);
plot(f/10^9,vp/c,'-',f/10^9,vg/c,'--'); grid;
xlabel('f(GHz)','fontsize', 18);
ylabel('v/c','fontsize', 18);
set (gca,'fontsize', 18);
legend ('phase velocity','group velocity', 2)