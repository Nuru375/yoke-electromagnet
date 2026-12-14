function B = B_field_loop(n,r,r0,R,mur,I)

%returns the magnetic field from an arbitrary current loop calculated from
% eqns (1) and (2) in Phys Rev A Vol. 35, N 4, pp. 1535-1546; 1987.
%
%arguments:
% * r is a position vector where the Bfield is evaluated: [x y z]
% r is in units of d
% * n is normal vector to the plane of the loop at the center, current
% is oriented by the right-hand-rule.
% * r0 is the location of the center of the loop in units of d
% * R is the radius of the loop
%
%return:
% * B is a vector for the B field at point r in inverse units of
% (mu I) / (2 pi d)
% for I in amps and d in meters and mu = 4 pi * 10^-7 we get Tesla
%
% Todd Meyrath
% Atom Optics Lab, University of Texas
% Dec 2001
%
n = n / sqrt( sum(n.*n) ); %normalize n
%choose two vectors perpendicular to n
% choice is arbitrary since the coil is symetric about n
if (abs(n(1))==1)
    l = [n(3) 0 -n(1)];
else
    l = [0 n(3) -n(2)];
end
l = l / sqrt( sum(l.*l) ); %normalize l
m = cross(n,l);
Trans = [l' m' n']; % transformation matrix coil frame to lab frame
InvTrans = inv(Trans); % transformation matrix to lab frame to coil frame
r1 = r-r0; %point location from center of coil
r2 = InvTrans * r1'; %transform vector to coil frame
%%%%calculate field
x = r2(1);
y = r2(2);
z = r2(3);
rho = sqrt( x^2 + y^2 );
if ( (rho==0) && (z==0) )
    Bz=pi/R;%corregí---"Bz = 0";
    Brho = 0;
    co = 0;
    si = 0;
else
    k = sqrt( (4 * R * rho)/( (R + rho)^2 + z^2) );
    [K,E] = ellipke(k^2);
    Bz = ( 1/sqrt((R + rho)^2 + z^2) )*( K + E*(R^2-rho^2-z^2)/((R-rho)^2+z^2) );
    if (rho==0)
        Brho = 0;
        co = 0;
        si = 0;
    else
        Brho = ( z/(rho*sqrt((R + rho)^2 + z^2)) )*( -K + E*(R^2+rho^2+z^2)/((R-rho)^2+z^2) );
        co=(x/sqrt(x^2+y^2));
        si=(y/sqrt(x^2+y^2));
    end
end
B(1)=co*Brho;
B(2)=si*Brho;
B(3) = Bz;
B = (Trans * B')*4*pi*1e-7*mur*I/(2*pi);%yo agregué *4*pi*1e-7*mur*I/(2*pi)

%####### CJB ########
%r0_espiras=[0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20]*1e-3
%  B=0;
% for i=r0_espiras
% B=B+B_field_loop([0 0 1],[0 0 10e-3],[0 0 i],0.010,30,10);
% end
% disp(B)