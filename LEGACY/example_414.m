% example 4-14
% separation of the variables method -- constant voltage on one surface
% bounded region
clear;clf
[x,y]=meshgrid(0:.02:1,0:.02:1.5);
        z=exp(-pi*y).*sin(pi*x)+(1/3)*exp(-3*pi*y).*sin(3*pi*x)+(1/5)*exp(-5*pi*y).*sin(5*pi*x)+(1/7)*exp(-7*pi*y).*sin(7*pi*x)+(1/9)*exp(-9*pi*y).*sin(9*pi*x);
        mesh(x,y,z)
        %shading interp
        %colormap(jet)
        view(-37.5-170,30)
        xlabel('x','fontsize',18);
        ylabel('y','fontsize',18);
        zlabel('V','fontsize',18);
        set(gca,'XTick',[])
        %set(gca,'XTickLabel',[])
        set(gca,'YTick',[])
        %set(gca,'YTickLabel',[])
        set(gca,'ZTick',[])
        %set(gca,'ZTickLabel',[])
        text(0,1.6,0,'a','fontsize',18)
        text(1.1,0,0,'0','fontsize',18)
        text(1.1,1.5,0,'b','fontsize',18)