function large=long_sol2(N,l,D,phi)
%N: numero de espiras
%l: largo del arrollamiento [m]
%D: diametro de la seccion transversal del nucleo [m]
%phi: diametro transversal del alambre [m]
nespirasenl=floor(l/phi); % numero de espiras que caben en el largo l.
L=0;%largo total del alambre
cnt=1;
espac=0;
for i=1:N
    if mod(cnt,2)==1%capas impares
        if mod(i-espac,nespirasenl)==0% para que cuente desde 1 hasta nespirasenl
            L=L+2*pi*(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);%*espira;
            position(i,1)=(i-espac-1)*phi+phi/2;
            radio(i,1)=(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
            espac=espac+nespirasenl;
            cnt=cnt+1;
        else
            L=L+2*pi*(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
            position(i,1)=(i-espac-1)*phi+phi/2;
            radio(i,1)=(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
        end
        
    else %capas pares
        if mod(i-espac,nespirasenl-1)==0
            L=L+2*pi*(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);%*espira;
            position(i,1)=(i-espac-1)*phi+phi;
            radio(i,1)=(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
            espac=espac+nespirasenl-1;
            cnt=cnt+1;
        else
            L=L+2*pi*(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
            position(i,1)=(i-espac-1)*phi+phi;
            radio(i,1)=(D/2+phi/2+(cnt-1)*phi*sqrt(3)/2);
        end
    end
end
if N-espac==0
    cnt=cnt-1;
end
large.L=L;
large.numberoflayer=cnt;
large.numberofturnsperl=nespirasenl;
large.numberofturnslastlayer=N-espac;
large.solenoideradius=D/2+phi+(cnt-1)*phi*sqrt(3)/2;%D/2+phi/2+(cnt-1)*phi
large.positionofturns(:,1)=position(:,1);
large.radiusofturns(:,1)=radio(:,1);