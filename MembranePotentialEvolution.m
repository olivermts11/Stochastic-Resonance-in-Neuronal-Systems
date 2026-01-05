dt = 0.01;
T = 1000;
Vrest = -65;
Vthresh = -55;
Vreset = -70;
tau = 10;
Ibase = 0.5;
A = 0.3;
f = 10;

sigmaLow = 0.5;
sigmaOpt = 2.5;
sigmaHigh = 6.0;

nSteps = round(T/dt);
time = (0:nSteps-1) * dt;
signalInput = Ibase + A * sin(2*pi*f*time*0.001);

% Low noise
vLow = zeros(1, nSteps);
vLow(1) = Vrest;
spikeTimesLow = [];

for i = 2:nSteps
    detPart = (-(vLow(i-1) - Vrest) + signalInput(i-1)*tau) / tau * dt;
    noisePart = sigmaLow * sqrt(dt) * randn();
    dv = detPart + noisePart;
    vLow(i) = vLow(i-1) + dv;
    
    if vLow(i) >= Vthresh
        spikeTimesLow = [spikeTimesLow, time(i)];
        vLow(i) = Vreset;
    end
end

% Middle noise
vOpt = zeros(1, nSteps);
vOpt(1) = Vrest;
spikeTimesOpt = [];

for i = 2:nSteps
    detPart = (-(vOpt(i-1) - Vrest) + signalInput(i-1)*tau) / tau * dt;
    noisePart = sigmaOpt * sqrt(dt) * randn();
    dv = detPart + noisePart;
    vOpt(i) = vOpt(i-1) + dv;
    
    if vOpt(i) >= Vthresh
        spikeTimesOpt = [spikeTimesOpt, time(i)];
        vOpt(i) = Vreset;
    end
end

% High noise
vHigh = zeros(1, nSteps);
vHigh(1) = Vrest;
spikeTimesHigh = [];

for i = 2:nSteps
    detPart = (-(vHigh(i-1) - Vrest) + signalInput(i-1)*tau) / tau * dt;
    noisePart = sigmaHigh * sqrt(dt) * randn();
    dv = detPart + noisePart;
    vHigh(i) = vHigh(i-1) + dv;
    
    if vHigh(i) >= Vthresh
        spikeTimesHigh = [spikeTimesHigh, time(i)];
        vHigh(i) = Vreset;
    end
end

vmin = -75;
vmax = -55;
scaledSignal = vmin + (vmax - vmin) * (signalInput - min(signalInput)) / (max(signalInput) - min(signalInput));

% Figure 1 low noise
figure('Position', [50, 400, 800, 400]);
set(gcf, 'Color', 'white');
plot(time, vLow, 'b-', 'LineWidth', 1.5); hold on;
plot(time, scaledSignal, 'g-', 'LineWidth', 2, 'Color', [0.2 0.8 0.2]);
plot([0, T], [Vthresh, Vthresh], 'r--', 'LineWidth', 2);
plot([0, T], [Vrest, Vrest], 'k:', 'LineWidth', 1.5);
xlabel('Time (ms)', 'FontSize', 12);
ylabel('Membrane Potential (mV)', 'FontSize', 12);
title('Low Noise, \sigma = 0.5 mV/\surd ms', 'FontSize', 13);
legend('V(t)', 'Input Signal', 'Threshold', 'Resting', 'Location', 'southeast');
grid on;
xlim([0, T]);
ylim([-85, -50]);
set(gca, 'FontSize', 11);

% Figure 2 middle noise
figure('Position', [50, 50, 800, 400]);
set(gcf, 'Color', 'white');
plot(time, vOpt, 'b-', 'LineWidth', 1.5); hold on;
plot(time, scaledSignal, 'g-', 'LineWidth', 2, 'Color', [0.2 0.8 0.2]);
plot([0, T], [Vthresh, Vthresh], 'r--', 'LineWidth', 2);
plot([0, T], [Vrest, Vrest], 'k:', 'LineWidth', 1.5);
xlabel('Time (ms)', 'FontSize', 12);
ylabel('Membrane Potential (mV)', 'FontSize', 12);
title('Optimal Noise, \sigma = 2.5 mV/\surd ms', 'FontSize', 13);
legend('V(t)', 'Input Signal', 'Threshold', 'Resting', 'Location', 'southeast');
grid on;
xlim([0, T]);
ylim([-85, -50]);
set(gca, 'FontSize', 11);

% Figure 3 high noise
figure('Position', [900, 400, 800, 400]);
set(gcf, 'Color', 'white');
plot(time, vHigh, 'b-', 'LineWidth', 1.5); hold on;
plot(time, scaledSignal, 'g-', 'LineWidth', 2, 'Color', [0.2 0.8 0.2]);
plot([0, T], [Vthresh, Vthresh], 'r--', 'LineWidth', 2);
plot([0, T], [Vrest, Vrest], 'k:', 'LineWidth', 1.5);
xlabel('Time (ms)', 'FontSize', 12);
ylabel('Membrane Potential (mV)', 'FontSize', 12);
title('High Noise, \sigma = 6.0 mV/\surd ms', 'FontSize', 13);
legend('V(t)', 'Input Signal', 'Threshold', 'Resting', 'Location', 'southeast');
grid on;
xlim([0, T]);
ylim([-85, -50]);
set(gca, 'FontSize', 11);