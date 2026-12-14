function T=temperature(Pot,A,emisividad,hconv,T0)

sigma=5.7e-8;
p=[emisividad*sigma 0 0 hconv -hconv*T0-Pot/A];
Taux=roots(p);
Taux2=Taux(Taux == real(Taux));
Taux3= find(Taux2 > 0);
T=Taux2(Taux3);