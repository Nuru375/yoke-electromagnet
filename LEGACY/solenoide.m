function sole=solenoide(elem,D,N,T0,I,l,d_nuc,emisividad,hconv,porAg,ur)
%##########################################################################
%---Calcula campo magnético de un solenoide con núcleo de permeabilidad relativa ur.
%
%function sole=solenoide(elem,D,N,T0,I,l,d_nuc,emisividad,hconv,porAg,li,lg,ur,phi)
%
%elem: elemento quimico del alambre del bobinado. Ej: 'Cu' (¡solo este elemento!).
%D: diametro alambre.
%N: numero de vueltas del solenoide.
%T0: temperatura ambiente [°C]
%I: corriente suministrada por la fuente al bobinado.
%l: largo del bobinado.
%d_nuc: diametro del nucleo (sección cilíndrica).
%emisividad: 0<emisividad<1; para cuerpo negro = 1
%hconv: factor de conveccion del bobinado en aire ~10-100 es lo normal.
%porAg: area tranvsversal del flujo en el gap (entrehierro). 
%Si porAg=''--->%tiene en cuenta el angulo de incidencia del laser, 
%               el cual reduce la sección transversal del núcleo.
%               Considera que todas las líneas de B atraviesan esta región.
%        ='corrlgphi'----> %tiene en cuenta el angulo de incidencia del laser, 
%                      el cual reduce la sección transversal del núcleo.
%                      Además corrige por largo de gap no despreciable.
%                      M. A. Plonus, Electromagnetismo aplicado.
%        ='corrlg'---->corrige por largo de gap no despreciable.
%                      M. A. Plonus, Electromagnetismo aplicado.
%        =algun valor. No corta por incidencia del laser ni corrige por
%        largo del gap.
%ur: permeabilidad magnetica del yoke.
%
% Ejemplo de uso:
%yoke=electroiman('Cu',1.2e-3,1000,25,10,2*8e-2,2e-2,0.5,500,'corr','',
%                                              1e-2,[3 10 100 500 1000],40)
%
%funciones que usa: yoke_B.m, long_sol.m, resistence.m y
%electroiman_geometry.m
%
%autores: Dr. Claudio J Bonin y Dr. Fernando Bonetto
%#########################################################################
%#### Caracteristicas fisicas del alambre ########
switch elem
    case{'Cu'}
        rho0=1.7e-8;%1.68 @ 20°C
        ele.inputs.bobinado.resistividada20C_Ohmxm=rho0;
        alpha=0.004;% coeficiente térmico del Cu.
        ele.inputs.bobinado.coeficientetermico=alpha;
        ele.inputs.bobinado.elemento='Cu';
        ele.inputs.bobinado.densidad_kgxm3=8.96e3;
    otherwise
        disp('Sorry. Only Cu element is accepted now!');return
end
ele.inputs.Tambiente_C=T0;
ele.inputs.bobinado.diametrosecciondelalambre_m=D;
ele.inputs.bobinado.numerodevueltas=N;
ele.inputs.bobinado.corriente_A=I;
ele.inputs.bobinado.largodelbobinado_m=l;
ele.inputs.nucleo.diametroseccioncilindrica_m=d_nuc;
%ele.inputs.nucleo.largototal_m=li;
ele.inputs.nucleo.permeabilidadmagrelativa=ur;
ele.inputs.emisividad=emisividad;
ele.inputs.factordeconveccion=hconv;
ele.inputs.secciontransversal_porcentajedeAi=porAg;
%ele.inputs.entrehierro.largodelentrehierro_m=lg;
%ele.inputs.anguloincidencialaser_grados=phi;
%##### pasa temperatura en grado Celsius a temperatura absoluta ##########

T0=T0+273.15;%en Kelvin

%##########################################################################
% Calcula largo total del alambre "L"; numero de capas de espiras y radio
% total del bobinado (sumando el nucleo).
%#########################################################################
longsol=long_sol(N,l,d_nuc,D);
L=longsol.L;
ele.outputs.bobinado.largodelalambre_m=L;
% y = quant(x,0.01)
%ele.longalambre_m=L;
A=2*pi*longsol.solenoideradius*l;
ele.outputs.bobinado.areaefectivadisipacion_m2=A;
ele.outputs.bobinado.radioconbobinado_m=longsol.solenoideradius;
ele.outputs.bobinado.numerocapasespiras=longsol.numberoflayer;
ele.outputs.bobinado.numeroespirasporl=longsol.numberofturnsperl;
ele.outputs.bobinado.numeroespirasultimacapa=longsol.numberofturnslastlayer;
ele.outputs.bobinado.pesoalambre_kg=ele.inputs.bobinado.densidad_kgxm3*pi*D^2/4*ele.outputs.bobinado.largodelalambre_m;
%##### ###################################################################
%Calculo de la Temperatura del bobinado asumiendo estado de equilibrio térmico
%#########################################################################
sigma=5.67e-8;%W/m^2-K^4
p=[emisividad*sigma 0 0 hconv-4*I^2*rho0*alpha*L/(A*pi*D^2) -hconv*T0+4*I^2*rho0*L/(A*pi*D^2)*(-1+alpha*293.15)-emisividad*sigma*T0^4];
%p=[emisividad*sigma 0 0 hconv-4*I^2*rho0*alpha*L/(A*pi*D^2) -hconv*T0+4*I^2*rho0*L/(A*pi*D^2)*(-1+alpha*293.15)];
%p=[emisividad*sigma 0 0 hconv-4*I^2*rho0*alpha*L/(A*pi*D^2) -hconv*T0+4*I^2*rho0*L/(A*pi*D^2)*(-1+alpha*T0)]
Taux=roots(p);%calcula raices del polinomio de grado 4 en T
Taux2=Taux(Taux == real(Taux));% REVISAR------------------------------------------------------------------------------
Taux3= find(Taux2 >= T0);
%ele.outputs.bobinado.raicestemperatura=Taux2;
T=Taux2(Taux3);
%##################### VER ESTA PARTE ###############################
if isempty(T)
    T=T0;
    ele.outputs.message='¡T=T0!';
