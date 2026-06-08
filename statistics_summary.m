clear; clc;

pkg load statistics

x = randn(100, 1);

s = statistics(x);

names = {
  "Minimum";
  "1st quartile";
  "Median";
  "3rd quartile";
  "Maximum";
  "Mean";
  "Standard deviation";
  "Skewness";
  "Kurtosis"
};

for i = 1:length(s)
  printf("%-20s = %.6f\n", names{i}, s(i));
endfor
