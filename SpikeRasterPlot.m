dt = 0.01;
T = 1000;
Vrest = -65;
Vthresh = -55;
Vreset = -70;
tau = 10;
I = 0.7;
sigma = 3;  
nSteps = round(T/dt);
time = (0:nSteps-1) * dt;
spikeTimes = [];
currentV = Vrest;

for i = 2:nSteps
    dV = (-(currentV - Vrest)/tau + I)* dt + sigma*sqrt(dt)*randn();
    currentV = currentV + dV;
    if currentV >= Vthresh
        spikeTimes = [spikeTimes, time(i)];
        currentV = Vreset;
    end
end

figure('Position',[100, 100, 800, 300]);
set(gcf, 'Color','white');

if ~isempty(spikeTimes)
    stem(spikeTimes, ones(size(spikeTimes)), 'k', 'LineWidth', 1.5, 'Marker', 'none');
end

xlabel('Time (ms)', 'FontSize', 12);
ylabel('Spikes', 'FontSize', 12);
spikeCount = length(spikeTimes);
rate = spikeCount / (T/1000);
if spikeCount > 1
    isi = diff(spikeTimes);
    cv = std(isi) / mean(isi);
    titleText = [num2str(spikeCount), ' spikes, ', num2str(rate, '%.1f'), ' Hz, CV=', num2str(cv, '%.2f')];
else
    titleText = [num2str(spikeCount), ' spikes, ', num2str(rate, '%.1f'), ' Hz'];
end

title(titleText, 'FontSize', 13);
ylim([0, 2]);
xlim([0, T]);
grid on;
set(gca, 'FontSize', 11);