clear all;

% IDENTITY MATRIX
I = eye(7);

alpha = [0.5;0.5;-0.3;-0.1;-0.04];

DELTA = [0; alpha(5)*14; alpha(5)*(14)];

alphaS0 = [0.5,0,0,0,0,0,0];
alphaS1 = [alpha(2) + alpha(1),0,-alpha(3) - alpha(4),-alpha(5),0,0,0];
alphaS2 = [alpha(2), alpha(1), -alpha(4),0,0,-alpha(3) - alpha(4),-alpha(5)];

T = 0.01;
a = 0;

C = [
    alphaS0;

    alphaS1;
    T*(alphaS0 - alphaS1) + I(:,3)';
    0.5*T*T*(alphaS0 - alphaS1) + T*I(:,3)' + I(:,4)';

    alphaS2;
    T*(alphaS1 - alphaS2) + I(:,6)';
    0.5*T*T*(alphaS1 - alphaS2) + T*I(:,6)' + I(:,7)'
];

b = [
    DELTA(1);
    DELTA(2);
    T*(DELTA(1)-DELTA(2));
    0.5*T*T*(DELTA(1)-DELTA(2));
    DELTA(3);
    T*(DELTA(2)-DELTA(3));
    0.5*T*T*(DELTA(2)- DELTA(3))
];

build_x = @(p0, p1, p2, v0, v1, v2) [
    0;              % Acceleration of car 0 (leader)
    0;              % Acceleration of car 1
    v0 - v1;        % Difference between my speed and the speed of the car in front
    p0 - p1;        % Distance between this car and the car in front
    0;              % Acceleration of car 1
    v1 - v2;        % Difference between my speed and the speed of the car in front
    p1 - p2;        % Distance between this car and the car in front
];
