% example_104
% this program illustrates the creation of 4 subplots on one graph.
clear;clf
cla
w= 18;
daspect([1 1 1])
hold on
% plot of five numbers - bar graph
subplot(2, 2, 1);
    y= [2 4 6 8 10];
    bar(y)
    xlabel('#','fontsize', w)
    ylabel('y','fontsize', w)
    set(gca,'fontsize', w)
    text( 0.5, 9, '(a)','fontsize', w)
subplot (2, 2, 2)
    x= [2 4 6 8 10];
    y= [5 4 3 2 1];
    plot(x,y,'*')
    xlabel('x','fontsize', w)
    ylabel('y','fontsize', w)
    set(gca,'fontsize', w)
    text(0.5, 4.5, '(b)','fontsize', w)
subplot (2, 2, 3)
    fplot('sin',[0 4*pi],  2)
    xlabel('\theta','fontsize',w)
    ylabel('sin \theta','fontsize', w)
    set(gca,'fontsize',w)
    axis([0 4*pi -1.5 1.5])
    text(1,  1.25, '(c)','fontsize', w)
subplot (2, 2, 4)
    x= 0:1/100:3;
    y=exp(x);
    plot (x,y,'linewidth',2)
    xlabel('x','fontsize',w)
    ylabel('e^x','fontsize', w)
    set(gca,'fontsize', w)
    text(0.2, 27, '(d)','fontsize', w)

    