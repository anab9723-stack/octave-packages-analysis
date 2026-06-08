clear; clc; close all;

fs = 1000;
t = 0:1/fs:1-1/fs;

x1 = sin (2*pi*40*t);
x2 = 0.6*sin (2*pi*120*t);

x = x1 + x2;

X = fft (x);
f = (0:(length(X)-1)) * fs / length(X);

figure (1);
plot (t, x);
grid on;
title ("Signal in time domain");
xlabel ("Time, s");
ylabel ("Amplitude");

figure (2);
plot (f, abs (X));
grid on;
title ("Signal spectrum");
xlabel ("Frequency, Hz");
ylabel ("Magnitude");
