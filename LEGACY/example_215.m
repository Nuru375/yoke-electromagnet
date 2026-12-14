% example_215
% electric field at different distances from a finite plate
clear;clf
for z= 1: 100
    f=inline(' 10*z./(sqrt(x.^2+y.^2+(z/10).^2).^3)');
    coefficient(z) =dblquad(f, -.5, .5, -.5, .5, [],'',z);
end
loglog(1: 100, coefficient)
hold on
plot([10/(10^(1/2)) 100], [1000 1],'--')
xlabel ('z/a','fontsize', 18)
ylabel ('coefficient','fontsize', 18)
set(gca,'fontsize', 18)
grid on
legend ('numerical integration','slope = -2', 3)
    