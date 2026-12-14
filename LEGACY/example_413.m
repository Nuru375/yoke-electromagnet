% example_310
% numerical solution of a one-dimensional equation -- comparison with the
% analytical solution in example_305
clear;clf
C=0.01; D=100;
lambD=1/sqrt(C*D);
% initial values
% V=W/r, W-auxiliary variable
U0=-1; W0=1;
Y0=[W0 U0]';
rspan=[0.01 1];
% call the procedure ode45
[r Y]=ode45(@funct309,rspan,Y0);
V=Y(:,1)./r;
Vnorm=V(1); 
V=V./Vnorm;
%Va=20.*log10(abs(V));
V1=exp(-r./lambD)./r;
V1norm=V1(1); 
V1=V1./V1norm;
%Vb=20.*log10(abs(Vl));
% plot
%plot(r,Va,'b-',r,Vb,'rx')
plot (r,V,'b-',r,V1,'rx')
grid
xlabel('\rho/\lambda_D','fontsize', 18)
ylabel('V','fontsize', 18)
set (gca,'fontsize', 18)
legend (' numerical',' analytical', 0)