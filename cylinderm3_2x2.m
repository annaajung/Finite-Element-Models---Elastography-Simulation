% 2x2 auto mesh generation

clear all; close all;
% iteration starts at 0
nc = 0; ecount1 = 0; ecount2 = 0; dxcount=0; dYcount=0; dycount=0; outxline=0; outyline=0; outplane=0;
% typical muscle fiber diameter - 20 - 100 micron. ... go with 100 micron w/ ECM
%
D = 500e-6; % diameter?
Vf = 0.9; % volume fraction
res = sqrt(Vf)*D; %fiber 
xpt = [0 res/2 res res+(D-res)/2 D]; 
ypt = xpt;
Nz = 400; % iteration pts going out of screen (z dir)
%%% Nz = 10; %test 
cnm=0; cnmc=0;

%define 21 nodes
% 0 to res => fiber boundaries & res to D => ecm matrix
y = [0; 0; 0; 0; 0; 
    res/2; res/2; res/2; 
    res; res ;res; res; res; 
    res+(D-res)/2; res+(D-res)/2; res+(D-res)/2; 
    D; D; D; D; D];
x = [0; res/2; res; res+(D-res)/2; D; 
    0; res; D; 
    0; res/2; res; res+(D-res)/2; D; 
    0; res; D; 
    0; res/2; res; res+(D-res)/2; D];
z = zeros(21,1);

