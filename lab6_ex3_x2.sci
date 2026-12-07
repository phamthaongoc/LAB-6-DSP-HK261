
clc;
clear;

// Lab 6 - Exercise 3(b): sum of four delayed impulses
folder = get_absolute_file_path("lab6_ex3_x2.sci");
imageDir = folder + "../Images/";

if ~isdir(imageDir) then
    mkdir(imageDir);
end

w = linspace(-%pi, %pi, 2001);
X = zeros(1, length(w));

for k = 0:3
    X = X + exp(-%i*k*w);
end

mag = abs(X);
phase = atan(imag(X), real(X));
phase(find(mag < 1.0d-7)) = %nan;

scf(32);
clf();
gcf().figure_size = [1200 820];

subplot(2,1,1);
plot2d(w, mag, color("blue"));
xgrid();
xtitle("Magnitude Spectrum - Four Impulses", ...
       "Angular Frequency (rad/sample)", "Magnitude");
a = gca();
a.data_bounds = [-%pi 0; %pi 4.3];
a.tight_limits = "on";

subplot(2,1,2);
plot2d(w, phase, color("blue"));
xgrid();
xtitle("Phase Spectrum - Four Impulses", ...
       "Angular Frequency (rad/sample)", "Phase (rad)");
a = gca();
a.data_bounds = [-%pi -3.5; %pi 3.5];
a.tight_limits = "on";

figureFile = imageDir + "lab6_ex3_x2.png";
xs2png(gcf(), figureFile);

mprintf("Lab 6 - Exercise 3(b)\n");
mprintf("Magnitude at omega=0: %.6f\n", mag(1001));
mprintf("Saved figure: %s\n", figureFile);
