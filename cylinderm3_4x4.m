%%% Anna Jung 
% 4x4 cylinder mesh ---> 16 elements: 9 muscle, 7 ECM
% odd layers --> 65 nodes ; even layers --> 25 nodes

clear all; close all; 

nc = 0; ecount1 = 0; ecount2 = 0; dxcount=0; dYcount=0; dycount=0; outxline=0; outyline=0; outplane=0;
% typical muscle fiber diameter - 20 - 100 micron. ... go with 100 micron w/ ECM

D = 500e-6; % diameter
Vf = 0.9; % volume fraction
res = sqrt(Vf)*D; %fiber 
xpt = [0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D]; 
ypt = xpt; 
Nz = 400; % iteration pts going out of screen (z dir)
%%%Nz = 10; % test
cnm=0; cnmc=0;

%%% define 65 nodes geometrically 
x = [0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D; 
       0; (2*res)/6; (4*res)/6; res; D; 
       0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
       0; (2*res)/6; (4*res)/6; res; D;
       0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
       0; (2*res)/6; (4*res)/6; res; D;
       0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
       0; (2*res)/6; (4*res)/6; res; D;
       0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D]; 
y = [0; 0; 0; 0; 0; 0; 0; 0; 0;
     res/6; res/6; res/6; res/6; res/6;
     (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6;
     (3*res)/6; (3*res)/6; (3*res)/6; (3*res)/6; (3*res)/6;
     (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6;
     (5*res)/6; (5*res)/6; (5*res)/6; (5*res)/6; (5*res)/6;
     res; res; res; res; res; res; res; res; res; 
     res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; 
     D; D; D; D; D; D; D; D; D];
z = zeros(65,1); 

%%% coupling 
% explicitly couple on first layer 
for n=1:65
    nc=nc+1;
    xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
    ns=sprintf('%.6d',nc); 
    nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];

    if n==1
        cnmc=cnmc+1;
        c1s=sprintf('%.6d', 1);
        c2s=sprintf('%.6d', 9);
        c3s=sprintf('%.6d', 57);
        c4s=sprintf('%.6d', 65);
        cxcline(cnmc,:)=['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s];
        cycline(cnmc,:)=['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s];
        czcline(cnmc,:)=['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s];

    elseif n>1 && n<9
        cnm=cnm+1; 
        c1s=sprintf('%.6d', n);
        c2s=sprintf('%.6d', n+56);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

    elseif n==10 || n==24 || n==38 || n==52
       cnm=cnm+1; 
        c1s=sprintf('%.6d', n);
        c2s=sprintf('%.6d', n+4);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

    elseif n==15 || n==29 || n==43
        cnm=cnm+1; 
        c1s=sprintf('%.6d', n);
        c2s=sprintf('%.6d', n+8);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        
    end
end


%%% extend into z-axis
for nzcount=1:Nz
    % layer 2 ---> 25 nodes 
    x(nc+1:nc+25) = [0; (2*res)/6; (4*res)/6; res; D;
                     0; (2*res)/6; (4*res)/6; res; D;
                     0; (2*res)/6; (4*res)/6; res; D;
                     0; (2*res)/6; (4*res)/6; res; D;
                     0; (2*res)/6; (4*res)/6; res; D;];
    y(nc+1:nc+25) = [0; 0; 0; 0; 0; 
                     (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6;
                     (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6;
                     res; res; res; res; res; 
                     D; D; D; D; D];
    z(nc+1:nc+25) = z(nc) + (D/4)*ones(25,1);

    % layer 3 ---> 65 nodes
    x(nc+26:nc+90) = [0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D; 
                      0; (2*res)/6; (4*res)/6; res; D; 
                      0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
                      0; (2*res)/6; (4*res)/6; res; D;
                      0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
                      0; (2*res)/6; (4*res)/6; res; D;
                      0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D;
                      0; (2*res)/6; (4*res)/6; res; D;
                      0; res/6; (2*res)/6; (3*res)/6; (4*res)/6; (5*res)/6; res; res+(D-res)/2; D]; 
    y(nc+26:nc+90) = [0; 0; 0; 0; 0; 0; 0; 0; 0;
                      res/6; res/6; res/6; res/6; res/6;
                      (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6; (2*res)/6;
                      (3*res)/6; (3*res)/6; (3*res)/6; (3*res)/6; (3*res)/6;
                      (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6; (4*res)/6;
                      (5*res)/6; (5*res)/6; (5*res)/6; (5*res)/6; (5*res)/6;
                      res; res; res; res; res; res; res; res; res; 
                      res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; 
                      D; D; D; D; D; D; D; D; D]; 
    z(nc+26:nc+90) = z(nc) + (D/2)*ones(65,1); 

    %%% create 16 elements with solid128 
    for ne=1:16
        if ne==1 %muscle
            eI=nc-65+3; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2; 
            eQ=eI+8; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+8; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+64; eZ=eY+5; eA=eZ-1; eB=eY-1; 
        
        elseif ne==2 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+7; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+7; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+63; eZ=eY+5; eA=eZ-1; eB=eY-1; 

        elseif ne==3 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+62; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==4 %ECM
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+5; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+61; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==5 %muscle
            eI=eI+8; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2; 
            eQ=eI+8; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+8; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+55; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==6 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+7; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+7; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+54; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==7 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+53; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==8 %ECM
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+5; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+52; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==9 %muscle
            eI=eI+8; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2; 
            eQ=eI+8; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+8; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+46; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==10 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+7; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+7; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+45; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==11 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+44; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==12 %ECM
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+5; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+43; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==13 %muscle
            eI=eI+8; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+8; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+8; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+37; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==14 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+7; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+7; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+36; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==15 %muscle
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+35; eZ=eY+5; eA=eZ-1; eB=eY-1;

        elseif ne==16 %ECM
            eI=eI+2; eJ=eI+14; eK=eJ-2; eL=eI-2; 
            eM=eI+90; eN=eM+14; eO=eN-2; eP=eM-2;
            eQ=eI+5; eR=eJ-1; eS=eQ-1; eT=eI-1; 
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1; 
            eY=eI+34; eZ=eY+5; eA=eZ-1; eB=eY-1;
        end
        
        %%% make element nodes into strings
        eIc=sprintf('%.6d',eI); eJc=sprintf('%.6d',eJ); eKc=sprintf('%.6d',eK); eLc = sprintf('%.6d',eL); 
        eMc=sprintf('%.6d',eM); eNc=sprintf('%.6d',eN); eOc=sprintf('%.6d',eO); ePc=sprintf('%.6d',eP); 
        eQc=sprintf('%.6d',eQ); eRc=sprintf('%.6d',eR); eSc=sprintf('%.6d',eS); eTc = sprintf('%.6d',eT); 
        eUc=sprintf('%.6d',eU); eVc=sprintf('%.6d',eV); eWc=sprintf('%.6d',eW); eXc=sprintf('%.6d',eX); 
        eYc=sprintf('%.6d',eY); eZc=sprintf('%.6d',eZ); eAc=sprintf('%.6d',eA); eBc = sprintf('%.6d',eB); 

    
        %figure(1),plot3(x,y,z, ".")   
 
    %%% put element node strings as elines for the txt file
    % ecount 1 for material 1 ----> muscle elements
    if ne==1||ne==2||ne==3||ne==5||ne==6||ne==7||ne==9||ne==10||ne==11
        ecount1 = ecount1+1;
        eline1(ecount1,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore1A(ecount1,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore1B(ecount1,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];

    % ecount 2 for material 2 ----> ECM elements  
    elseif ne==4||ne==8||ne==12||ne==13||ne==14||ne==15||ne==16
        ecount2 = ecount2+1;
        eline2(ecount2,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore2A(ecount2,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore2B(ecount2,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];

    end

    end

    %%% couple into the z-axis, starting at first node of layer2 and ending at last node of layer3
    for n=1:90
        nc=nc+1;
        xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
        ns=sprintf('%.6d',nc); 
        nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];

        if n==1 % corner node 65 of layer 2
            cnmc=cnmc+1;
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+4); 
            c3s=sprintf('%.6d',nc+20); 
            c4s=sprintf('%.6d',nc+24); 
            cxcline(cnmc,:) = ['cp,',ns, ',UX,',c1s,',',c2s,',',c3s,',',c4s]; 
            cycline(cnmc,:) = ['cp,',ns, ',UY,',c1s,',',c2s,',',c3s,',',c4s]; 
            czcline(cnmc,:) = ['cp,',ns, ',UZ,',c1s,',',c2s,',',c3s,',',c4s];

        elseif n>1 && n<5 % nodes btwn 66 and 70 on second layer
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+20); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

        elseif n==6 || n==11 || n==16 % side nodes
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+4); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

        elseif n==26 % corner node 91 of layer 3
            cnmc=cnmc+1;
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+8); 
            c3s=sprintf('%.6d',nc+56); 
            c4s=sprintf('%.6d',nc+64); 
            cxcline(cnmc,:) = ['cp,',ns, ',UX,',c1s,',',c2s,',',c3s,',',c4s]; 
            cycline(cnmc,:) = ['cp,',ns, ',UY,',c1s,',',c2s,',',c3s,',',c4s]; 
            czcline(cnmc,:) = ['cp,',ns, ',UZ,',c1s,',',c2s,',',c3s,',',c4s];

        elseif n>26 && n<34
            cnm=cnm+1;
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+56); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s];

        elseif n==35 || n==49 || n==63 || n==77
            cnm=cnm+1;
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+4); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s];

        elseif n==40 || n==54 || n==68
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+8); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s];
     
        end
    end
end

save outy y; save outx x; save outz z;
%%% create a file to use for preprocess 
fileID = fopen('preprocess 4x4%.txt','w');

for n=1:length(nline(:,1))
    fprintf(fileID,'%s\r\n',nline(n,:));
end

for n=1:length(eline1(:,1))
    fprintf(fileID,'%s\r\n',eline1(n,:));
    fprintf(fileID,'%s\r\n',emore1A(n,:));
    fprintf(fileID,'%s\r\n',emore1B(n,:));
end

fprintf(fileID,'%s\r\n','mat,2');
for n=1:length(eline2(:,1))
    fprintf(fileID,'%s\r\n',eline2(n,:));
    fprintf(fileID,'%s\r\n',emore2A(n,:));
    fprintf(fileID,'%s\r\n',emore2B(n,:));
end

for n=1:length(cxcline(:,1))
    fprintf(fileID,'%s\r\n',cxcline(n,:));
end
for n=1:length(cycline(:,1))
    fprintf(fileID,'%s\r\n',cycline(n,:));
end
for n=1:length(czcline(:,1))
    fprintf(fileID,'%s\r\n',czcline(n,:));
end
for n=1:length(cxline(:,1))
    fprintf(fileID,'%s\r\n',cxline(n,:));
end
for n=1:length(cyline(:,1))
    fprintf(fileID,'%s\r\n',cyline(n,:));
end
for n=1:length(czline(:,1))
    fprintf(fileID,'%s\r\n',czline(n,:));
end

% % % % fprintf(fileID,'%s\r\n','type,2');
% % % % fprintf(fileID,'%s\r\n','real,2');
% % % % for n=1:length(eline2(:,1));fprintf(fileID,'%s\r\n',eline2(n,:));end;
%3 for n=1:length(dxline(:,1));fprintf(fileID,'%s\r\n',dxline(n,:));end;
% for n=1:length(dyline(:,1));fprintf(fileID,'%s\r\n',dyline(n,:));end;
% for n=1:length(dYline(:,1));fprintf(fileID,'%s\r\n',dYline(n,:));end;
% for n=1:length(dYline(:,1));fprintf(fileID,'%s\r\n',dYlineoff(n,:));end;
fclose(fileID);
%}




%{ 
add this to the ansys text 
ESEL, S, ELEM, , 3600, 3605  !end of layer 225 and start of 226
NSLE, S                      !attached nodes
EPLOT                        
%}