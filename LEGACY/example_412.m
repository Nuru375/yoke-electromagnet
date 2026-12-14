% example 4-12
% voltage and electric field distribution using the gradient operation
% finite difference 
    clear; clf;
	x=-3:.1:3;
 	V=exp(-x.^2);
	plot(x,V)
    hold on
	Ex=-diff(V)./diff(x);
	xx=-2.95:.1:2.95;
	plot(xx,Ex,'m-.')
	grid
    xlabel('x','fontsize', 18)
    ylabel('V, E_x','fontsize', 18)
    set(gca,'fontsize', 18)
    legend('V','E_x',4)
    