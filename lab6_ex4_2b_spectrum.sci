clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_2b_spectrum.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.2(b): x(t) = A exp(-a |t|)
A = 2; a = 4;
F = linspace(-10, 10, 2001);
mag = 2*a*A ./ (a*a + (2*%pi*F).^2);
phase = zeros(1, length(F));
scf(43); clf(); gcf().figure_size = [1200 800];
subplot(2,1,1);
plot2d(F, mag, color("blue")); xgrid();
xtitle("Magnitude Spectrum - Two-Sided Exponential", "Frequency F (Hz)", "|X(F)|");
a0 = gca(); a0.tight_limits = "on";
subplot(2,1,2);
plot2d(F, phase, color("blue")); xgrid();
xtitle("Phase Spectrum - Two-Sided Exponential", "Frequency F (Hz)", "Phase (rad)");
a0 = gca(); a0.data_bounds = [-10 -0.3; 10 0.3];
xs2png(gcf(), imageDir + "lab6_ex4_2b_spectrum.png");
mprintf("4.2(b): A=2, a=4; peak magnitude = %.6f; phase = 0\n", 2*A/4);
