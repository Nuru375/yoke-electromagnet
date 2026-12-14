% example 815
% radiation patterns of two parallel linear antennas
clear; clf;
kl=pi;
kl2=kl/2;
dolm=[0.5 1 1.5];
delta=0;
theta=0.02:0.02:2*pi;
ct=cos(theta);
st=sin(theta);
for k=1:3,
    if st~=0
        F1(k,:)=(cos(kl2.*ct)-cos(kl2))./st;
    else
        F1(k,:)=0;
    end;
    dol=dolm(k);
    psi=2.*pi.*dol.*ct+delta;
    Fa(k,:)=cos(psi./2);
    F(k,:)=abs(F1(k,:).*Fa(k,:));
end;
%
subplot(1,3,1); polar(theta,F(1,:));
title('(a)');
subplot(1,3,2); polar(theta,F(2,:));
title('(b)');
subplot(1,3,3); polar(theta,F(3,:));
title('(c)');
set(gca,'fontsize',18);
