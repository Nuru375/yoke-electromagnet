% example_702
% diffusion in RC-transmission line
clear;clf
%D=1;    % diffusion coefficient
D=1/(4*pi);
C=1/(2*sqrt(D*pi));
zmin=-4;
zmax=4;
dz=.05;
z=zmin:dz:zmax;
for t=1:4,
    V(t,:)=C*(t.^(-1/2)).*exp((-z.^2)./(4*D*t));
end
plot (z,V(1,:),'-',z,V(2,:),'-.',z,V(3,:),'--',z,V(4,:),'.','linewidth', 2)
xlabel('z','fontsize', 18)
ylabel('V','fontsize', 18)
set(gca,'fontsize', 18)
legend ('t = 1','t = 2','t = 3','t = 4', 1)
% a check of the normalization
for t=1:4,
integral=dz*trapz(V(t,:))
end
