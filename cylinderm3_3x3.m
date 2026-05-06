% 3x3 cylinder mesh model ---> 40 nodes 
% four elements fiber, five elements ECM

clear all; close all;

nc = 0; ecount1 = 0; ecount2 = 0; dxcount=0; dYcount=0; dycount=0; outxline=0; outyline=0; outplane=0;
% typical muscle fiber diameter - 20 - 100 micron. ... go with 100 micron w/ ECM

D = 500e-6; % diameter
Vf = 0.9; % volume fraction
res = sqrt(Vf)*D; %fiber 
xpt = [0 res/4 res/2 (3*res)/4 res res+(D-res)/2 D]; 
ypt = xpt;
Nz = 400; % iteration pts going out of screen (z dir)
%%%Nz = 10; % test
cnm=0; cnmc=0;

%%% define 40 nodes
x =[0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
    0; res/2; res; D; 
    0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
    0; res/2; res; D;
    0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
    0; res/2; res; D;
    0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D];
y =[0; 0; 0; 0; 0; 0; 0;
    res/4; res/4; res/4; res/4;
    res/2; res/2; res/2; res/2; res/2; res/2; res/2;
    3*res/4; 3*res/4;3*res/4;3*res/4;
    res; res; res; res; res; res; res;
    res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2;
    D; D; D; D; D; D; D];
z = zeros(40, 1);

