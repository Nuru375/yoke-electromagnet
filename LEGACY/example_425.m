% example 4-25
% simple MoM (5 cylindrical sections)
clear, clf;
N=5;
N2=(N-1)/2;
a=1; del=20;
V=ones(N,1);
for i=1:N
    x(i)=(i-N2)*del;
    for j=1:N
        x(j)=(j-N2)*del;
        if i==j
            P(i,i)=a*log(del/a);
        else
            P(i,j)=a/2*del/abs(x(i)-x(j));
        end
    end
end
Q=P\V
        