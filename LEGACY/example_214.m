% example_214
% 2-D numerical integration comparing it with the quadrature command
clear;clf
Max=10; a= 1; dz=1;  
for n = 1: Max
    V(n) = 0;
    size(n) = a/(2^(n-1));
    for j=1: 2^(n-1)
        for k=1: 2^(n-1)
            A=[dz (-a/2)+j*size(n)/2 (-a/2)+j*size(n)/2];
            R=norm(A);
            V(n)=V(n)+(size(n))^2/R;
        end
    end 
end
% use the quadrature integration
f=inline('1./sqrt(x.^2+y.^2+1)');
voltage = dblquad(f, -.5, .5, -.5, .5);
plot (1:Max,V,'^')
grid on
hold on
plot (1: Max, voltage,'o')
xlabel ('n','fontsize', 18)
ylabel ('coefficient','fontsize', 18)
set(gca,'fontsize', 18)
axis([0 10 0.9 1])
legend ('subarea method','quadrature command') 
    
    
