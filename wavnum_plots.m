%%% Wavenumber Plots for Finite Element Mesh (2x2, 3x3, 4x4) 
%%% Anna Jung

% musclewn = theory wavenumbers with density rho=1000 (Muscle)
% ecown = theory wavenumbers with density rho=1070 (EcoFlex 30 Phantom)

freq = [50, 100, 200, 500, 600, 1000, 2000, 5000];

%%% plot Re(k) - wavenumber

% 0% strain
wavenum2_0 = [94.28, 181.3,342.03, 788.69, 930.71, 1478.5, 2763.5, 6276.7];
wavenum3_0 = [94.266, 181.28,342.01, 788.6, 930.59, 1478.1, 2761.7, 6260.5];
wavenum4_0 = [93.72, 171.22, 340.4, 785.52, 927.11, 1473.3, 2755.2, 6261.4];

musclewn_0 = [94.7634, 179.78, 339.82, 784.37, 925.79, 1471.4, 2752.3, 6273.4];
ecown_0 = [43.268, 83.442, 160.39, 378.56, 448.79, 722.1, 1373, 3195.5]; 

% 5% strain 
wavenum2_5 = [86.10, 166.13, 313.67, 724.17, 854.72, 1357.8, 2538.5, 5809.9];
wavenum3_5 = [85.834, 166.05, 313.47, 723.67, 854.1, 1356.6, 2533.2, 5751.6];
wavenum4_5 = [86.09, 166.24, 313.66, 724.23, 854.84, 1358.7, 2541.5, 5784.2];

musclewn_5 = [89.1273, 170.13, 323.49, 752.16, 888.99, 1418.2, 2665.2, 6108.3];
ecown_5 = [42.107, 81.361, 156.7, 370.8, 439.81, 708.66, 1349.9, 3149.1];

% 10% strain
wavenum2_10 = [80.46, 155.57, 293.69, 678.25, 800.59, 1272.3, 2378.1, 5442.4];
wavenum3_10 = [80.025, 155.21, 293.01, 676.62, 798.61, 1268.7, 2364.2, 5427.9];
wavenum4_10 = [80.74, 155.65, 293.65, 678.16, 800.51, 1272.6, 2381, 5417.3]; 

musclewn_10 = [84.3569, 161.82, 309.19, 723.37, 855.99, 1369.9, 2585.2, 5954.4];
ecown_10 = [41.033, 79.424, 153.24, 363.48, 431.33, 695.9, 1328, 3104.6];


hold on
plot(freq, wavenum2_10, 'g'), plot(freq, wavenum3_10, 'b'), plot(freq, wavenum4_10, 'r'), plot(freq, ecown_10, 'm')
%title('0% Prestrain')
%title('5% Prestrain')
title('10% Prestrain')
%legend('2x2 model', '3x3 model', '4x4 model', 'Theoretical model (muscle)')
legend('2x2 model', '3x3 model', '4x4 model', 'Theoretical model (EcoFlex 30)')
xlabel('Frequencies (Hz)'), ylabel('Wavenumber ($\mu m^{-1}$)', 'Interpreter','latex')

% ----------------------------------------------------------------

%%% plot error difference 
%{
for i=1:length(freq)
    wn_e(i) = abs(wavenum3(i) - wavenum2(i));
    wavenum2_e(i) = abs(th1070(i) - wavenum2(i)); 
    wavenum3_e(i) = abs(th1070(i) - wavenum3(i));
    wavenum4_e(i) = abs(th1070(i) - wavenum4(i));
end

subplot(1, 3, 1); plot(freq, wn_e, 'm'), title('Error of 2x2 and 3x3 Wavenumbers'), xlabel('Frequencies (Hz)'), ylabel('$|Re(k_{3x3}) - Re(k_{2x2})|$', 'Interpreter','latex')
subplot(1, 3, 2); plot(freq, wavenum2_e, 'r'), title('Error of 2x2 and Theory Wavenumbers')
subplot(1, 3, 3); plot(freq, wavenum3_e, 'b'), title('Error of 3x3 and Theory Wavenumbers')
%}

%%% Find % Differences for 2x2, 3x3, 4x4 for each prestrain
% change out musclewn for Muscle and ecown for EcoFlex 
diff2_0 = (abs(wavenum2_0 - ecown_0) ./ ecown_0) * 100;
diff3_0 = (abs(wavenum3_0 - ecown_0) ./ ecown_0) * 100;
diff4_0 = (abs(wavenum4_0 - ecown_0) ./ ecown_0) * 100;
diff23_0 = (abs(wavenum3_0 - wavenum2_0) ./ wavenum3_0) * 100;  % difference btwn 2x2 & 3x3 model for 0% strain
diff34_0 = (abs(wavenum4_0 - wavenum3_0) ./ wavenum4_0) * 100;  % difference btwn 3x3 & 4x4 model for 0% strain

