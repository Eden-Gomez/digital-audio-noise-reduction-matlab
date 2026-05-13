%% DIGITAL AUDIO NOISE REDUCTION SYSTEM
% Author: Dodly Forbi
%
% Project Goal:
% This project demonstrates the first steps of a digital audio noise
% reduction system. It loads an audio file, converts it to mono, trims it,
% adds artificial noise, and creates plots for comparison.
%
% Learning Goal:
% Understand how MATLAB handles project folders, audio files,
% variables, signals, noise, and plots.

clear;
clc;
close all;

%% STEP 1: Find the Project Root Folder
% This script is saved inside the "src" folder.
% Example:
% Project Folder
%   ├── audio
%   ├── plots
%   └── src
%       └── main.m
%
% mfilename('fullpath') gives the full path of this script.
% fileparts(...) removes "main.m" and keeps only the folder path.
% cd(...) changes MATLAB's current folder.

scriptFolder = fileparts(mfilename('fullpath'));
cd(scriptFolder);

% Since main.m is inside "src", we move one level up to the project root.
cd ..

projectRoot = pwd;

disp("Current project folder:");
disp(projectRoot);

%% STEP 2: Define File Paths
% Instead of typing long file paths manually, we build them safely.
% fullfile(...) creates paths correctly for Windows, Mac, and Linux.

audioFile = fullfile(projectRoot, "audio", "song.mp3");

originalPlotFile = fullfile(projectRoot, "plots", "original_signal.png");
noisyPlotFile    = fullfile(projectRoot, "plots", "noisy_signal.png");

%% STEP 3: Load Audio File
% audioread(...) reads the sound file.
%
% x  = audio signal values
% fs = sampling frequency
%
% If fs = 48000, MATLAB reads 48,000 samples every second.

[x, fs] = audioread(audioFile);

disp("Audio loaded successfully.");
disp("Sampling frequency:");
disp(fs);

%% STEP 4: Convert Stereo Audio to Mono
% Stereo audio has two columns:
% column 1 = left channel
% column 2 = right channel
%
% For this beginner DSP project, we use one signal only.
% mean(x,2) averages the left and right channels into one mono signal.

if size(x, 2) == 2
    x = mean(x, 2);
    disp("Stereo audio converted to mono.");
else
    disp("Audio is already mono.");
end

%% STEP 5: Trim Audio to 10 Seconds
% Long songs make plotting and processing slower.
% We only use the first 10 seconds.
%
% Number of samples needed = duration in seconds * samples per second

durationSeconds = 10;
numberOfSamples = durationSeconds * fs;

x = x(1:numberOfSamples);

disp("Audio trimmed to 10 seconds.");

%% STEP 6: Generate Artificial Noise
% Real-world audio can be corrupted by noise during recording,
% transmission, or poor hardware conditions.
%
% randn(...) creates random values.
% noiseLevel controls how loud the noise is.

noiseLevel = 0.03;
noise = noiseLevel * randn(size(x));

disp("Artificial noise generated.");

%% STEP 7: Add Noise to the Original Signal
% This simulates a corrupted audio signal.
%
% Clean signal + noise = noisy signal

xNoisy = x + noise;

disp("Noise added to audio signal.");

%% STEP 8: Play the Noisy Audio
% This allows us to hear the effect of the added noise.

sound(xNoisy, fs);

%% STEP 9: Plot the Original Audio Signal
% This graph shows amplitude changing over sample number.
% It is a time-domain representation of the audio.

figure;
plot(x);
title("Original Audio Signal");
xlabel("Sample Number");
ylabel("Amplitude");
grid on;

saveas(gcf, originalPlotFile);

%% STEP 10: Plot the Noisy Audio Signal
% This graph shows the same audio after random noise has been added.

figure;
plot(xNoisy);
title("Noisy Audio Signal");
xlabel("Sample Number");
ylabel("Amplitude");
grid on;

saveas(gcf, noisyPlotFile);

%% STEP 11: Finish Message

disp("Project executed successfully.");
disp("Plots saved in the plots folder.");