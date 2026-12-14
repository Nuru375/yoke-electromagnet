% example 607
%This program illustrates the propagation of a simple rectangular pulse.
clear;	clf;
%initial numerical values
tau=.25;                        	%size of time step
%tau=.25*2;
%tau=.25*2/3;
N=4;                           	    %number of grid points
L=1.;                               %size of system
h=L/N;                          	%spacing of grids = .25
c=1;                            	%wave speed (normalized)
% coefficients required for the Lax method
% The time tau equals the time that it takes 
% the wave to travel across the grid dimension h = c*tau.
coef=c*tau/(2*h);            		%coef=1/2
%initial pulse shape
sig=1;                        	    %width of pulse
z=[-L/2+h/2:h:L/2-h/2];            	%value of z @ t = 0
% initial wave shape
phi=[0 1 1 0];
%ist=0
phi
%pause;
nstep=floor(L/(c*tau))+1;         	%number of steps
for ist=1:nstep
%FD TD scheme
    for k=1:N
        if (k~=1) & (k~=N)
            phinew(k)=(0.5-coef)*phi(k+1)+(0.5+coef)*phi(k-1);
        else
            phinew(1)=(0.5-coef)*phi(2)+(0.5+coef)*phi(N);
            phinew(N)=(0.5-coef)*phi(1)+(0.5+coef)*phi(N-1);
        end
    end
    phi=phinew;
  %  ist
    phi
  %  pause;
end