% example_115
% This illustrates the divergence operator and the quiver 
% and the contour commands.
clear, clf;
alpha=3;
[x,y] =meshgrid( -2 : .5 : 2, -2 : .5 : 2 );% 0.2 -- > 0.5
M=length(x); N=length(y);
r2=x.^2+y.^2;
subplot(2,1,1)
    for k=1:M
      for l=1:N
        Ax(k,l)=exp(-r2(k,l)/alpha.^2)*x(k,l);
        Ay(k,l)=exp(-r2(k,l)/alpha.^2)*y(k,l);
      end
    end
    quiver(x,y,Ax,Ay)
    axis equal
    axis off
    text(-4, 0, '(a)','fontsize', 18)
subplot(2,1,2)
    hold on
    axis square
    D=divergence(x,y,Ax,Ay);
    contour(x,y,D,5)% 10 -- > 5
    axis equal
    hold off
    text(-4, 0, '(b)','fontsize', 18)
    set(gca,'fontsize', 18)