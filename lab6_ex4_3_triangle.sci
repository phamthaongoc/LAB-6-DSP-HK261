clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_3_triangle.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.3(a): triangular signal and its CTFT
tau = 1;
t = linspace(-2*tau, 2*tau, 1201);
x = zeros(1, length(t));
idx = find(abs(t) <= tau);
x(idx) = 1 - abs(t(idx))/tau;
F = linspace(-5/tau, 5/tau, 2001);
X = zeros(1, length(F));
for i = 1:length(F)
    if abs(F(i)) < 1.0d-12 then
        X(i) = tau;
    else
        X(i) = tau*(sin(%pi*F(i)*tau)/(%pi*F(i)*tau))^2;
    end
end
phase = zeros(1,length(F));
phase(find(abs(X)<1.0d-10)) = %nan;
scf(44); clf(); gcf().figure_size = [1200 1080];
subplot(3,1,1);
plot2d(t, x, color("blue")); xgrid();
xtitle("Triangular Signal", "Time t", "x(t)");
subplot(3,1,2);
plot2d(F, X, color("blue")); xgrid();
xtitle("Magnitude Spectrum", "Frequency F (Hz)", "|X(F)|");
subplot(3,1,3);
plot2d(F, phase, color("blue")); xgrid();
xtitle("Phase Spectrum (zero where magnitude > 0)", "Frequency F (Hz)", "Phase (rad)");
a0 = gca(); a0.data_bounds = [-5 -0.25; 5 0.25];
xs2png(gcf(), imageDir + "lab6_ex4_3_triangle.png");
mprintf("4.3(a): tau=1; X(0)=%.3f\n", tau);
