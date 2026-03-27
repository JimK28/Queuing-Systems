close all;
clear all;

%load dataset with 1505 elements
data = load('dataset.mat');

y = double(data.NumberOfTasks');

%number of observations for training set
nob = 1200;

yob = y(1:nob);

T_fft = find_period_fft(yob);
fprintf('Dominant data period: T = %.2f\n', T_fft);
