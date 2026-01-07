% Load the recorded audio
[audio, fs] = audioread("C:\Users\HP\Desktop\Signal Processing\Assignment01\voice_noisy.wav"); 
audio = audio(:,1);  % Use first channel if stereo
t = (0:length(audio)-1) / fs;  % Time vector

%Plotting the time domain waveform
figure;
plot(t, audio);
xlabel('Time (s)');
ylabel('Amplitude');
title('Time-Domain Waveform');

%Plotting frequency spectrum using fourier transform
n = length(audio);
f = (0:n-1)*(fs/n); % Frequency vector
audio_fft = abs(fft(audio));

% Only plot up to Nyquist (half the sampling rate)
half_n = floor(n/2);
f = f(1:half_n);
audio_fft = audio_fft(1:half_n);

figure;
plot(f, audio_fft);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum');

%Drawing the spectogram to identify the noise
spectrogram(audio, 256, [], [], fs, 'yaxis');
title('Spectrogram of Audio');

% Design FIR low-pass filter
cutoffFreq = 5;  % Cutoff frequency (Hz)
filterOrder = 50;  % Filter order

firFilter = fir1(filterOrder, cutoffFreq/(fs/2));
freqz(firFilter);
filteredSignalFIR = filter(firFilter, 1, audio);

figure;
plot(t, filteredSignalFIR);
title('Filtered Signal (FIR)');
xlabel('Time (s)');
ylabel('Amplitude');

%Calculating the SNR value of this signal
signal_power = rms(audio).^2;
clean_estimate = medfilt1(audio, 101);   % 101-point median filter
noise_estimate = audio - clean_estimate;
noise_power = var(noise_estimate);
snr_value = 10 * log10(signal_power / noise_power);
fprintf('The SNR before filtering is %.4f\n', snr_value);

%Calculating SNR after filtering
signal_power1 = rms(filteredSignalFIR).^2;
clean_estimate1 = medfilt1(filteredSignalFIR, 101);   % 101-point median filter
noise_estimate1 = filteredSignalFIR - clean_estimate1;
noise_power1 = var(noise_estimate1);
snr_value1 = 10 * log10(signal_power1 / noise_power1);
fprintf('The SNR after filtering is %.4f\n', snr_value1);

sound(filteredSignalFIR, fs)

audiowrite('C:\Users\HP\Desktop\Signal Processing\Assignment01\voice_filtered.wav', filteredSignalFIR, fs);


