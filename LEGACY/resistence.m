function R=resistence(elem,D,L,T,T0)

switch elem
    case{'Cu'}
        rho0=1.68e-8;
        alpha=0.0068;%0.004
    otherwise
        disp('Sorry. Only Cu element is accepted now!')
        return
end
rho=rho0*(1+alpha*(T-T0));
R= 4*rho*L/(pi*D^2);