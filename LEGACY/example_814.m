% example 814
% array factor for three antennas consisting of two elements
clear; clf;
lambda=0.2;
theta=0:0.02:2*pi;
ctt=cos(theta);
d=0.05;
ksi=pi.*d./lambda;
Fa=cos(ksi.*ctt);
subplot(1,3,1); 
polar(theta,Fa);
title (' (a)')
hold on
d=0.1;
ksi=pi.*d./lambda;
Fa=cos(ksi.*ctt);
subplot(1,3,2); 
polar(theta,Fa);
title (' (b)')
hold on
d=0.2;
ksi=pi.*d./lambda;
Fa=cos(ksi.*ctt);
subplot(1,3,3); 
polar(theta,Fa);
title (' (c)')
hold on
set(gca,'fontsize',18);