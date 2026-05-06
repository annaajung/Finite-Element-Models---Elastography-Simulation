%%% Theoretical Values for Muscle properties
clear all; close all
format short g

eL=0.0; % strain 

%  fixed constants
%alp=0.0;%0.2;
R=.0075;%17.5e-3;%17.5e-3/sqrt(1-alp/2-3*alp^2/2); % radius
kap = 2.2e9; % bulk modulus
rho = 1000; % density ---> Eco-10: 1040, Eco-20,30: 1070, Muscle: 1000
%mu = 42800-8055*i; %47000-11750*i; % shear modulus 40257-15564*i;
w = 50*2*pi;% [1:1:6]*100*2*pi; % frequency (rad/s)

Vf=0.9; % volume fraction
muM0=2e3; alpha=0.25; muMa=1500; muM=muM0+muMa*(i*w).^alpha; EM=3*muM; EM0=3*muM0; %
etaF=1.1;
muF0=5.1e3; muFa=1500; alphaF=0.25; muF=muF0+muFa*(i*w).^alphaF;

EF=(3+4*etaF)*muF; EF0=(3+4*etaF)*muF0; %Eco50
EFp=EF/(1+etaF); EF0p=EF0/(1+etaF);

poi0xz=EF0p/muF0/2-1; poi0zy=poi0xz/(1+etaF);
poixz=EFp/muF/2-1; poizy=poixz/(1+etaF);

% Homogenization
Epar = EM*(1-Vf)+EF*Vf; Epar0 = EM0*(1-Vf)+EF0*Vf;
xsi=1;% 1.2
mupar=(muM*muF*(1+xsi*Vf)+xsi*muM^2*(1-xsi*Vf))/(muF*(1-Vf)+muM*(Vf+xsi));
mupar0 = (muM0*muF0*(1+xsi*Vf)+xsi*muM0^2*(1-xsi*Vf))/(muF0*(1-Vf)+muM0*(Vf+xsi));
muper=(muM*muF*(1+xsi*Vf)+xsi*muM^2*(1-xsi*Vf))/(muF*(1-Vf)+muM*(Vf+xsi));
muper0 = (muM0*muF0*(1+xsi*Vf)+xsi*muM0^2*(1-xsi*Vf))/(muF0*(1-Vf)+muM0*(Vf+xsi));
if Vf==1.0
    Eper=Epar; Eper0=Epar0; 
    mupar0=muF0; mupar=muF; 
    muper0=muF0; muper=muF;
end

% thin beam theory:
D=2*R; a2=Epar./rho*D^2/16; eta=eL*8/D^2*Epar0./Epar;
alpha1=sqrt(-eta+sqrt(eta.^2+w.^(2)./a2));
lamda1=2*pi./real(alpha1);

% thick beam theory: 
a2=Epar/rho*D^2/16/(1-w^2*rho*D^2/16*9/10/mupar);
eta=eL*8/D^2*Epar0/Epar-w^2*rho/2*(1/Epar+9/10/mupar);
alpha3=sqrt(-eta+sqrt(eta^2+w^2/a2)); lamda3=2*pi/real(alpha3);
alpha4=sqrt(-eta-sqrt(eta^2+w^2/a2)); lamda4=2*pi/real(alpha4);
alpha3;

zeta=(Epar/muper-3)/4; zeta0=(Epar0/muper0-3)/4;
Eper=Epar/(1+zeta); Eper0=Epar0/(1+zeta0);
phi=mupar/muper-1; phi0=mupar0/muper0-1;
musig=-(1-phi)/(3+4*zeta);
alphaBS=w./sqrt(mupar/rho)/sqrt(1+Epar0*eL/muper*(1+musig))
alphaBSperp=w./sqrt(muper/rho);

[alpha1 alpha3 alpha4 alphaBS];

nupar=(kap-muper*(2/3+8/9*zeta))/(2*kap+muper*(2/3+8/9*zeta));
nuper=nupar/(zeta+1);
nupar0=(kap-muper0*(2/3+8/9*zeta0))/(2*kap+muper0*(2/3+8/9*zeta0));
nuper0=nupar0/(zeta0+1);
 