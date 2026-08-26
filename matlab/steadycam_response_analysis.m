%% Steady-Cam response analysis
% Post-process logged output from steadycam_linear_nonlinear_model.slx.
% The logged columns are:
%   1 - base disturbance, d(t)
%   2 - linearized camera displacement, x2
%   3 - nonlinear camera displacement, x2

t = out.simout.time;
y = out.simout.signals.values;

%% Compare the disturbance and camera responses
figure
plot(t, y(:,1), 'LineWidth', 1.5); hold on
plot(t, y(:,2), 'LineWidth', 1.5);
plot(t, y(:,3), 'LineWidth', 1.5);
grid on

xlabel('Time (s)')
ylabel('Displacement (m)')
title('Input Disturbance and Linear/Nonlinear Camera Response')
legend('d(t) input', 'x_2 linear', 'x_2 nonlinear', 'Location', 'best')

%% Baseline transmission ratios
% Overall peak ratio over the full simulation.
d_peak = max(abs(y(:,1)));
x2lin_peak = max(abs(y(:,2)));
R = x2lin_peak / d_peak;

% Steady-state ratio using samples at and after t = 2 s.
idx = t >= 2;
d_peak_ss = max(abs(y(idx,1)));
x2lin_peak_ss = max(abs(y(idx,2)));
R_ss = x2lin_peak_ss / d_peak_ss;
