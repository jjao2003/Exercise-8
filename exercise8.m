clc;

clear all;

close all;
t=0:1/100:10-1/100;
x=sin(2*pi*15*t)+sin(2*pi*40*t);
y=fft(x);
f=(0:length(y)-1)*100/length(y);
magnitude_threshold=1e-6;
y(abs(y)<magnitude_threshold)=0
% Assign Time vector t from 0 to 100 with increment 100/(10-1)

% write the given Signal x = ....

%subplot function
figure;
subplot(3,1,1);
plot(t,x);

grid;

title('Given Original Signal');

xlabel('Time (s)');
ylabel('Amplitude');

%Compute the DFT of the signal and the magnitude and phase of the transformed sequence. 

%Decrease round-off error when computing the phase by setting small-magnitude transform 

%values to zero.

% Compute DFT of x with single parameter of fft function and assign as y

 % Magnitude of y is m
 subplot(3,1,2);
 plot(f, abs(y));

title('Magnitude spectrum');

xlabel('Frequency (Hz)');
ylabel('Magnitude');
subplot (3,1,3);
plot (f, angle(y)*180/pi);
title('Phase spectrum');

xlabel('Frequency (Hz)');
ylabel('Phase (degrees)');
ax=gca;
ax.XTick= [15 40 60 85];