% example 4-8
% Debye sheath calculation
clear; clf;
lambda=1; dr=0.05;
r=[dr:dr:2*lambda];
V=1./r.*exp(-r./lambda);
plot(r,V); grid;
xlabel('r/\lambda_D','fontsize', 18);
ylabel('V','fontsize', 18);
set (gca,'fontsize', 18)
