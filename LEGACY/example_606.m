% example 6.6
% Propagation of a simple rectangular pulse
% numerical solution by FD TD method
clear;	clf;
%initial numerical values
tau=.25;                        	%size of time step
N=4;                           	    %number of grid points
L=1.;                               %size of system
h=L/N;                          	%spacing of grids = .25
c=1;                            	%wave speed (normalized)
% coefficients required for the FD TD method. 
% The time tau equals the time that it takes 
% the wave to travel across the grid dimension h = c*tau.
hct=h/(c*tau)                       %h/(c*tau)=1 (here)
coef=1/(2*hct);            		    %coef=1/2
%initial pulse shape
sig=1;                        	    %width of pulse
z=[-L/2+h/2:h:L/2-h/2];            	%value of z @ t = 0
% initial wave shape
phi=[0 1 1 0];
%ist=0
phi
%pause;
%nstep=floor(L/(c*tau))+1;         	%number of steps
nstep=5;
for ist=1:nstep
%FD TD scheme
    for k=1:N
        if (k~=1) & (k~=N)
            phinew(k)=phi(k)-coef*(phi(k+1)-phi(k-1));
        else
            phinew(1)=phi(1)-coef*(phi(2)-phi(N));
            phinew(N)=phi(N)-coef*(phi(1)-phi(N-1));
        end
    end
    phi=phinew;
   % ist
    phi
    %pause;
end