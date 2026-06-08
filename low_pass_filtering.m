pkg load signal

clear; clc; close all;

pkg load signal

fs = 500;
t = 0:1/fs:2;

x_clean = sin(2*pi*8*t);
x_noise = 0.4*sin(2*pi*90*t);
x = x_clean + x_noise;

[b, a] = butter(4, 0.15);
y = filter(b, a, x);

figure(1);
plot(t, x, "b");
hold on;
plot(t, y, "r", "linewidth", 2);
grid on;
legend("Noisy signal", "Filtered signal");
xlabel("Time, s");
ylabel("Amplitude");
title("Low-pass filtering");
