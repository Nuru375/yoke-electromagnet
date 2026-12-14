% example 713
% transients in TL
% at the mid-point
clear; clf;
Vb=12; 
Zb=25;
Zc=50;
L=6;
v=2;
Zl=25;
z=L/2;
t1=z/v;
tau=2*t1;
N=8;
t=[0:t1:(N-1)*t1];
ts=t+t1/2;
Rb=(Zb-Zc)/(Zb+Zc);
Rl=(Zl-Zc)/(Zl+Zc);
V1=Vb*Zc/(Zb+Zc);
R=1;
V=zeros(1,N);
for n=1:N-1,
    if n>1
        z=mod(n,2);
        if z==1
            if n>2
                nn=(n-1)/2;
                y=mod(nn,2);
                if y==1
                    R=Rl;
                else
                    R=Rb;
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
stairs(t,V)
grid;
axis([0 10 0 10])
xlabel('t(\mus)','fontsize',18);
ylabel('V(V)','fontsize',18);
set(gca,'fontsize',18);