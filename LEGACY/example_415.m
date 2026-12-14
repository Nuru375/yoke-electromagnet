% example 4.15
% electric potential distribution in a finite region with a constant
% potential at one surface
%specify array size and boundary conditions
clear
sz=31;%input('Array size ... ');
h=1/(sz+1);
x=[0:h:1];
y=[0:h:1];
md=(sz+1)/2;
bndt=10;
bndl=0;
bndr=0;
bndb=0;
%specify boundary conditions
for i=2:sz+1
        v(1,i)=bndt;
        v(i,1)=bndl;
        v(i,sz+2)=bndr;
        v(sz+2,i)=bndb;
end
v(1,1)=(bndt+bndl)/2;
v(1,sz+2)=(bndt+bndr)/2;
v(sz+2,1)=(bndl+bndb)/2;
v(sz+2,sz+2)=(bndr+bndb)/2;
%set all cells to zero
for i=2:sz+1
    for j=2:sz+1
        v(i,j)=NaN;
    end
end
w=0;
while w==0
    w=1;
    for i=1:sz+2
        for j=1:sz+2
            if isnan(v(i,j))
                w=0;
            end
        end
    end
    for k=md:-1:1
        for i=2:sz+1
            for j=2:sz+1
                if (i+k)<=sz+2 & (j+k)<=sz+2  & (i-k)>=1  & (j-k)>=1
            if isnan(v(i,j)) & ~isnan(v(i-k,j)) & ~isnan(v(i,j+k)) & ~isnan(v(i+k,j)) & ~isnan(v(i,j-k))
                v(i,j)=(v(i-k,j)+v(i,j+k)+v(i+k,j)+v(i,j-k))/4.0;
            elseif isnan(v(i,j)) & ~isnan(v(i-k,j-k)) & ~isnan(v(i-k,j+k)) & ~isnan(v(i+k,j-k)) & ~isnan(v(i+k,j+k))
                v(i,j)=(v(i-k,j-k)+v(i-k,j+k)+v(i+k,j-k)+v(i+k,j+k))/4.0;
            end
                end
            end
        end
    end
end
%plot the results
clf;
surf(x,y,v);axis('equal');axis('square')
%shading interp
%colormap(jet)
xlabel('x','fontsize', 18); 
ylabel('y','fontsize', 18); 
zlabel('V','fontsize', 18);
set (gca,'fontsize', 18);
view(- 37.5- 90, 30)      
