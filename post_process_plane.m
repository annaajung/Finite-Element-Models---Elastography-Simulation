clear all; close all;
load outx; load outy; load outz; ncount=0;
[n,rl]=textread('UReal2x2.txt','%f %f','headerlines',2);
[n,im]=textread('UImag2x2.txt','%f %f','headerlines',2);frfU=rl+1i*im;
% [n,rl]=textread('VReal.txt','%f %f','headerlines',2);
% [n,im]=textread('VImag.txt','%f %f','headerlines',2);frfV=rl+i*im;
% [n,rl]=textread('WReal.txt','%f %f','headerlines',2);
% [n,im]=textread('WImag.txt','%f %f','headerlines',2);frfW=rl+i*im;
% [n,dispX,dispY,dispZ,dispC]=textread('Udisp.txt','%f %f %f %f %f','headerlines',2);
% [ne,SX,SY,SZ,SXY,SYZ,SXZ]=textread('WStress.txt','%f %f %f %f %f %f %f','headerlines',2);
% [ne,S1,S2,S3,SINT,SEQ]=textread('WPStress.txt','%f %f %f %f %f %f','headerlines',2);

w=2*pi*600; %%%%% change freq here
%rho is density for eco 
rho=1070; 
%mu is shear
mu0=27000; mua=1500; alp=0.3; muactual=mu0+mua*(i*w)^alp; fud=real(muactual)/mu0;
%mu0=32400; mua=7710; alp=0.223; muactual=mu0+mua*(i*w)^alp; fud=real(muactual)/mu0;
%mu0=54000; mua=3000; alp=0.3; muactual=mu0+mua*(i*w)^alp; fud=real(muactual)/mu0;

str=0.0   ; %%%%% change strain here
Le=(1+str);%/sqrt(1+3*str/2*mu0/muactual);
Re=1/sqrt(1+str);

%%% 2x2 case 
zline1=11:30:length(x); zline2=26:30:length(x);

%%% 3x3 case 
%zline1=27:56:length(x); zline2=51:56:length(x);

%%% 4x4 case
%zline1=33:90:length(x); zline2=78:90:length(x);

zline=zeros(length([zline1 zline2]),1); Uline=zline; 

%%% 2x2 
Uline(1)=frfU(11);

%%% 3x3 
%Uline(1)=frfU(27);

%%% 4x4 
%Uline(1)=frfU(33);

for n=1:length(zline2)
    zline(2*n)=zline2(n); 
    zline(2*n+1)=zline1(n+1);
    Uline(2*n)=frfU(zline2(n)); 
    Uline(2*n+1)=frfU(zline1(n+1)+1);
end
%%% 2x2 
zvec=0:z(22)*Le:z(22)*(length(zline)-1)*Le;

%%% 3x3 
%zvec=0:z(41)*Le:z(41)*(length(zline)-1)*Le;

%%% 4x4
%zvec=0:z(66)*Le:z(66)*(length(zline)-1)*Le;

figure(1),plot(zvec,real(Uline),'.')
%
funcExp = @(x,xdata)x(1)*exp(-1j*x(2)*xdata);%-x(3));%+x(4)+x(5)*xdata;
xin=[1 500];% 0];% 0 0];
xout=lsqcurvefit(funcExp,xin,zvec(1:601)',Uline(1:601)/Uline(1));
kEco30=w./sqrt(muactual/rho);
%fprintf('xout: %5d \n kEco30: %5d', [xout(2) kEco30])
[xout(2) kEco30]