for n=1:21
    % next iteration
    nc=nc+1; 
    %%%% test
    fprintf('%d', nc); fprintf('\n');
    %%%%
    xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
    ns=sprintf('%.6d',nc); 
    %define nodes
    % (n, node count, x, y, z)
    nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];

    %periodic boundary conditions - coupling
    % displacement of node ns has coupled displacement with nodes c1s,
    % c2s, c3s, c4s in the x, y, z directionsso 
    % cnmc is corners 
   % cnm is the two pairing nodes across x or y plane
    if n==1 
        % first node couples all four corners of front of mesh
        cnmc=cnmc+1; 
        c1s=sprintf('%.6d',1); 
        c2s=sprintf('%.6d',5); 
        c3s=sprintf('%.6d',17); 
        c4s=sprintf('%.6d',21); 
        cxcline(cnmc,:) = ['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s]; 
        cycline(cnmc,:) = ['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s]; 
        czcline(cnmc,:) = ['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s]; 
    end
    if n>1 & n<5 
        cnm=cnm+1; 
        c1s=sprintf('%.6d',n); 
        c2s=sprintf('%.6d',n+16); 
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
    end
    if n==6|n==14 
       cnm=cnm+1;
       c1s=sprintf('%.6d',n); 
       c2s=sprintf('%.6d',n+2);             
       cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
       cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
       czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s];  
    end

    if n==9 
        cnm=cnm+1; 
        c1s=sprintf('%.6d',n); 
        c2s=sprintf('%.6d',n+4); 
        cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; 
        cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; 
        czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
    end
end      

    % going into the z-dir
    %first layer explicitly defined (nodes 1-21)
for nzcount = 1:Nz
    %second layer is starting point, moving forward for YZAB points is
    %equivalent to adding 9 to each associated node
    x(nc+1:nc+9) = [0;res;D;
                    0;res;D;
                    0;res;D];
    % third layer is MNOP points, moving forward is adding 20 nodes
    x(nc+10:nc+30) = [0;res/2;res;res+(D-res)/2;D;
                      0;res;D;
                      0;res/2;res;res+(D-res)/2;D;
                      0;res;D;
                      0;res/2;res;res+(D-res)/2;D];
    
    y(nc+1:nc+9) = [0;0;0;
                    res;res;res;
                    D;D;D];
    y(nc+10:nc+30) = [0;0;0;0;0;
                      res/2;res/2;res/2;
                      res;res;res;res;res;
                      res+(D-res)/2;res+(D-res)/2;res+(D-res)/2;
                      D;D;D;D;D];

    z(nc+1:nc+9) = z(nc)+D/4*ones(9,1); 
     z(nc+10:nc+30)=z(nc)+D/2*ones(21,1);

    % defining the 4 elements 
    for ne=1:4

        if ne==1
            eI=nc-21+3; eJ=eI+8; eK=eJ-2; eL=eI-2; eM=eI+30; eN=eM+8; eO=eN-2; eP=eM-2; % corner nodes of solid
            eQ=eI+4; eR=eJ-1; eS=eQ-1; eT=eI-1; eU=eM+4; eV=eN-1; eW=eU-1; eX=eM-1;   % midpt nodes on top-bottom of solid
            eY=eI+20; eZ=eY+3; eA=eZ-1; eB=eY-1; % midpt nodes on sides of solid

        elseif ne==2
            eI=eI+2; eJ=eI+8; eK=eJ-2; eL=eI-2; eM=eI+30; eN=eM+8; eO=eN-2; eP=eM-2;
            eQ=eI+3; eR=eJ-1; eS=eQ-1; eT=eI-1; eU=eM+3; eV=eN-1; eW=eU-1; eX=eM-1;
            eY=eI+19; eZ=eY+3; eA=eZ-1; eB=eY-1;

        elseif ne==3
            eI=eI+6; eJ=eI+8; eK=eJ-2; eL=eI-2; eM=eI+30; eN=eM+8; eO=eN-2; eP=eM-2;
            eQ=eI+4; eR=eJ-1; eS=eQ-1; eT=eI-1; eU=eM+4; eV=eN-1; eW=eU-1; eX=eM-1;
            eY=eI+15; eZ=eY+3; eA=eZ-1; eB=eY-1;

        else
            eI=eI+2; eJ=eI+8; eK=eJ-2; eL=eI-2; eM=eI+30; eN=eM+8; eO=eN-2; eP=eM-2;
            eQ=eI+3; eR=eJ-1; eS=eQ-1; eT=eI-1; eU=eM+3; eV=eN-1; eW=eU-1; eX=eM-1;
            eY=eI+14; eZ=eY+3; eA=eZ-1; eB=eY-1;
        end
    eIc=sprintf('%.6d',eI);eJc=sprintf('%.6d',eJ);eKc=sprintf('%.6d',eK);eLc = sprintf('%.6d',eL); 
    eMc=sprintf('%.6d',eM);eNc=sprintf('%.6d',eN);eOc=sprintf('%.6d',eO);ePc=sprintf('%.6d',eP); 
    eQc=sprintf('%.6d',eQ);eRc=sprintf('%.6d',eR);eSc=sprintf('%.6d',eS);eTc = sprintf('%.6d',eT); 
    eUc=sprintf('%.6d',eU);eVc=sprintf('%.6d',eV);eWc=sprintf('%.6d',eW);eXc=sprintf('%.6d',eX); 
    eYc=sprintf('%.6d',eY);eZc=sprintf('%.6d',eZ);eAc=sprintf('%.6d',eA);eBc = sprintf('%.6d',eB); 

    if ne==1 %(fix(ne/2)~=ne/2) && (fix(nzcount/2)==nzcount/2);
        ecount1 = ecount1+1;
        eline1(ecount1,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore1A(ecount1,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore1B(ecount1,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];
    else
        ecount2 = ecount2+1;
        eline2(ecount2,:) = ['e,',eIc,',',eJc,',',eKc,',',eLc,',',eMc,',',eNc,',',eOc,',',ePc];
        emore2A(ecount2,:) = ['emore,',eQc,',',eRc,',',eSc,',',eTc,',',eUc,',',eVc,',',eWc,',',eXc];
        emore2B(ecount2,:) = ['emore,',eYc,',',eZc,',',eAc,',',eBc];
    end

    end

    fprintf('start of layer 2 nc \n')
    for n=1:30 %from start of layer 2 to end of layer 3
        nc=nc+1; 
        %%%% test
        fprintf('%d', nc); fprintf('\n');

        xs=sprintf('%e',x(nc)); ys=sprintf('%e',y(nc)); zs=sprintf('%e',z(nc));
        ns=sprintf('%.6d',nc); 
        nline(nc,:) = ['n,',ns,',',xs,',',ys,',',zs];

        if n==1 
            cnmc=cnmc+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+2); c3s=sprintf('%.6d',nc+6); c4s=sprintf('%.6d',nc+8); 
            cxcline(cnmc,:) = ['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s]; cycline(cnmc,:) = ['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s]; czcline(cnmc,:) = ['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s]; 
        end
        if n==2 
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+6); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end 
        if n==4 
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+2); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end 
        if n==10 
            cnmc=cnmc+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+4); c3s=sprintf('%.6d',nc+16); c4s=sprintf('%.6d',nc+20); 
            cxcline(cnmc,:) = ['cp,',ns,',UX,',c1s,',',c2s,',',c3s,',',c4s]; cycline(cnmc,:) = ['cp,',ns,',UY,',c1s,',',c2s,',',c3s,',',c4s]; czcline(cnmc,:) = ['cp,',ns,',UZ,',c1s,',',c2s,',',c3s,',',c4s]; 
        end
        if n>10 && n<14 
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+16); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end 
        if n==15||n==23 
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+2); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end 
        if n==18 
            cnm=cnm+1; 
            c1s=sprintf('%.6d',nc); c2s=sprintf('%.6d',nc+4); 
            cxline(cnm,:) = ['cp,',ns,',UX,',c1s,',',c2s]; cyline(cnm,:) = ['cp,',ns,',UY,',c1s,',',c2s]; czline(cnm,:) = ['cp,',ns,',UZ,',c1s,',',c2s]; 
        end 
    end       
