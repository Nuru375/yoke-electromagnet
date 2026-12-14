% example 714
% transients in TL
% at the load
clear; clf;
Vb=100; 
Zb=150;
Zc=50;
L=300;
v=3e8;
Zl=33.3;
z=L;
t1=z/v;
tau=2*t1;
N=8;
t=[0:t1:(N-1)*t1];
ts=t+t1/2;
Rb=(Zb-Zc)/(Zb+Zc);
Rl=(Zl-Zc)/(Zl+Zc);
V1=Vb*Zc/(Zb+Zc);
R=Rl;
V=zeros(1,N);
V(1)=V1;
for n=1:N-1,
    if n>1
        z=mod(n,2);
        if z==1
            if n>2
                nn=(n-1)/2;
                y=mod(nn,2);
                if y==1
                    R=Rb;
                else
                    R=Rl;
                end;
                V2=V1*R;
                V(n+1)=V(n)+V2;
                V1=V2;
            end;
        else
            V(n+1)=V(n);
        end;
    else
        V2=V1*R;
        V(n+1)=V(n)+V2;
        V1=V2;
    end;
    %pause 
end;
V(1)=0;
stairs(t,V); 
grid;
xlabel('t(s)','fontsize',18);
ylabel('V(V)','fontsize',18);
set(gca,'fontsize',18);