end
ele.outputs.bobinado.temperatura_C=T-273.15;
%#####################################################################
%##########################################################################
% Calcula la resitencia del bobinado "R" según temperatura del mismo.
%#########################################################################
R=resistence(elem,D,L,T,293.15);% R=resistence(elem,D,L,T,293.15)
ele.outputs.bobinado.resistenciasolenoide_ohm=R;
%##########################################################################
% Calcula la potencia disipada en el bobinado "R" según temperatura del mismo.
%#########################################################################
Pot_elec=I^2*R;
ele.outputs.bobinado.potenciaelectrica_W=Pot_elec;
%########################################################################
%######## Cálculo del campo magnetico B [mT] del toro en el gap############
Ai=(pi*d_nuc^2)/4;
switch porAg
    case{''}
        %tiene en cuenta el angulo de incidencia del laser, el cual reduce la sección transversal del núcleo.
        %Considera que todas las líneas de B atraviesan esta región.
        Ag=pi*(lg*tan(phi*pi/180)/2)^2;
        ele.outputs.nucleo.secciontransversal=['Ag=pi*(lg*tan(phi*pi/180)/2)^2  ' num2str((Ag/Ai)*100) ' % de Ai'];
    case{'corrlgphi'}
        %tiene en cuenta el angulo de incidencia del laser, el cual reduce la sección transversal del núcleo.
        %Además corrige por largo de gap no despreciable.
        Ag=pi/4*(lg*tan(phi*pi/180)+lg)^2;%  correccion M. A. Plonus.
        ele.outputs.nucleo.secciontransversal=['Ag=pi/4*(lg*tan(phi*pi/180)+lg)^2  ' num2str((Ag/Ai)*100) ' % de Ai'];
    case{'corrlg'}
        %Solo corrige por largo de gap no despreciable.
        Ag=pi/4*(d_nuc+lg)^2;%  correccion M. A. Plonus.
        ele.outputs.nucleo.secciontransversal=['Ag=pi/4*(d_nuc+lg)^2  ' num2str((Ag/Ai)*100) ' % de Ai'];
    otherwise
        Ag=Ai*porAg/100;
        ele.outputs.nucleo.secciontransversal=['Ag=Ai*porAg/100  ' num2str((Ag/Ai)*100) ' % de Ai'];
end
if isempty(li) 
    li=3*d_nuc+2*l-lg+4*ele.outputs.bobinado.radioconbobinado_m/tan(phi*pi/180)+2*ele.outputs.bobinado.radioconbobinado_m;
    y=yoke_B(N,I,Ag,Ai,li,lg,ur);
    ele.outputs.nucleo.radiotransvgap_m=sqrt(Ag/pi);
    %ele.outputs.nucleo.radiotransvnucleo_m=sqrt(Ai/pi);
    ele.outputs.nucleo.largototalminimo_m=li;
    %ele.largogap_m=lg;
    %ele.ur=ur;
    wx1=2*d_nuc+l+2*ele.outputs.bobinado.radioconbobinado_m/tan(phi*pi/180);
    ele.outputs.nucleo.largo_l1_m=wx1;
    hy2=ele.outputs.bobinado.radioconbobinado_m-d_nuc/2;
    ele.outputs.nucleo.largo_l2_m=hy2;
    wx4=d_nuc+l/2;
    wx6=ele.outputs.bobinado.radioconbobinado_m/tan(phi*pi/180)-lg/2;
    ele.outputs.nucleo.largo_l4_m=wx6;
    ele.outputs.B_mT=quant(y.B);
    % Dibuja la geometria del electroiman
    %electroiman_geometry(0,0,wx1*100,d_nuc*100,0,d_nuc*100,d_nuc*100,hy2*100,wx1*100-d_nuc*100,d_nuc*100,d_nuc*100,hy2*100,0,d_nuc*100+hy2*100,wx4*100,d_nuc*100,wx1*100-d_nuc*100-l*100/2,d_nuc*100+hy2*100,wx4*100,d_nuc*100,d_nuc*100+l*100/2,d_nuc*100+hy2*100,wx6*100,d_nuc*100,wx1*100-d_nuc*100-l*100/2-wx6*100,d_nuc*100+hy2*100,wx6*100,d_nuc*100,d_nuc*100,d_nuc*100+hy2*100+d_nuc*100/2-ele.outputs.bobinado.radioconbobinado_m*100,l*100/2,2*ele.outputs.bobinado.radioconbobinado_m*100,wx1*100-d_nuc*100-l*100/2,d_nuc*100+hy2*100+d_nuc*100/2-ele.outputs.bobinado.radioconbobinado_m*100,l*100/2,2*ele.outputs.bobinado.radioconbobinado_m*100)
elseif l>li
    disp('El largo del bobinado debe ser a lo mas el largo del yoke');
    return
else
    y=yoke_B(N,I,Ag,Ai,li,lg,ur);
    %ele.areatransvgap_m2=Ag;
    %ele.areatransvnucleo_m2=Ai;
    ele.outputs.nucleo.largototal_m=li;
    %ele.largogap_m=lg;
    %ele.ur=ur;
    ele.outputs.B_mT=quant(y.B);
end