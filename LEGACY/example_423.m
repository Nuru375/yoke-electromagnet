% example 4-23
% electric potential distribution  -- capacitance -- finer mesh
clear; clf; clc;
%   input parameters:
% node coordinates
xy=[0.0     2.0;
    0.5     2.0;
    1.0     2.0;
    1.5     2.0;
    2.0     2.0;
    0.0     1.5;
    0.5     1.5;
    1.0     1.5;
    1.5     1.5;
    2.0     1.5;
    0.0     1.0;
    0.5     1.0;
    1.0     1.0;
    1.5     1.0;
    2.0     1.0;
    1.0     0.5;
    1.5     0.5;
    2.0     0.5;
    1.0     0.0;
    1.5     0.0;
    2.0     0.0];
x=xy(:,1); y=xy(:,2);
nodes=length(x)             % # of nodes
% list of trangles' nodes
edge=[1   2   6;
      2   3   7;
      3   4   8;
      4   5   9;
      6   2   7;
      7   3   8;
      8   4   9;
      9   5   10;
      6   7   11;
      7   8   12;
      8   9   13;
      9   10  14;
      11  7   12;  
      12  8   13;  
      13  9   14;
      14  10  15;
      13  14  16;
      14  15  17;
      16  14  17;
      17  15  18;
      16  17  19;
      17  18  20;
      19  17  20;
      20  18  21];
nelmts=length(edge(:,1))    % # of elements
% dielectric constants
epsr=ones(nelmts,1);
% known potentials
vk=[1   10.0;
    2   10.0;
    3   10.0;
    4   10.0;
    5   10.0;
    10  10.0;
    15  10.0;
    18  10.0;
    21  10.0;
    11   0.0;
    12   0.0;
    13   0.0;
    16   0.0;
    19   0.0];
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
%pause
% equipotential contours:
% generates the coordinate grid
xmin=min(x); ymin=min(y);
xmax=max(x); ymax=max(y);
ng=10;          % # of the grid points
dx=(xmax-xmin)/(ng-1);      
dy=(ymax-ymin)/(ng-1); 
xp=xmin:dx:xmax; 
yp=ymin:dy:ymax; 
% calculates the potential in the grid points
for kk=1:ng,
    x0=xp(kk); 
    for m=1:ng,
        y0=yp(m);  
        eps1=1.e-6;         % accuracy
        found=0;    
        for n=1:nelmts
            for i=1:3,
                ii=edge(n,i);
                xe(i)=x(ii);
                ye(i)=y(ii);
            end;
            for i=1:3,
                j=rem(i,3)+1; k=rem(j,3)+1;
                b(i)=ye(j)-ye(k);
                c(i)=xe(k)-xe(j);
                a(i)=xe(j)*ye(k)-xe(k)*ye(j);
            end;
            area2=((c(3)*b(2)-c(2)*b(3))); 
            alpha=(a'+b'.*x0+c'.*y0)/area2;
            if (alpha(1)>=-eps1)&(alpha(2)>=-eps1)&(alpha(3)>=-eps1)
                found=1; 
                for i=1:3,
                    ii=edge(n,i);
                    ve(i)=V(ii); 
                end;
                v0=alpha'*ve';     % potential interpolation
                break
            end;
        end;
        if found==0
            v0=NaN;
        end;
        v2(m,kk)=v0;
    end;
end;
% 2-D plot of the potential contour lines
subplot (1, 2, 1)
vmax=max(V); vmin=min(V);
nc=10;          % # of the contour lines 
dv=(vmax-vmin)/(nc-1);  
cv=vmin:dv:vmax ; 
clabel(contour(xp,yp,v2));
set(gca,'fontsize',18);
xlabel('x','fontsize',18); 
ylabel('y','fontsize',18);
hold on
fill([0 1 1 0],[0 0 1 1],'r')
fill([2 2.05 2.05 2], [0 0 2 2],'r')
fill([0 0 2 2], [2 2.05 2.05 2],'r')
axis([0 2.05 0 2.05])
axis square 
title('equipotential lines','fontsize', 18);
subplot (1, 2, 2)%pause
% electric field lines:
% 2-D plot of the lines
[px,py]=gradient(v2,dx,dy);
quiver(xp,yp,px,py);
%grid;
set(gca,'fontsize',18);
xlabel('x','fontsize',18); 
ylabel('y','fontsize',18);
hold on
fill([0 1 1 0],[0 0 1 1],'r')
fill([2 2.05 2.05 2], [0 0 2 2],'r')
fill([0 0 2 2], [2 2.05 2.05 2],'r')
axis([0 2.05 0 2.05])
%axis equal 
axis square 
title('electric field','fontsize', 18);
whitebg('white')