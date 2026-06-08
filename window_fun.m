pkg load signal
clear; clc; close all;

N = 64;

w_hamming = hamming(N);
w_blackman = blackman(N);

figure(1);
plot(w_hamming, "b", "linewidth", 2);
hold on;
plot(w_blackman, "r", "linewidth", 2);
grid on;
legend("Hamming window", "Blackman window");
xlabel("Sample number");
ylabel("Amplitude");
title("Window functions");
