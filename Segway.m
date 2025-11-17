%% Segway Modell
%  Labor Modellbildung und Simulation | ASE
%  Kevin Kubitza(208682), Robert Strauß(211956), Maren Weeber (210287)

%% Startup
clear all; clc; close all;
%% Parameters
P_g = 9.81;                 % Gravitationskonstante [m/s^2]

% Zusammengefasste Räder
P_R = 0.04;                 % Radius Rad [m]
P_mr = 0.08;                % Masse beider Räder [kg]
P_Jr = P_mr/2*P_R^2;        % Traegheitsmoment beider Raeder [kg m^2]

% Motor und Getriebe
P_MRW0 = 0.015;             % Koeffizient geschwindigkeitsproportionales Reibmoment Antriebsstrang [Nm s/m]

P_FRW0 = P_MRW0/P_R;        % Koeffizient geschwindigkeitsproportionale 
                            % Reibkraft Antriebsstrang [Nm s/m]
P_gg = 0.2;                 % Getriebeübersetzung []
P_Ub = 18;                  % Batteriespannung [V] 
P_U1 = [1,-1];              % Spannung
P_Rm = 0.84;                % Motorwiderstand [Ohm]
P_cm = 27.2e-3;             % Drehmomentkonstante Motor [Nm/A]

% Aufbau 
P_MRa0 = 0.002;             % Koeffizient geschwindigkeitsproportionales Reibmoment zw. Motor und Aufbau [Nm s/rad]
P_Ja = 0.0024;              % Trägheitsmoment Aufbau [kgm^2]
P_ls = 0.0622;              % Abstand Schwerpunkt Aufbau zu Drehpunkt [m]
P_ma = 0.492;               % Masse des Aufbaus [kg] 

% Regler
P_Tw1 = 0.6;                % Time constant 1, switching line
P_Tw2 = 0.4;                % Time constant 2, switching line
P_sigma_lim = 0.01;         % Linear area
P_kmu = 1;                  % Controller gain

P_p_x0 = zeros(4,1);        % Anfangsbedingungen als Vektor
w_phi = 15/180*pi;

%sim('Segway_22b_V1');      % simulieren von Simulink 

