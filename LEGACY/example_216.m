% example_216
% potential profile surrounding a line charge
clear; clf
for x= 1:21;
    for y= 1:11;
        f=inline(['1./(sqrt((x-' num2str(x- 11) ').^2+ ' num2str(y) '.^2))']);
        v(x,y)= quad (f, - 5, 5);
   end
end
surf(v) 
view(- 37.5- 270, 30)
set(gca,'fontsize', 18)
xlabel ('y','fontsize', 18)
ylabel ('x','fontsize', 18)
zlabel ('V','fontsize', 18)
