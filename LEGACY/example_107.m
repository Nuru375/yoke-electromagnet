% example_107
% this program illustrates MATLAB commands for vectors
clear;clf
A= [3 4 0]
B= [12 5 0]
scalar_product=dot(A,B)
angle =acos(scalar_product/(norm(A)*norm(B)))*180/pi
magnitude=dot(A,A)
cross_product= cross(A,B)