diff2_5 = (abs(wavenum2_5 - ecown_5) ./ ecown_5) * 100;
diff3_5 = (abs(wavenum3_5 - ecown_5) ./ ecown_5) * 100;
diff4_5 = (abs(wavenum4_5 - ecown_5) ./ ecown_5) * 100;
diff23_5 = (abs(wavenum3_5 - wavenum2_5) ./ wavenum3_5) * 100;  % difference btwn 2x2 & 3x3 model for 5% strain
diff34_5 = (abs(wavenum4_5 - wavenum3_5) ./ wavenum4_5) * 100;  % difference btwn 3x3 & 4x4 model for 5% strain

diff2_10 = (abs(wavenum2_10 - ecown_10) ./ ecown_10) * 100;
diff3_10 = (abs(wavenum3_10 - ecown_10) ./ ecown_10) * 100;
diff4_10 = (abs(wavenum4_10 - ecown_10) ./ ecown_10) * 100;
diff23_10 = (abs(wavenum3_10 - wavenum2_10) ./ wavenum3_10) * 100; % difference btwn 2x2 & 3x3 model for 10% strain
diff34_10 = (abs(wavenum4_10 - wavenum3_10) ./ wavenum4_10) * 100;  % difference btwn 3x3 & 4x4 model for 10% strain


