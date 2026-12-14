clear all
u0=4*pi*1e-7; %H/m
ur=30; %relative magnetic permeability: ui/u0
N=794; %n° de vueltas
I=2; %Dc current [A]
L=0.089;% largo de la bobina [m]
r=0.008;% radio de la bobina
%a1=0:.1:1;%0 distancia desde el borde de la bobina

%ur=1:1:100;
val=0:0.01:.1;
cnt=0;
for a1=val
    cnt=cnt+1
    B(cnt)=u0*ur*N*I*((a1+L)/sqrt(r^2+(a1+L)^2)-a1/sqrt(a1^2+r^2))/(2*L)*1000
end
figure;
plot(val,B);xlabel('distancia al borde del coil');
ylabel('B [mT]');
title('COIL')