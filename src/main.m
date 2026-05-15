%% DIGITAL AUDIO NOISE REDUCTION SYSTEM
% Author: Dodly Forbi
%
% Project Goal:
% This project demonstrates the first stages of a digital audio noise
% reduction workflow. It loads an audio file, converts it to mono, trims it,
% adds artificial noise, and analyzes the signal in both time and frequency domains.
%
% Learning Goal:
% Understand how MATLAB handles project folders, audio files, variables,
% sampling frequency, noise, time-domain plots, and FFT-based frequency analysis.

clear;
clc;
close all;

%% STEP 1: Find the Project Root Folder
% main.m is saved inside the "src" folder.
% To access the audio and plots folders, MATLAB must work from the project root.

scriptFolder = fileparts(mfilename('fullpath'));
cd(scriptFolder);
cd ..

projectRoot = pwd;

disp("Current project folder:");
disp(projectRoot);

%% STEP 2: Define File Paths
% fullfile(...) builds file paths safely across operating systems.

audioFile = fullfile(projectRoot, "audio", "song.mp3");

originalPlotFile = fullfile(projectRoot, "plots", "original_signal.png");
noisyPlotFile = fullfile(projectRoot, "plots", "noisy_signal.png");

originalSpectrumFile = fullfile(projectRoot, "plots", "original_frequency_spectrum.png");
noisySpectrumFile = fullfile(projectRoot, "plots", "noisy_frequency_spectrum.png");

%% STEP 3: Load Audio File
% x  = audio signal values
% fs = sampling frequency in samples per second

[x, fs] = audioread(audioFile);

disp("Audio loaded successfully.");
disp("Sampling frequency:");
disp(fs);

%% STEP 4: Convert Stereo Audio to Mono
% Stereo audio has two channels: left and right.
% For this beginner DSP project, one channel is easier to analyze.

if size(x, 2) == 2
    x = mean(x, 2);
    disp("Stereo audio converted to mono.");
else
    disp("Audio is already mono.");
end

%% STEP 5: Trim Audio to 10 Seconds
% Number of samples = duration in seconds * sampling frequency

durationSeconds = 10;
numberOfSamples = durationSeconds * fs;

x = x(1:numberOfSamples);

disp("Audio trimmed to 10 seconds.");

%% STEP 6: Generate Artificial Noise
% White Gaussian noise simulates corruption caused by recording,
% transmission, electronics, or environmental interference.

noiseLevel = 0.03;
noise = noiseLevel * randn(size(x));

disp("Artificial noise generated.");

%% STEP 7: Add Noise to the Original Signal
% Clean signal + noise = noisy signal

xNoisy = x + noise;

disp("Noise added to audio signal.");

%% STEP 8: Play the Noisy Audio

sound(xNoisy, fs);

%% STEP 9: Plot Original Signal in Time Domain

figure;
plot(x);
title("Original Audio Signal");
xlabel("Sample Number");
ylabel("Amplitude");
grid on;

saveas(gcf, originalPlotFile);

%% STEP 10: Plot Noisy Signal in Time Domain

figure;
plot(xNoisy);
title("Noisy Audio Signal");
xlabel("Sample Number");
ylabel("Amplitude");
grid on;

saveas(gcf, noisyPlotFile);

%% STEP 11: Frequency Analysis using FFT
% FFT converts the signal from time domain to frequency domain.
% This helps reveal the frequencies present in the audio.

N = length(x);
f = (0:N-1) * (fs/N);

X_original = abs(fft(x));
X_noisy = abs(fft(xNoisy));

% For real-valued audio signals, the FFT is symmetric.
% We only plot the first half of the spectrum.
halfRange = 1:floor(N/2);

%% STEP 12: Plot Original Frequency Spectrum

figure;
plot(f(halfRange), X_original(halfRange));
title("Original Signal Frequency Spectrum");
xlabel("Frequency (Hz)");
ylabel("Magnitude");
grid on;

saveas(gcf, originalSpectrumFile);

%% STEP 13: Plot Noisy Frequency Spectrum

figure;
plot(f(halfRange), X_noisy(halfRange));
title("Noisy Signal Frequency Spectrum");
xlabel("Frequency (Hz)");
ylabel("Magnitude");
grid on;

saveas(gcf, noisySpectrumFile);

%% STEP 14: Finish Message

disp("Project executed successfully.");
disp("Time-domain and frequency-domain plots saved in the plots folder.");