% example 4-16
% calculation and plot of a two-dimensional charge distribution caused by a
% nonuniform voltage distribution using a MATLAB command
    clear; clf;
	[x,y]=meshgrid(-2:.2:2,-2:.2:2);
	z=exp(-x.^2-y.^2);
	ro= - del2(z);
	mesh(x,y,10*ro)
	hold on
	surf(x,y,z+1)
	view(-45,10)
	xlabel('x','fontsize', 18)
	ylabel('y','fontsize', 18)
    zlabel('\rho_v              V','fontsize', 18)
    set(gca,'zticklabel',  [])
    set(gca,'fontsize', 18)
