function t=temp_sol(elem,D,L,T0,II,A,emisividad,hconv)

switch elem
    case{'Cu'}
        rho0=1.68e-8;
        alpha=0.004;
    otherwise
        disp('Sorry. Only Cu element is accepted now!')
        return
end

sigma=5.7e-8;
p=[emisividad*sigma 0 0 hconv-4*II^2*rho0*alpha*L/(A*pi*D^2) -hconv*T0+4*II^2*rho0*L/(A*pi*D^2)*(-1+alpha*T0)];
Taux=roots(p);
Taux2=Taux(Taux == real(Taux));
Taux3= find(Taux2 > 0);
T=Taux2(Taux3);

disp(['Temperature: ' num2str(T) ' °C']);
R=resistence(elem,D,L,T,T0);
disp(['Resistence: ' num2str(R) ' \Omega']);
Pot_elec=II^2*R;
disp(['Potencia electrica: ' num2str(Pot_elec) ' Watts']);
%temperature(Pot,A,emisividad,hconv,T0);