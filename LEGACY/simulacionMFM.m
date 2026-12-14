function simuMFM=simulacionMFM()
clear all;clc
% Initial parameters
ele='Cu';
phi=0.35e-3;% cross section of the wire
T0=22.0;
emissivity=0.3;%black-body emissivity
hconv=50.0;
ur=100.0;
T_lim=100.0;%solenoide limit temperature [°C]
N(:,1)=[500.0 600.0 700.0 800.0 1000.0];% number of turns
I(:,1)=[0.2 0.4 0.6 0.8 1.0 2.0 3.0];% current [Amperes]
d_nuc(:,1)=[5.0 10.0 15.0 20.0]*1e-3;%inner diameter of the solenoid [meters];
l(:,1)=[4.0 6.0 8.0 10.0 12.0 14.0 16.0 18.0 20.0]*1e-3;%length of the solenoid [meters]
%######################################################################
%a=[0.04 0.08 0.12 0.17 0.21 0.26 0.3 0.34 0.38 0.42 0.46 0.49 0.53 0.55 0.9];
%bmTexp=[0.18 1.88 3.46 5.43 7.06 8.78 10.5 12.02 13.6 15.13 16.64 18 19.25 19.8 33.3];
%a1=[0.21 0.42 0.61];
%bmTexpultimo=[8.62 17.77 31.2];
cnt_N=0;
cnt_I=0;
cnt_dnuc=0;
cnt_l=0;
cnt_gral=0;
cnt_iteracion=0;
figure
for i_N=1:size(N,1)
    %cnt_N=cnt_N+1;
    for i_I=1:size(I,1)
        %cnt_I=cnt_I+1;
        for i_dnuc=1:size(d_nuc,1)
            %cnt_dnuc=cnt_dnuc+1;
            for i_l=1:size(l,1)
                eleMFM=[];
                eleMFM=electroimanMFM(ele,phi,N(i_N),T0,I(i_I),l(i_l),d_nuc(i_dnuc),emissivity,hconv,ur);
                if eleMFM.outputs.bobinado.temperatura_C<T_lim
                    cnt_N=cnt_N+1;
                    cnt_I=cnt_I+1;
                    cnt_dnuc=cnt_dnuc+1;
                    cnt_l=cnt_l+1;
                    cnt_gral=cnt_gral+1;
                    %N_rango(cnt_gral,1)=N(i_N);
                    %I_rango(cnt_gral,1)=I(i_I);
                    %d_nuc_rango(cnt_gral,1)=d_nuc(i_dnuc);
                    %l_aux(cnt_gral,1)=l(i_l);
                    Bz{cnt_N,cnt_I,cnt_dnuc,cnt_l}=eleMFM.outputs.B_mT(3);
                    Temperature{cnt_N,cnt_I,cnt_dnuc,cnt_l}=eleMFM.outputs.bobinado.temperatura_C;
                    %Resistence{cnt_N,cnt_I,cnt_dnuc,cnt_l}=eleMFM.outputs.bobinado.resistenciasolenoide_ohm;
                    %Potencia{cnt_N,cnt_I,cnt_dnuc,cnt_l}=eleMFM.outputs.bobinado.potenciaelectrica_W;
                    radiototal{cnt_N,cnt_I,cnt_dnuc,cnt_l}=eleMFM.outputs.bobinado.radioconbobinado_m;
                    %oplot(cnt_gral,eleMFM.outputs.bobinado.temperatura_C,'-or')
                    %drawnow
                    %else
                    %    cnt_N=cnt_N-1;
                    %    cnt_I=cnt_I-1;
                    %    cnt_dnuc=cnt_dnuc-1;
                end
                clear eleMFM;
                cnt_iteracion=cnt_iteracion+1;
                %disp(['N: ' num2str(cnt_N) ' | ' num2str(size(N,1)) ' x ' 'I: ' num2str(cnt_I) ' | ' num2str(size(I,1)) ' x ' 'dnuc: ' num2str(cnt_dnuc) ' | ' num2str(size(d_nuc,1)) ' x ' 'l: ' num2str(cnt_l) ' | ' num2str(size(l,1))])
                disp(['ITERACION: ' num2str(cnt_iteracion) ' // ' num2str(size(N,1)*size(I,1)*size(d_nuc,1)*size(l,1))])
                %cnt_N=cnt_N+1;
                %bmT(cnt)=eleMFM.outputs.B_mT(3)*10000;
            end
        end
    end
end
simuMFM.N(:,1)=N;
simuMFM.I(:,1)=I;
simuMFM.dnuc(:,1)=d_nuc;
simuMFM.l(:,1)=l;
simuMFM.Bz=Bz;
simuMFM.Temperature=Temperature;
simuMFM.Resistence=Resistence;
simuMFM.Potencia=Potencia;
simuMFM.radiototal=radiototal;
end
%figure
%plot(a,bmT,'ob',a,bmTexp,'og',a1,bmTexpultimo,'or')