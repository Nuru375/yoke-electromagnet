% example 4-22
% potential distribution at the corner
clear; clf; clc;
%   input parameters:
% node coordinates
xy=[0.0     2.0;
    1.0     2.0;
    2.0     2.0;
    0.5     1.5;
    1.5     1.5;
    0.0     1.0;
    1.0     1.0;
    2.0     1.0;
    1.5     0.5;
    1.0     0.0;
    2.0     0.0];
x=xy(:,1); y=xy(:,2);
nodes=length(x)             % # of nodes
% list of trangles' nodes
edge=[1   2   4;
      2   3   5;
      1   4   6;
      4   2   7;
      5   2   7;
      5   3   8;
      7   4   6;
      5   7   8;
      9   7   8;
      9   7   10;
      9   8   11;
      9   10  11];
nelmts=length(edge(:,1))    % # of elements
% dielectric constants
epsr=ones(nelmts,1);
% known potentials
vk=[1   10.0;
    2   10.0;
    3   10.0;
    6   0.0;
    7   0.0;
    8   10.0;
    10  0.0;
    11  10.0];
known=length(vk(:,1));
%   initialization:
source=zeros(nelmts,1);
V=zeros(nodes,1);
S=zeros(nodes); 
% right-hand side matrix
Q=zeros(nodes,1);       
constr=V; 
% nodes with known potentials
for i=1:known,
    V(vk(i,1))=vk(i,2);
    constr(vk(i,1))=1;
end;
% iterations
for ie=1:nelmts
% local S- and T-matrices for every element
    i=edge(ie,1); j=edge(ie,2); k=edge(ie,3);
    area=abs((x(j)-x(i))*(y(k)-y(i))-(x(k)-x(i))*(y(j)-y(i)))/2.;
    telm(1:3,1:3)=area/12.;
    for m=1:3,
        telm(m,m)=2*telm(m,m);
    end;
    i1=1; i2=2; i3=3;
    selm=zeros(3);
    for m=1:3,
        selm(i1,i2)=((x(k)-x(i))*(x(j)-x(k))+(y(k)-y(i))*(y(j)-y(k)))/(4.*area);
        selm(i1,i2)=epsr(ie)*selm(i1,i2);
        selm(i2,i1)=selm(i1,i2);
        selm(i1,i1)=((x(j)-x(k))^2+(y(j)-y(k))^2)/(4.*area);
        selm(i1,i1)=epsr(ie)*selm(i1,i1);
        i4=i1;i1=i2;i2=i3;i3=i4;
        l=i;i=j;j=k;k=l;
    end;
% global S- and Q-matrices
    for i=1:3,
        irow=edge(ie,i);
        if constr(irow)==1 
            S(irow,irow)=1;
            Q(irow)=V(irow);
        else
            for j=1:3,
                jcol=edge(ie,j);
                if constr(jcol)==1
                    Q(irow)=Q(irow)-selm(i,j)*V(jcol)+telm(i,j)*source(ie);
                else
                    S(irow,jcol)=S(irow,jcol)+selm(i,j);
                    Q(irow)=Q(irow)+telm(i,j)*source(ie);
                end;
            end;
        end;
    end;
end;
%   solution of the matrix equation for unknown potentials:
V=S\Q
%   output results:
% energy
W=0;
for ie=1:nelmts,
    i=edge(ie,1); j=edge(ie,2); k=edge(ie,3);
    area=abs((x(j)-x(i))*(y(k)-y(i))-(x(k)-x(i))*(y(j)-y(i)))/2.;
    telm(1:3,1:3)=area/12.;
    for m=1:3,
        telm(m,m)=2*telm(m,m);
    end;
    i1=1; i2=2; i3=3;
    selm=zeros(3);
    for m=1:3,
        selm(i1,i2)=((x(k)-x(i))*(x(j)-x(k))+(y(k)-y(i))*(y(j)-y(k)))/(4.*area);
        selm(i1,i2)=epsr(ie)*selm(i1,i2);
        selm(i2,i1)=selm(i1,i2);
        selm(i1,i1)=((x(j)-x(k))^2+(y(j)-y(k))^2)/(4.*area);
        selm(i1,i1)=epsr(ie)*selm(i1,i1);
        i4=i1;i1=i2;i2=i3;i3=i4;
        l=i;i=j;j=k;k=l;
    end;
    for i=1:3,
        irow=edge(ie,i);
        for j=1:3,
            jcol=edge(ie,j);
            W=W+0.5*V(irow)*selm(i,j)*V(jcol);
        end;
    end;
end;
W=4*W;
% voltage
U=V(1);
% capacitance
C=2*W/(U^2)