
function period = find_period_fft(data)

    % Compute FFT
    N = length(data);
    Y = fft(data);
    % Power spectrum of the data
    P = abs(Y).^2;

    % Find dominant frequency (excluding DC component)
    [~, idx] = max(P(2:floor(N/2)));
    idx = idx + 1;  % Adjust for skipped DC component

    % Convert to period
    period = N / (idx - 1);
end
