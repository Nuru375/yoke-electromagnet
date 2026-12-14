function electroiman_geometry(x1,y1,wx1,hy1,x2,y2,wx2,hy2,x3,y3,wx3,hy3,x4,y4,wx4,hy4,x5,y5,wx5,hy5,x6,y6,wx6,hy6,x7,y7,wx7,hy7,xbob1,ybob1,wbob1,hbob1,xbob2,ybob2,wbob2,hbob2)

figure;
rectangle('Position',[x1,y1,wx1,hy1],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
% Create the textarrow object: 
text(x1+wx1/2,y1+hy1/2,['l1= ' num2str(round(10*wx1)/10)],'FontSize',14);

rectangle('Position',[x2,y2,wx2,hy2],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
rectangle('Position',[x3,y3,wx3,hy3],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
% Create the textarrow object: 
text(x3+3*wx3/2,y3,['l2= ' num2str(round(10*hy3)/10)],'Rotation',90,'FontSize',14);
rectangle('Position',[x4,y4,wx4,hy4],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
rectangle('Position',[x5,y5,wx5,hy5],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')

rectangle('Position',[x6,y6,wx6,hy6],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
rectangle('Position',[x7,y7,wx7,hy7],'Curvature',[0,0],'LineWidth',2,...
    'LineStyle','-')
rectangle('Position',[xbob1,ybob1,wbob1,hbob1],'Curvature',[0,0],...
    'FaceColor','r')
% Create the textarrow object: 
text(xbob1+wbob1/2,ybob1+hbob1,['l4= ' num2str(round(10*wbob1)/10)],'Rotation',0,'FontSize',14);
rectangle('Position',[xbob2,ybob2,wbob2,hbob2],'Curvature',[0,0],...
    'FaceColor','r')
daspect([1,1,1])
xlabel('longitude [cm]');ylabel('longitude [cm]');grid on
axis square