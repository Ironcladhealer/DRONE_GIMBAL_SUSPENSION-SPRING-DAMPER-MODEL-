% Milestone 1

% Parameters:
m = 0.5;
b = 2;
k = 50;

% Define Transfer Function:
num = [1];
den = [m,b,k];
% Create the transfer function
sys = tf(num, den);
disp('Transfer Fucntion G(s): ');
sys
figure;
step(sys);
title('Step Response of the system: ')
xlabel('Time(s)');
ylabel('Displacement(s)');
grid on;

% Milestone 2
s = tf('s');
Fd = (5*10)/(s^2 + 100);
t = 0:0.01:10;
lsim(sys*Fd, ones(size(t)), t)
grid on

%Milestone 3
sisotool(sys);

% Milestone 4

C
tf(C);
T = feedback(C*sys, 1);
step(T);