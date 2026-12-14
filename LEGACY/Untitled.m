Naux=[100 200 300 400 500 600 700 800 900 1000 1100 1200 1300 1400 1500]';
laux=2*[2 4 6 8 10 12]*1e-2;laux=laux';
cntN=0;
for N=Naux
    cntN=cntN+1;
    cntl=0;
    for l=laux
        yoke=electroiman('Cu',1.2e-3,N,25,10,l,2.5e-2,0,100,196,'',1e-2,[10 100 200 1000 2000 5000 10000 20000 50000],40);
        cntl=cntl+1;
        largo_alambre(cntN,cntl)=yoke.outputs.bobinado.largodelalambre_m;
        radioconbobinado(cntN,cntl)=yoke.outputs.bobinado.radioconbobinado_m;
        numerocapasespiras(cntN,cntl)=yoke.outputs.bobinado.numerocapasespiras;
        numeroespirasporl(cntN,cntl)=yoke.outputs.bobinado.numeroespirasporl;
        numeroespirasultimacapa(cntN,cntl)=yoke.outputs.bobinado.numeroespirasultimacapa;
        pesoalambre(cntN,cntl)=yoke.outputs.bobinado.pesoalambre_kg;
        temperatura(cntN,cntl)=yoke.outputs.bobinado.temperatura_C;
        resistencia(cntN,cntl)=yoke.outputs.bobinado.resistenciasolenoide_ohm;
        largol1(cntN,cntl)=yoke.outputs.nucleo.largo_l1_m;
        largol4(cntN,cntl)=yoke.outputs.nucleo.largo_l4_m;
        BmT{cntN,cntl}=yoke.outputs.B_mT;
    end
end

%########################################################################

Naux=[200 400 600 800 1000 1200 1400 1600 1800 2000 2200 2400 2600];
laux=2*[2 4 6 8 10 12]*1e-2;
Iaux=[2 4 6 8 10 12];
cntN=0;
for N=Naux
    cntN=cntN+1;
    cntl=0;
    for l=laux
        
        cntl=cntl+1;
        cntI=0;
        for I=Iaux
            yoke=electroiman('Cu',1.3e-3,N,25,I,l,2.5e-2,0,100,196,'',1e-2,100,40);
            cntI=cntI+1;
            largo_alambre(cntN,cntI,cntl)=yoke.outputs.bobinado.largodelalambre_m;
            radioconbobinado(cntN,cntI,cntl)=yoke.outputs.bobinado.radioconbobinado_m;
            numerocapasespiras(cntN,cntI,cntl)=yoke.outputs.bobinado.numerocapasespiras;
            numeroespirasporl(cntN,cntI,cntl)=yoke.outputs.bobinado.numeroespirasporl;
            numeroespirasultimacapa(cntN,cntI,cntl)=yoke.outputs.bobinado.numeroespirasultimacapa;
            pesoalambre(cntN,cntI,cntl)=yoke.outputs.bobinado.pesoalambre_kg;
            temperatura(cntN,cntI,cntl)=yoke.outputs.bobinado.temperatura_C;
            resistencia(cntN,cntI,cntl)=yoke.outputs.bobinado.resistenciasolenoide_ohm;
            potenciaelectrica(cntN,cntI,cntl)=yoke.outputs.bobinado.potenciaelectrica_W;
            %largol1(cntN,cntI,cntl)=yoke.outputs.nucleo.largo_l1_m;
            %largol4(cntN,cntI,cntl)=yoke.outputs.nucleo.largo_l4_m;
            BmT(cntN,cntI,cntl)=yoke.outputs.B_mT;
        end
    end
end
Naux=Naux';laux=laux';Iaux=Iaux';