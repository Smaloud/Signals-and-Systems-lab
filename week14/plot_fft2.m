function z = plot_fft(s,fs)
[B,A] = butter(4,[2110*10e+6,2130*10e+6]/(fs/2));
y = filter(B,A,s);
[h,f] = freqz(B,A,512,fs);
figure;
plot(f,abs(h))
end