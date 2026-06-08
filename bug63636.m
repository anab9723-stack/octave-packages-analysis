pkg load signal

n = 5;
rp = 10*log10(2);

[z,p,k] = cheb1ap(n, rp);

k
imag(k)
isreal(k)

k_fixed = real(k);

[num_lp, den_lp] = zp2tf(z, p, k_fixed);

k_fixed
isreal(k_fixed)
