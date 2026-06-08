clear; clc;

pkg load statistics

x = [12; 45; 78; 34; 91; 56; 23; 67; 89; 40];

q = quantile(x, [0.25 0.5 0.75])
p = prctile(x, [5 95])
