% example 608
% This program illustrates the propagation of a pulse.
% -- periodic boundary conditions
clear;	clf;
%initial numerical values
tau=.02;                        	%size of time step
N=50;                           	%number of grid points
L=1.;                           	%size of system
h=L/N;                          	%spacing of grids = .02
c=1;                            	%wave speed (normalized)
% coefficients required for the Lax method. 
% The time tau equals the time that it takes 
% the wave to travel across the grid dimension h = c*tau.
coef=-c*tau/(2*h);            		%coef=-1/2
%initial pulse shape
sig=0.1;                        	%width of pulse
z=((1:N)-1/2)*h-L/2;            	%value of z @ t = 0
phi=(sech(z/(2*sig^2))).^2;       	%wave shape
%plot variables
ip=1;                          	 	%plot counter
phipl(:,1)=phi(:);                  %initial state
tpl(1)=0;                       	%initial time
%main loop
nstep=floor(L/(c*tau));         	%number of steps
plotstep=ceil(nstep/50);       	    %number of steps between plots
for ist=1:nstep
%Lax scheme
  phinew(2:(N-1))=phi(2:(N-1))+coef*(phi(3:N)-phi(1:(N-2)))-...
                  coef*(phi(3:N)+phi(1:(N-2))-2*phi(2:(N-1)));
  phinew(1)=phi(1)+coef*(phi(2)-phi(N))-coef*(phi(2)+phi(N)-2*phi(1));
  phinew(N)=phi(N)+coef*(phi(1)-phi(N-1))-coef*(phi(1)+phi(N-1)-2*phi(N));
  phi=phinew;
  if(rem(ist,plotstep))<1
	  ip=ip+1;
	  phipl(:,ip)=phi(:);	        %record for plotting	
      tpl(ip)=tau*ist;
      fprintf('%g out of %g steps completed\n',ist,nstep);
  end
end
%show first and last calculated value for comparison
subplot (1, 2, 1)
plot(z,phipl(:,1),'-',z,phi,'--');
xlabel('z','fontsize', 18);
ylabel('amplitude','fontsize', 18);
set (gca,'fontsize', 18)
text(-.5, .75,'(a)','fontsize', 18)
%3-d plot of wave
subplot (1, 2, 2)
mesh(phipl,[-100 60]);
xlabel('t','fontsize', 18);
ylabel('z','fontsize', 18);
zlabel('amplitude','fontsize', 18)
set(gca,'fontsize', 18)
text(60, 48, .95,'(b)','fontsize', 18)