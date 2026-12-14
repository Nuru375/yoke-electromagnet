% example 4-26
% capacitance of 2 parallel plates
clear; clf;
az=45; el=10; 
w=18;
const=1/(4*pi);
L=1;    % size of the square
d=0.1;  % distance between the plates
U=10;   % voltage
M=8;% M=input('Value of M = ?...');   % # of the sections in one directions

%for n=1:9  % iterations
%M=2*(n-1)+4
%MM(n)=M;
N=M*M;  % # of all sections on one plate
%NN(n)=N;
M2=2*M;
dL=L/M; % step-size
dS=dL*dL;% sub-area
N2=2*N;
for m=1:2  	
  for i=1:M
    for k=1:M
        x(i)=(2*i-1)*dL/2; y(k)=(2*k-1)*dL/2; z(m)=(m-1)*d;
        a((m-1)*N+(i-1)*M+k,:)=[x(i),y(k),z(m)];
    end
  end
end  
%calculate matrix elements
for i=1:N2
  for k=1:N2
    aa(i,k)=norm(a(i,:)-a(k,:));
    if aa(i,k) == 0
      P(i,k)=const*2*sqrt(pi)*dL;
    else 
      P(i,k)=const*1/aa(i,k)*dS;
    end
  end
end
%set voltage on plates
for i=1:N
  V(i)=+U/2;
  V(i+N)=-U/2;		
end
Q=V*inv(P);	
QA(1:N)=Q(1:N);
Qmax=max(QA);
QB(1:N)=Q(N+1:N2);
Qmin=min(QB);
q0=sum(QA)*dS;
C0=q0/U % normalized capacitance of the || square plates
%CC(n)=C0;
%end    % iterations
% plot iterations
%plot(MM,CC); grid;
%plot(NN,CC); grid;
%xlabel('NxN=sections');
%ylabel('C0=normalized capacitance');
% plot charge distribution
[x,y]=meshgrid(1:M);
for i=1:M
  za(1:M,i)=QA((i-1)*M+1:(i-1)*M+M)';
  zb(1:M,i)=QB((i-1)*M+1:(i-1)*M+M)';
end
surf(x,y,za)
hold on
surf(x,y,zb)
xlabel('x','fontsize',w)
ylabel('y','fontsize',w)
zlabel('Q','fontsize',w)
set(gca,'fontsize',w);
view(az,el)
%colormap(hot)		
