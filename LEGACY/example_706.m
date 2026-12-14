% example 706
% standing current wave -- short-circuit & open circuit
clear; clf
for k= 1: 5
    for x= 1: 201;
        y(k,x) = 2*cos((k- 1)*pi/4)*abs(sin((4*pi/200)*(x- 1)));
        z(k,x) = 2*cos((k- 1)*pi/4)*abs(cos((4*pi/200)*(x- 1)));
    end
end
subplot (2, 1, 2)
    plot (1: 201,y)
    set (gca,'xtick',[0 50 100 150 200])
    set (gca,'xticklabel', [])  
    set(gca,'fontsize', 18)
    xlabel ('z/\lambda','fontsize', 18)
    ylabel ('I/I_o','fontsize', 18)
    text(- 30, 2,'(b)','fontsize', 18)
    text(- 3,- 2.3,'-2','fontsize', 18)
    text(97, -2.3,'-1','fontsize', 18)
    text(197, -2.3,'0','fontsize', 18)    
subplot (2, 1, 1)
    plot (1:201,z)
    set (gca,'xtick',[0 50 100 150 200])
    set (gca,'xticklabel',[])
    set(gca,'fontsize', 18)
    xlabel ('z/\lambda','fontsize', 18)    
    ylabel ('I/I_o','fontsize', 18)
    text(- 30, 2,'(a)','fontsize', 18)
    text(- 3,- 2.3,'-2','fontsize', 18)
    text(97, -2.3,'-1','fontsize', 18)
    text(197, -2.3,'0','fontsize', 18)
