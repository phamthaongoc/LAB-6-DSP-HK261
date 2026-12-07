clc;
clear;

// Lab 6 - Exercise 3(a): x1(n) = 0.1^n u(n)
folder = get_absolute_file_path("lab6_ex3_x1.sci");
imageDir = folder + "../Images/";

if ~isdir(imageDir) then
    mkdir(imageDir);
end

w = linspace(-%pi, %pi, 2001);
X = 1 ./ (1 - 0.1*exp(-%i*w));
mag = abs(X);
phase = atan(imag(X), real(X));

scf(31);
clf();
gcf().figure_size = [1200 820];

subplot(2,1,1);
plot2d(w, mag, color("blue"));
xgrid();
xtitle("Magnitude Spectrum - x1(n) = 0.1^n u(n)", ...
       "Angular Frequency (rad/sample)", "Magnitude");
a = gca();
a.data_bounds = [-%pi 0.85; %pi 1.15];
a.tight_limits = "on";

subplot(2,1,2);
plot2d(w, phase, color("blue"));
xgrid();
xtitle("Phase Spectrum - x1(n) = 0.1^n u(n)", ...
       "Angular Frequency (rad/sample)", "Phase (rad)");
a = gca();
a.data_bounds = [-%pi -0.15; %pi 0.15];
a.tight_limits = "on";

figureFile = imageDir + "lab6_ex3_x1.png";
xs2png(gcf(), figureFile);

mprintf("Lab 6 - Exercise 3(a)\n");
mprintf("X(0) = %.6f\n", mag(1001));
mprintf("Saved figure: %s\n", figureFile);
