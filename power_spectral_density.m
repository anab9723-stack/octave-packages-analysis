pkg load signal

clear; clc; close all;

fs = 1000;
t = 0:1/fs:1-1/fs;

x = sin(2*pi*60*t) + 0.3*randn(size(t));

[Pxx, f] = periodogram(x, [], [], fs);

figure(1);
plot(f, Pxx);
grid on;
xlabel("Frequency, Hz");
ylabel("Power");
title("Power spectral density");
