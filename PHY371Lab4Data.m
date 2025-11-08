data = readmatrix("C:\Users\jerem\OneDrive\Documents\Lab4Data.csv",Delimiter=',');
Vout = data(1:2:length(data)) ; % Photo resistor
time = data(2:2:length(data))-29208;  % time
%% Calculate Resistance
Vout = 5.*Vout./1023;
R1 = 1000;
Vin = 5;
R2 = R1.*(Vin - Vout)./Vout;
%% Fast Fourier transform of data and plotting

R2fft = fft(R2);
R2shift = fftshift(R2fft);
w = 1:length(time);
w = w./range(time).*1000;
plot(w,abs((R2fft(2:length(R2fft)))),LineWidth=2);
R2norm = 1e-7.*abs(R2fft);
xlabel("Frequency [Hz]","FontName",'Cambria','FontSize',22);
ylabel("|{R(\omega)}|","FontName",'Camvria','FontSize',22)

ii = find(abs(R2norm)>0.6);
R2peaks = R2norm(abs(R2norm)>0.6);
fi = ii.*1000./range(time) ;
for jj = 1:length(ii)
err(jj) = sqrt( ( R1/Vout(jj) * (Vin/Vout(jj)+ 1) *0.005 ) ^ 2 + ( (Vin-Vout(jj)/Vout(jj))*0.05)^2 );
end
errfft = abs(fft(err));
errtime = 1e-5;
errf = sqrt((errtime*fi*1000).^2); 