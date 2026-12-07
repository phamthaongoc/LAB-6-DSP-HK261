clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_2a_spectrum.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.2(a): x(t) = A exp(-a t) u(t)
A = 2; a = 4;
F = linspace(-10, 10, 2001);
X = A ./ (a + %i*2*%pi*F);
mag = abs(X);
phase = atan(imag(X), real(X));
scf(42); clf(); gcf().figure_size = [1200 800];
subplot(2,1,1);
plot2d(F, mag, color("blue")); xgrid();
xtitle("Magnitude Spectrum - Causal Exponential", "Frequency F (Hz)", "|X(F)|");
a = gca(); a.tight_limits = "on";
subplot(2,1,2);
plot2d(F, phase, color("blue")); xgrid();
xtitle("Phase Spectrum - Causal Exponential", "Frequency F (Hz)", "Phase (rad)");
a = gca(); a.tight_limits = "on";
xs2png(gcf(), imageDir + "lab6_ex4_2a_spectrum.png");
mprintf("4.2(a): A=2, a=4; peak magnitude = %.6f\n", A/4);