%%% coupling
for n=1:40
    nc=nc+1; 

    %test
    %fprintf('%d', nc); fprintf('\n');
    %%%%

    xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
    ns=sprintf('%.6d',nc); 
    nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];
    
    % corners
    if n==1 
        cnmc = cnmc + 1;
        c1s = sprintf('%.6d', 1);
        c2s = sprintf('%.6d', 7);
        c3s = sprintf('%.6d', 34);
        c4s = sprintf('%.6d', 40);

        cxcline(cnmc,:)=['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s];
        cycline(cnmc,:)=['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s];
        czcline(cnmc,:)=['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s];

    elseif n>1 && n<7
        cnm = cnm+1;
        c1s = sprintf('%.6d', n);
        c2s = sprintf('%.6d', n+33);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

    elseif n==8 || n==19 || n==30
        cnm = cnm+1;
        c1s = sprintf('%.6d', n);
        c2s = sprintf('%.6d', n+3);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

    elseif n==12 || n==23 
        cnm = cnm+1;
        c1s = sprintf('%.6d', n);
        c2s = sprintf('%.6d', n+6);
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
    end 
end

for nzcount=1:Nz
    % second layer is starting point, ----> from node 1 to node 16 
    x(nc+1:nc+16) = [0; res/2; res; D;
                     0; res/2; res; D;
                     0; res/2; res; D;
                     0; res/2; res; D];

    y(nc+1:nc+16) = [0; 0; 0; 0;
                     res/2; res/2; res/2; res/2;
                     res; res; res; res; 
                     D; D; D; D];

    z(nc+1:nc+16) = z(nc) + D/4*ones(16,1);

    % third layer is next ---> from node 17  to node 56 
    x(nc+17:nc+56) = [0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
                      0; res/2; res; D; 
                      0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
                      0; res/2; res; D;
                      0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D;
                      0; res/2; res; D;
                      0; res/4; res/2; 3*res/4; res; res+(D-res)/2; D];


    y(nc+17:nc+56) = [0; 0; 0; 0; 0; 0; 0;
                     res/4; res/4; res/4; res/4;
                     res/2; res/2; res/2; res/2; res/2; res/2; res/2;
                     3*res/4; 3*res/4;3*res/4;3*res/4;
                     res; res; res; res; res; res; res;
                     res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; res+(D-res)/2;
                     D; D; D; D; D; D; D ];

    z(nc+17:nc+56) =  z(nc) + D/2*ones(40,1);

    for ne=1:9
        if ne==1 % muscle element
            eI=nc-40+3; eJ=eI+11; eK=eJ-2; eL=eI-2; %corner nodes of first layer
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2; %corner nodes of third layer
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; %midpt nodes of first layer
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1; %midpt nodes of third layer
            eY=eI+39; eZ=eY+4; eA=eZ-1; eB=eY-1; %side nodes of second layer
           
        elseif ne==2 % muscle element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2;
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+5; eR=eJ-1; eS=eQ-1; eT=eI-1;
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1;
            eY=eI+38; eZ=eY+4; eA=eZ-1; eB=eY-1; 
        
        elseif ne==3 % ECM element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2;
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+4; eR=eJ-1; eS=eQ-1; eT=eI-1;
            eU=eM+4; eV=eN-1; eW=eU-1; eX=eM-1;
            eY=eI+37; eZ=eY+4; eA=eZ-1; eB=eY-1;
            
        elseif ne==4 % muscle element 
            eI=eI+7; eJ=eI+11; eK=eJ-2; eL=eI-2; 
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1;  % similar to ne==1
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==1
            eY=eI+32; eZ=eY+4; eA=eZ-1; eB=eY-1; % from eI+39 to eI+32 => down by 7
            
        elseif ne==5 % muscle element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2; % similar to ne==2
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+5;  eR=eJ-1; eS=eQ-1; eT=eI-1; % similar to ne==2
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==2
            eY=eI+31; eZ=eY+4; eA=eZ-1; eB=eY-1; 
        
        elseif ne==6 % ECM element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2; % similar to ne==3
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+4; eR=eJ-1; eS=eQ-1; eT=eI-1;  % similar to ne==3
            eU=eM+4; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==3
            eY=eI+30; eZ=eY+4; eA=eZ-1; eB=eY-1;
            
        elseif ne==7 % ECM element
            eI=eI+7; eJ=eI+11; eK=eJ-2; eL=eI-2; 
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+6; eR=eJ-1; eS=eQ-1; eT=eI-1; % similar to ne==1,4
            eU=eM+6; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==1,4
            eY=eI+25; eZ=eY+4; eA=eZ-1; eB=eY-1; % from eI+32 to eI+25 => down by 7
           
        elseif ne==8 % ECM element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2;
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+5;  eR=eJ-1; eS=eQ-1; eT=eI-1; % similar to ne==2,5
            eU=eM+5; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==2,5
            eY=eI+24; eZ=eY+4; eA=eZ-1; eB=eY-1;
          
        elseif ne==9 % ECM element
            eI=eI+2; eJ=eI+11; eK=eJ-2; eL=eI-2;
            eM=eI+56; eN=eM+11; eO=eN-2; eP=eM-2;
            eQ=eI+4; eR=eJ-1; eS=eQ-1; eT=eI-1;  % similar to ne==3,6
            eU=eM+4; eV=eN-1; eW=eU-1; eX=eM-1;  % similar to ne==3,6
            eY=eI+23; eZ=eY+4; eA=eZ-1; eB=eY-1;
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
    if ne==1 || ne==2 || ne==4 || ne==5
        ecount1 = ecount1+1;
        eline1(ecount1,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore1A(ecount1,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore1B(ecount1,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];

    % ecount 2 for material 2 ----> ECM elements   
    elseif ne==3 ||ne==6||ne==7||ne==8||ne==9
        ecount2 = ecount2+1;
        eline2(ecount2,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore2A(ecount2,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore2B(ecount2,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];
    end

    end

    %%%% fprintf('start of layer nc \n') %test
    for n=1:56 %from start of layer 2 to end of layer 3
        nc=nc+1; 

        %test
        %fprintf('%d', nc); fprintf('\n');
        %%%%

        xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
        ns=sprintf('%.6d',nc); 
        nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];

        if n==1 % couple corners starting at left bottom corner node of layer 2 (node41)
            cnmc=cnmc+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+3); 
            c3s=sprintf('%.6d',nc+12); 
            c4s=sprintf('%.6d',nc+15); 
            cxcline(cnmc,:) = ['cp,',ns, ',UX,',c1s,',',c2s,',',c3s,',',c4s]; 
            cycline(cnmc,:) = ['cp,',ns, ',UY,',c1s,',',c2s,',',c3s,',',c4s]; 
            czcline(cnmc,:) = ['cp,',ns, ',UZ,',c1s,',',c2s,',',c3s,',',c4s];
        
        elseif n==2 || n==3 %mid bottom nodes coupled w mid top nodes on layer 2
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+12); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

        elseif n==5 || n==9 %mid left side nodes coupled w mid right nodes on layer 2
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+3); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s];

        elseif n==17 % couple corners starting at left bottom corner node of layer 3 (node57)
            cnmc=cnmc+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+6); 
            c3s=sprintf('%.6d',nc+33); 
            c4s=sprintf('%.6d',nc+39); 
            cxcline(cnmc,:) = ['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s]; 
            cycline(cnmc,:) = ['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s]; 
            czcline(cnmc,:) = ['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s];

        elseif n>17 && n<23 % coupling all bottom middle nodes of layer 3 with top middle nodes
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+33); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

        elseif n==24 || n==35 || n==46
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+3); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 

        elseif n==28 || n==39
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); 
            c2s=sprintf('%.6d',nc+6); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
            cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
            czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end
    end 
end 

save outy y; save outx x; save outz z;
%%% create a file to use for preprocess 
fileID = fopen('preprocess_3x3%.txt','w');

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