% system M/M/1/3

clc;
clear all;
close all;

pkg load queueing;

lambda = 5;
mu = 10;
states = [0, 1, 2, 3]; % system with capacity 4 states
initial_state = [1, 0, 0, 0];

births_B = zeros(1,3);
for i = 1:length(births_B)
  births_B(i) = lambda/(i+1)
end
deaths_D_steady = [mu, mu, mu];

transition_matrix = ctmcbd(births_B, deaths_D_steady);
P = ctmc(transition_matrix);

% plot the ergodic probabilities (bar for bar chart)
figure(1);
bar(states, P, "r", 0.5);

k = zeros(4, 1);
for i = 1:4
  k(i) = i - 1;
end

avg_client_num = P * k;

clients_served_per_min = 60 * (1 - P(1)) * mu;



for mu = [1,5,10,20]
    deaths_D = [mu, mu, mu];
    transition_matrix = ctmcbd(births_B, deaths_D);
    P = ctmc(transition_matrix);

    index = 0;
    Prob0 = [];
    P1 = [];
    P2 = [];
    P3 = [];

    for T = 0 : 0.01 : 50
        index = index + 1;
        P0 = ctmc(transition_matrix, T, initial_state);
        Prob0(index) = P0(1);
        P1(index) = P0(2);
        P2(index) = P0(3);
        P3(index) = P0(4);
        if P0 - P < 0.01
            break;
        endif
    endfor

    T = 0 : 0.01 : (index-1)*0.01;

    figure();
    plot(T, Prob0, "r", "linewidth", 1.3, 'DisplayName', 'P_0');
    hold on;
    plot(T, P1, "g", "linewidth", 1.3, 'DisplayName', 'P_1');
    plot(T, P2, "b", "linewidth", 1.3, 'DisplayName', 'P_2');
    plot(T, P3, "m", "linewidth", 1.3, 'DisplayName', 'P_3');

    title(['Transient probabilities until convergence' char(10) ...
            '\lambda = ' num2str(lambda) ', \mu = ' num2str(mu) ' customers/sec']);
    xlabel("Time(sec)");
    ylabel("Probability");
    legend();
    hold off;
    grid on;
end