% M/M/1 queue analysis

clc;
clear all;
close all;

pkg load queueing;

m = linspace(10.1, 20, 200); 
l = 10; 

U = zeros(size(m));
R = zeros(size(m));
Q = zeros(size(m));
X = zeros(size(m));

for i = 1:length(m)
    [U(i), R(i), Q(i), X(i), p0] = qsmm1(l, m(i));
end

figure;
plot(m, U, 'b', 'LineWidth', 1.5);
xlabel('Service Rate (\mu)');
ylabel('Utilization (U)');
title('Utilization vs Service Rate');
grid on;
print('MM1_utilization.png', '-dpng');
drawnow;
pause(1);

figure;
plot(m, R, 'r', 'LineWidth', 1.5);
xlabel('Service Rate (\mu)');
ylabel('Delay Time E[T]');
title('Average Delay Time vs Service Rate');
grid on;
print('MM1_delay_time.png', '-dpng');
pause(1);

figure;
plot(m, Q, 'g', 'LineWidth', 1.5);
xlabel('Service Rate (\mu)');
ylabel('Average Number of Customers E[n(t)]');
title('Average Number of Customers vs Service Rate');
grid on;
print('MM1_av_customers.png', '-dpng');
pause(1);

figure;
plot(m, X, 'm', 'LineWidth', 1.5);
xlabel('Service Rate (\mu)');
ylabel('Throughput (X)');
title('Throughput vs Service Rate');
grid on;
print('MM1_throughput.png', -dpng');
pause(1);
