
t = linspace (0, 1, 500);
x = sin (2*pi*5*t) + 0.5*sin (2*pi*12*t);

figure (1);
plot (t, x);
grid on;
title ("Continuous signal");
xlabel ("Time, s");
ylabel ("Amplitude");


n = 0:40;
td = n / 40;
xd = sin (2*pi*5*td) + 0.5*sin (2*pi*12*td);

figure (2);
stem (td, xd);
grid on;
title ("Discrete signal");
xlabel ("Time, s");
ylabel ("Amplitude");
