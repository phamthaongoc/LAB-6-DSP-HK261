
clc;
clear;

// Lab 6 - Exercise 4: Frequency response of LTI system
folder = get_absolute_file_path("lab6_ex4_response.sci");
imageDir = folder + "../Images/";

if ~isdir(imageDir) then
    mkdir(imageDir);
end

w = linspace(-%pi, %pi, 2001);
D = 1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w);
H = 1 ./ D;

mag = abs(H);
phase = atan(imag(H), real(H));

scf(33);
clf();
gcf().figure_size = [1200 820];

subplot(2,1,1);
plot2d(w, mag, color("blue"));
xgrid();
xtitle("LTI System - Magnitude Response", ...
       "Angular Frequency (rad/sample)", "|H(w)|");
a = gca();
a.data_bounds = [-%pi 0; %pi 1.5];
a.tight_limits = "on";

subplot(2,1,2);
plot2d(w, phase, color("blue"));
xgrid();
xtitle("LTI System - Phase Response", ...
       "Angular Frequency (rad/sample)", "Phase (rad)");
a = gca();
a.data_bounds = [-%pi -0.5; %pi 0.5];
a.tight_limits = "on";

figureFile = imageDir + "lab6_ex4_response.png";
xs2png(gcf(), figureFile);

mprintf("Lab 6 - Exercise 4\n");
mprintf("|H(0)| = %.6f\n", mag(1001));
mprintf("Saved figure: %s\n", figureFile);
