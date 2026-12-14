% eexample 4-11
% voltage distribution between two planes with an internal charge
% distribution
    clear;clf 
%specify array size and boundary conditions
	sz=3;
    h=1/(sz+1);
    x=0:h:1;
	md=(sz+1)/2;
%specify charge density
	rho= 4;
%specify boundary conditions
	lb=0;
	rb=3;
	v(1)=lb;
	v(sz+2)=rb;
%set all cells to zero
	for i=2:sz+1
     	v(i)=NaN;
    end
	w=0;
	while w==0
        w=1;
        for i=2:sz+1
            if isnan(v(i))
                w=0;
            end
        end
        for k=md:-1:1
            for i=2:sz+1
                if (i+k)<=(sz+2) & (i-k)>=1
                    if isnan(v(i)) & ~isnan(v(i-k)) & ~isnan(v(i+k))
                        v(i)=(v(i-k)+v(i+k)-rho*(k/(sz+1))^2)/2.0
                    end
                end
            end
        end
    end
% plots the results
	plot(x,v,'o-'); grid;
    xlabel('x','fontsize', 18);
    ylabel('V','fontsize', 18);
    set (gca,'fontsize', 18);