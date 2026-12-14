% example 619
% reflection & transmission coefficients 
% for a homogeneous dielectric layer
clear; clf;
d=0.1;
epsr=4;
sqe=sqrt(epsr);
R1=(1-sqe)/(1+sqe);
R12=R1^2;
c=3e8;
fg=1:0.05:5;
f=fg.*1e9;
phi=2*pi*sqe*d/c.*f;
ex1=exp(j.*phi);
ex2=exp(j*2.*phi);
den=1-R12.*ex2;
R=R1.*(1-ex2)./den;
Ra=abs(R);
T=(1-R12).*ex1./den;
Ta=abs(T);
plot(fg,Ra,'-',fg,Ta,'--');
grid;
xlabel('f(GHz)','fontsize', 18)
ylabel('coefficients','fontsize', 18)
set (gca,'fontsize', 18)
legend ('|R|','|T|',4)