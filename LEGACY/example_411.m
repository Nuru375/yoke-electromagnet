% example 4-11
% voltage distribution between two parallel planes with an internal charge
% distribution -- iterative numerical calculation
clear; clf
lb=0;rb=3;km=6;nx=4;
% specify boundary conditions
v(1)=lb; v(nx+1)=rb;
% set all internal cells to zero
zeros(size(2:nx));
s='k=k';
for k=1:km
    subplot(2,3,k) 
    for i=2:nx
        v(i)=(v(i+1)+v(i-1))/2;
    end
    for i=1:nx+1
        hold on
        plot(i,v(i),'o')
    end
%label graphs
    s(3)=num2str(k);
    text(.5,2.5,s,'fontsize', 18)
    xlabel('x','fontsize', 18) 
    ylabel('V','fontsize', 18)
    set(gca,'fontsize', 18)
    axis ([0 5 0 3])
%draw analytical solution
    a=[1 1+nx]; b=[0 3];
    plot(a,b,'linestyle','--')
    hold off
end 