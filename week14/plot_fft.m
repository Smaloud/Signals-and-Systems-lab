function [X_FS,X_FR] = plot_fft(X,fs)
X_N = length(X);
X_f = fft(X);
X_FS = fs*(0:X_N/2)/X_N;%频率向量
X_f1 = abs(X_f/X_N);
X_FR = X_f1(1:X_N/2+1);
X_FR(2:end-1) = 2*X_FR(2:end-1);%真实幅度
end