end
% %%%%%%%%%%%
% figure(1),plot3(x,y,z,'.'); axis equal;
% save nouter nouter; 
save outy y; save outx x; save outz z;
% % % % %%%%%%%%%%%
%create a file to use for preprocess 
fileID = fopen('vf_90%.txt','w');
for n=1:length(nline(:,1));fprintf(fileID,'%s\r\n',nline(n,:));end;
for n=1:length(eline1(:,1));
    fprintf(fileID,'%s\r\n',eline1(n,:));
    fprintf(fileID,'%s\r\n',emore1A(n,:));
    fprintf(fileID,'%s\r\n',emore1B(n,:));
end;

fprintf(fileID,'%s\r\n','mat,2');
for n=1:length(eline2(:,1));
    fprintf(fileID,'%s\r\n',eline2(n,:));
    fprintf(fileID,'%s\r\n',emore2A(n,:));
    fprintf(fileID,'%s\r\n',emore2B(n,:));
end;

for n=1:length(cxcline(:,1));fprintf(fileID,'%s\r\n',cxcline(n,:));end;
for n=1:length(cycline(:,1));fprintf(fileID,'%s\r\n',cycline(n,:));end;
for n=1:length(czcline(:,1));fprintf(fileID,'%s\r\n',czcline(n,:));end;
for n=1:length(cxline(:,1));fprintf(fileID,'%s\r\n',cxline(n,:));end;
for n=1:length(cyline(:,1));fprintf(fileID,'%s\r\n',cyline(n,:));end;
for n=1:length(czline(:,1));fprintf(fileID,'%s\r\n',czline(n,:));end;
% % % % fprintf(fileID,'%s\r\n','type,2');
% % % % fprintf(fileID,'%s\r\n','real,2');
% % % % for n=1:length(eline2(:,1));fprintf(fileID,'%s\r\n',eline2(n,:));end;
%3 for n=1:length(dxline(:,1));fprintf(fileID,'%s\r\n',dxline(n,:));end;
% for n=1:length(dyline(:,1));fprintf(fileID,'%s\r\n',dyline(n,:));end;
% for n=1:length(dYline(:,1));fprintf(fileID,'%s\r\n',dYline(n,:));end;
% for n=1:length(dYline(:,1));fprintf(fileID,'%s\r\n',dYlineoff(n,:));end;
fclose(fileID);