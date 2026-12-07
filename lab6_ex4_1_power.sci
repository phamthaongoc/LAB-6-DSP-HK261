
clc;
clear;

// ========================================
// LAB 6 - EXERCISE 4.1
// Full-Wave Rectified Sine Signal
// Power Spectrum
// ========================================

// Output folder
folder = get_absolute_file_path("lab6_ex4_1_power.sci");
imageDir = folder + "../Images/";

if ~isdir(imageDir) then
    mkdir(imageDir);
end

figureFile = imageDir + "lab6_ex4_1_power.png";

// ========================================
// Parameters
// ========================================

A = 1;
tau = 1;

// Time-domain signal
t = linspace(-tau, tau, 1200);
x = A * abs(sin(%pi*t/tau));

// Fourier series coefficients
k = -8:8;

ck = 2*A ./ (%pi*(1-4*k.^2));
Pk = abs(ck).^2;

// ========================================
// Figure
// ========================================

scf(1);
clf();

gcf().figure_size = [1200 800];

// ----------------------------------------
// Plot 1: Time-domain signal
// ----------------------------------------

subplot(2,1,1);

plot2d(t, x, color("blue"));
xgrid();

xtitle( ...
    "Full-Wave Rectified Sine Signal", ...
    "Time (s)", ...
    "Amplitude");

a = gca();
a.data_bounds = [-tau 0; tau 1.15*A];
a.tight_limits = "on";

// ----------------------------------------
// Plot 2: Power spectrum
// ----------------------------------------

subplot(2,1,2);

plot2d3(k, Pk, color("blue"));
xgrid();

xtitle( ...
    "Power Spectrum", ...
    "Harmonic Index k", ...
    "|c(k)|^2");

a = gca();
a.data_bounds = [-8.5 0; 8.5 0.5*A^2];
a.tight_limits = "on";

// ========================================
// Save figure
// ========================================

xs2png(gcf(), figureFile);

// Console results
mprintf("=== LAB 6 - EXERCISE 4.1 ===\n");
mprintf("Amplitude A: %.2f\n", A);
mprintf("Period tau: %.2f\n", tau);

mprintf("Average power (theoretical): %.6f\n", A^2/2);
mprintf("Power sum (k = -8 to 8): %.6f\n", sum(Pk));

mprintf("Saved figure: %s\n", figureFile);
