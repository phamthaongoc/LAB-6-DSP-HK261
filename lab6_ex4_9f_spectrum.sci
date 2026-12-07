clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_9f_spectrum.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.9(f): x(n)=2-(1/2)^n for |n|<=4
n = -4:4;
x = 2 - (0.5).^n;
w = linspace(-%pi, %pi, 2001);
X = zeros(1,length(w));
for i = 1:length(n)
    X = X + x(i)*exp(-%i*n(i)*w);
end
mag = abs(X);
phase = atan(imag(X),real(X));
phase(find(mag<1.0d-7)) = %nan;
scf(50); clf(); gcf().figure_size = [1200 850];
subplot(2,1,1);
plot2d(w, mag, color("blue")); xgrid();
xtitle("Magnitude Spectrum - Exercise 4.9(f)", "Frequency (rad/sample)", "|X(w)|");
subplot(2,1,2);
plot2d(w, phase, color("blue")); xgrid();
xtitle("Phase Spectrum - Exercise 4.9(f)", "Frequency (rad/sample)", "Phase (rad)");
a0 = gca(); a0.data_bounds = [-%pi -3.5; %pi 3.5];
xs2png(gcf(), imageDir + "lab6_ex4_9f_spectrum.png");
mprintf("4.9(f): X(0) = %.6f\n", real(X(1001)));
