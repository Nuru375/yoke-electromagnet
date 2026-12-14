function y=yoke_B(N,I,Ag,Ai,li,lg,ur)

u0=4*pi*1e-7; %H/m
%ur: relative magnetic permeability: ui/u0
%N: n° de vueltas
%I: Dc current [A]
%Ag: transversal area of the gap [same units as Ai]
%Ai: transversal area of the yoke [same units as Ag]
%li: linear dimension of the yoke [m]
%lg: linear dimension of the gap [m]
%ur=1:1:100;
cnt=0;
for i=ur
    cnt=cnt+1;
    B(cnt)=u0*N*I/((Ag/Ai)*li/i+lg)*1000;
end
y.ur=ur;
y.B=B;
%figure;
%plot(ur,B);xlabel('relative magnetic permeability of metals');
%ylabel('B [mT]');
%title('YOKE');