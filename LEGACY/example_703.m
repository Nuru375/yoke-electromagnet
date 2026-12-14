% example_703
% propagation of a time harmonic voltage wave
clear;clf
k= 0:pi/25: 6*pi;
for j= 1: 5
    v(j,:)= 1*j+cos(k-(j- 1)*pi/4);
    z(j)=(j-1)*pi/4;
    w(j) =j;
end
subplot (1, 2, 1)
    plot(k,v(1,:),'-',k,v(2,:),'--',k,v(3,:),'.-',k,v(4,:),'.',k,v(5,:),'o')
    set(gca,'xtick',[pi, 2*pi, 3*pi, 4*pi, 5*pi, 6*pi])
    set(gca,'ytick',[])
    set(gca,'XTickLabel',[1, 2, 3, 4, 5, 6],'fontsize', 18)
    xlabel ('time','fontsize', 18)
    ylabel ('V','fontsize', 18)
    legend ('z=1','z=2','z=3','z=4','z=5', 1)
    text(- 2.5, 6,'(a)','fontsize', 18)
subplot (1, 2, 2)
    plot (z,w,'^')
    set(gca,'xtick',[pi/4, 2*pi/4, 3*pi/4,pi])
    set(gca,'xticklabel',[.25, .50, .75, 1],'fontsize', 18)
    xlabel ('time','fontsize', 18)
    ylabel ('z','fontsize', 18)
    line ([0 pi], [1 5])
    text(-1.0, 5,'(b)','fontsize', 18)



