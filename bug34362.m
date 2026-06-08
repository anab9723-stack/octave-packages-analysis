clear; clc;

pkg load statistics

x = 1e6;
n = 2e6;
p = 0.5;

old_val = exp(gammaln(n+1) - gammaln(x+1) - gammaln(n-x+1) ...
          + x*log(p) + (n-x)*log(1-p));

new_val = binopdf(x, n, p);

format long e

old_val
new_val
abs_diff = abs(old_val - new_val)
rel_diff = abs_diff / new_val
