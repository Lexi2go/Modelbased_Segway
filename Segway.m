%% Segway model
%  Labor modelbased and simulation 

%% Startup
clear all; clc; close all;
%% Parameters
P_g = 9.81;                 % Gravitation constant [m/s^2]

% Wheels
P_R = 0.04;                 % Radius wheel [m]
P_mr = 0.08;                % Mass both wheels [kg]
P_Jr = P_mr/2*P_R^2;        % Moment of inertia of both wheels [kg m^2]

% Motor and gear
P_MRW0 = 0.015;             % Coefficient speed proportional friction torque drive train [Nm s/m]

P_FRW0 = P_MRW0/P_R;        % Coeffizient speed proportional 
                            % friction torque drive train [Nm s/m]
P_gg = 0.2;                 % Gear ratio []
P_Ub = 18;                  % Battery voltage [V] 
P_U1 = [1,-1];              % Voltage
P_Rm = 0.84;                % Motor resistor [Ohm]
P_cm = 27.2e-3;             % Torque constant motor [Nm/A]

% Structure 
P_MRa0 = 0.002;             % Coefficient speed proportional friction torque between motor and structure [Nm s/rad]
P_Ja = 0.0024;              % Moment of inertia structure [kgm^2]
P_ls = 0.0622;              % Distance between centre of gravity and pivot point [m]
P_ma = 0.492;               % Mass of structure [kg] 

% Controller
P_Tw1 = 0.6;                % Time constant 1, switching line
P_Tw2 = 0.4;                % Time constant 2, switching line
P_sigma_lim = 0.01;         % Linear area
P_kmu = 1;                  % Controller gain

P_p_x0 = zeros(4,1);        % Begin conditions as vector
w_phi = 15/180*pi;

%sim('Segway_22b_V1');      % Simulation in simulink 

