clear; clc; close all;

pkg load statistics

x = -3:0.1:3;

p = normpdf(x, 0, 1);
c = normcdf(1.96);
r = normrnd(0, 1, [10, 1]);

c
r

figure(1);
plot(x, p, "linewidth", 2);
grid on;
xlabel("x");
ylabel("Density");
title("Normal distribution density");
