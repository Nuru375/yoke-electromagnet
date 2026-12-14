% example 807
% radiation resistance of a short Hertzian dipole
clear; clf;
Lol=0:0.01:0.15;
x=2*pi*Lol;
Rr=20*pi^2*Lol.^2;
plot(Lol,Rr);grid;
xlabel('L/\lambda', 'fontsize',18) 
ylabel('R_r_a_d (\Omega)', 'fontsize',18)
set (gca, 'fontsize',18)