%%% Plot % Error Differences of 2x2, 3x3, 4x4 vs Theory (rho=1000)
figure(1);
subplot(1,3,1); hold on 
plot(freq, diff2_0, 'b'); plot(freq, diff3_0, 'g'); plot(freq, diff4_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('Simulation vs Theory Wavenumbers with 0% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

subplot(1,3,2); hold on 
plot(freq, diff2_5, 'b'); plot(freq, diff3_5, 'g'); plot(freq, diff4_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('Simulation vs Theory Wavenumbers with 5% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

subplot(1,3,3); hold on 
plot(freq, diff2_10, 'b'); plot(freq, diff3_10, 'g'); plot(freq, diff4_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('Simulation vs Theory Wavenumbers with 10% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

%%% Plot % Error Differences between 2x2 and 3x3 Model
figure(2); 
subplot(1, 3, 1); hold on 
plot(freq, diff23_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 3x3 vs 2x2 Wavenumbers with 0% Prestrain');
hold off

subplot(1, 3, 2); hold on 
plot(freq, diff23_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error 3x3 vs 2x2 Wavenumbers with 5% Prestrain');
hold off

subplot(1, 3, 3); hold on 
plot(freq, diff23_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error 3x3 vs 2x2 Wavenumbers with 10% Prestrain');
hold off

%%% Plot % Error Differences between 3x3 and 4x4 Model
figure(3); 
subplot(1, 3, 1); hold on 
plot(freq, diff34_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Wavenumbers with 0% Prestrain');
hold off

subplot(1, 3, 2); hold on 
plot(freq, diff34_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Wavenumbers with 5% Prestrain');
hold off

subplot(1, 3, 3); hold on 
plot(freq, diff34_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Wavenumbers with 10% Prestrain');
hold off

% -------------------------------------------------------------------
% -------------------------------------------------------------------

%%% plot Im(k) - dampening 

% muscled = theory dampening with density rho=1000 (Muscle)
% ecod = theory dampening with density rho=1070 (EcoFlex 30 Phantom)

% 0% strain 
damp2_0 = [-12.04, -22.52, -45.10, -111.6, -133.39, -219.18, -426.77, -1001.9];
damp3_0 = [-11.987, -22.539, -45.104, -111.62, -133.41, -219.24, -426.82, -999.01];
damp4_0 = [-12.02, -20.45, -44.45, -110.22, -131.79, -216.76, -422.54, -995.04];
 
ecod_0 = [- 3.3782, -7.1104, -14.832, -38.66, -46.69, -78.96, -159.82, -400.45]; % EcoFlex
muscled_0 = [-10.7551, -21.884, -44.065, -109.47, -130.93, -215.53, -420.75, -1006.6]; % Muscle


% 5% strain 
damp2_5 = [-11.11, -20.20, -40.49, -100.66, -120.41, -198.5, -396.05, -925.15];
damp3_5 = [-11.326, -20.185, -40.466, -100.6, -120.34, -198.31, -393.53, -922.88];
damp4_5 = [-11.77, -20.07, -40.49, -100.69, -120.46, -198.42, -388.47, -918.77];

ecod_5 = [-3.1112, -6.5847, -13.813, -36.275, -43.874, -74.504, -151.62, -382.54]; % EcoFlex
muscled_5 = [- 8.8910, -18.424, -37.76, -95.893, -115.18, -191.75, -379.7, -923.96]; % Muscle

% 10% strain 
damp2_10 = [-10.71, -18.77, -37.78, -94.04, -112.52, -185.27, -363.16, -875.87];
damp3_10 = [-10.643, -18.814, -37.695, -93.8, -112.22, -184.78, -366.07, -910.39];
damp4_10 = [-11.5, -18.59, -37.78, -94.04, -112.53, -185.43, -362.26, -857.65];

ecod_10 = [-2.8774, -6.1205, -12.905, -34.123, -41.328, -70.446, -144.1, -365.9]; % EcoFlex
muscled_10 = [-7.5036, -15.778, -32.805, -84.86, -102.29, -171.95, -344.77, -851.74]; % Muscle

hold on
plot(freq, damp2_10, 'g'), plot(freq, damp3_10, 'b'), plot(freq, damp4_10, 'r'), plot(freq, ecod_10, 'm')
%title('Simulation vs Theoretical Dampening with 0% Prestrain')
%title('Simulation vs Theoretical Dampening with 5% Prestrain')
title('Simulation vs Theoretical Dampening with 10% Prestrain')
%legend('2x2 model', '3x3 model', '4x4 model', 'Theoretical model (muscle)')
legend('2x2 model', '3x3 model', '4x4 model', 'Theoretical model (EcoFlex 30)')
xlabel('Frequencies (Hz)'), ylabel('Dampening ($\mu m^{-1}$)', 'Interpreter','latex')

% ----------------------------------------------------------------

%%% Find % Error Differences for 2x2, 3x3, 4x4 Dampening for each prestrain
dampdiff2_0 = (abs(damp2_0 - ecod_0) ./ abs(ecod_0)) * 100;
dampdiff3_0 = (abs(damp3_0 - ecod_0) ./ abs(ecod_0)) * 100;
dampdiff4_0 = (abs(damp4_0 - ecod_0) ./ abs(ecod_0)) * 100;
dampdiff23_0 = (abs(damp3_0 - damp2_0) ./ abs(damp3_0)) * 100;  % difference btwn 2x2 & 3x3 model for 0% strain
dampdiff34_0 = (abs(damp4_0 - damp3_0) ./ abs(damp4_0)) * 100;  % difference btwn 3x3 & 4x4 model for 0% strain

dampdiff2_5 = (abs(damp2_5 - ecod_5) ./ abs(ecod_5)) * 100;
dampdiff3_5 = (abs(damp3_5 - ecod_5) ./ abs(ecod_5)) * 100;
dampdiff4_5 = (abs(damp4_5 - ecod_5) ./ abs(ecod_5)) * 100;
dampdiff23_5 = (abs(damp3_5 - damp2_5) ./ abs(damp3_5)) * 100;  % difference btwn 2x2 & 3x3 model for 5% strain
dampdiff34_5 = (abs(damp4_5 - damp3_5) ./ abs(damp4_5)) * 100;  % difference btwn 3x3 & 4x4 model for 5% strain

dampdiff2_10 = (abs(damp2_10 - ecod_10) ./ abs(ecod_10)) * 100;
dampdiff3_10 = (abs(damp3_10 - ecod_10) ./ abs(ecod_10)) * 100;
dampdiff4_10 = (abs(damp4_10 - ecod_10) ./ abs(ecod_10)) * 100;
dampdiff23_10 = (abs(damp3_10 - damp2_10) ./ abs(damp3_10)) * 100; % difference btwn 2x2 & 3x3 model for 10% strain
dampdiff34_10 = (abs(damp4_10 - damp3_10) ./ abs(damp4_10)) * 100;  % difference btwn 3x3 & 4x4 model for 10% strain

%%% Plot % Error Differences of 2x2, 3x3, 4x4 vs Theory (rho=1070)
figure(1);
subplot(1,3,1); hold on 
plot(freq, dampdiff2_0, 'b'); plot(freq, dampdiff3_0, 'g'); plot(freq, dampdiff4_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('% Error Simulation vs Theory Dampening with 0% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

subplot(1,3,2); hold on 
plot(freq, dampdiff2_5, 'b'); plot(freq, dampdiff3_5, 'g'); plot(freq, dampdiff4_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('% Error Simulation vs Theory Dampening with 5% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

subplot(1,3,3); hold on 
plot(freq, dampdiff2_10, 'b'); plot(freq, dampdiff3_10, 'g'); plot(freq, dampdiff4_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)');
title('% Error Simulation vs Theory Dampening with 10% Prestrain');
legend('2x2 vs Theory', '3x3 vs Theory', '4x4 vs Theory');
hold off

%%% Plot % Error Differences between 2x2 and 3x3 Model
figure(2); 
subplot(1, 3, 1); hold on 
plot(freq, dampdiff23_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 3x3 vs 2x2 Dampening with 0% Prestrain');
hold off

subplot(1, 3, 2); hold on 
plot(freq, dampdiff23_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error 3x3 vs 2x2 Dampening with 5% Prestrain');
hold off

subplot(1, 3, 3); hold on 
plot(freq, diff23_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error 3x3 vs 2x2 Dampening with 10% Prestrain');
hold off

%%% Plot % Er
% Error Differences between 3x3 and 4x4 Model
figure(3); 
subplot(1, 3, 1); hold on 
plot(freq, diff34_0, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Dampening with 0% Prestrain');
hold off

subplot(1, 3, 2); hold on 
plot(freq, diff34_5, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Dampening with 5% Prestrain');
hold off

subplot(1, 3, 3); hold on 
plot(freq, diff34_10, 'r')
xlabel('Frequencies (Hz)'), ylabel('Percent Difference (%)'); title('Error of 4x4 vs 3x3 Dampening with 10% Prestrain');
hold off
