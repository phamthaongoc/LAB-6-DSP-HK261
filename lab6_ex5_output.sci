
clc;
clear;

// Lab 6 - Exercise 5: Output spectrum Y(w) = H(w)X(w)
folder = get_absolute_file_path("lab6_ex5_output.sci");
imageDir = folder + "../Images/";

if ~isdir(imageDir) then
    mkdir(imageDir);
end

w = linspace(-%pi, %pi, 2001);
X = 1 ./ (1 - 0.5*exp(-%i*w));
H = 1 + exp(-%i*w);
Y = H .* X;

mag = abs(Y);
phase = atan(imag(Y), real(Y));
phase(find(mag < 1.0d-7)) = %nan;

scf(34);
clf();
gcf().figure_size = [1200 820];

subplot(2,1,1);
plot2d(w, mag, color("blue"));
xgrid();
xtitle("Output y(n) - Magnitude Spectrum", ...
       "Angular Frequency (rad/sample)", "|Y(w)|");
a = gca();
a.data_bounds = [-%pi 0; %pi 4.4];
a.tight_limits = "on";

subplot(2,1,2);
plot2d(w, phase, color("blue"));
xgrid();
xtitle("Output y(n) - Phase Spectrum", ...
       "Angular Frequency (rad/sample)", "Phase (rad)");
a = gca();
a.data_bounds = [-%pi -1.8; %pi 1.8];
a.tight_limits = "on";

figureFile = imageDir + "lab6_ex5_output.png";
xs2png(gcf(), figureFile);

mprintf("Lab 6 - Exercise 5\n");
mprintf("Y(0) magnitude = %.6f\n", mag(1001));
mprintf("First output samples: y(0)=1, y(1)=1.5, y(2)=0.75\n");
mprintf("Saved figure: %s\n", figureFile);
