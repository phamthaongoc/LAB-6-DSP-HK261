clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_9a_spectrum.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.9(a): x(n) = u(n)-u(n-6)
w = linspace(-%pi, %pi, 2001);
X = zeros(1,length(w));
for n = 0:5
    X = X + exp(-%i*n*w);
end
mag = abs(X);
phase = atan(imag(X),real(X));
phase(find(mag<1.0d-7)) = %nan;
scf(49); clf(); gcf().figure_size = [1200 850];
subplot(2,1,1);
plot2d(w,mag,color("blue")); xgrid();
xtitle("Magnitude Spectrum - Six-Sample Rectangular Signal", "Frequency (rad/sample)", "|X(w)|");
subplot(2,1,2);
plot2d(w,phase,color("blue")); xgrid();
xtitle("Phase Spectrum (principal value)", "Frequency (rad/sample)", "Phase (rad)");
a0 = gca(); a0.data_bounds = [-%pi -3.5; %pi 3.5];
xs2png(gcf(), imageDir + "lab6_ex4_9a_spectrum.png");
mprintf("4.9(a): X(0) magnitude = %.6f\n", mag(1001));
