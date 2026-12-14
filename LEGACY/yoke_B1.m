clear all
u0=4*pi*1e-7; %H/m
%ur=30; %relative magnetic permeability: ui/u0
N=794; %n° de vueltas
I=2; %Dc current [A]
Ag=1; % transversal area of the gap [same units as Ai]
Ai=1; % transversal area of the yoke [same units as Ag]
li=8.9e-2; % linear dimension of the yoke [m]
lg=2.23e-2; %linear dimension of the gap [m]
ur=1:1:100;
cnt=0;
for i=ur
    cnt=cnt+1;
B(cnt)=u0*N*I/((Ag/Ai)*li/i+lg)*1000;
end
figure;
plot(ur,B);xlabel('relative magnetic permeability of metals');
ylabel('B [mT]');
title('YOKE');