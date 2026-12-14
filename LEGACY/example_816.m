% example 816
% multiplication of patterns
clear; clf;
theta=0:0.02:2*pi;
% a half-wavelength dipole
ksi2=pi/2;
F1=abs(cos(ksi2.*cos(theta)));
% array of 4 dipoles (1:3:3:1)
Fa=F1.*F1;
F=F1.*Fa;
subplot(1,3,1); polar(theta,F1);
title('(a)');
%pause; 
hold on
subplot(1,3,2); polar(theta,Fa);
title('(b)');
%pause; 
hold on
subplot(1,3,3); polar(theta,F);
title('(c)');
hold on
set(gca,'fontsize',18);
