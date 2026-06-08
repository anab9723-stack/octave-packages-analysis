clear; clc; close all;

pkg load signal

x = [0, 1.2, 3, -8, 0];

x_logical = logical(x);

clustersegment(x_logical)


