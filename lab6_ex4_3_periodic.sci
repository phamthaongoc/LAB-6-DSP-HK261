clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_3_periodic.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.3(b,c): periodic extension of triangular signal
tau = 1;
Tp = 4;
t = linspace(-2*Tp, 2*Tp, 1601);
tlocal = t - Tp*floor((t+Tp/2)/Tp);
x = zeros(1,length(t));
idx = find(abs(tlocal) <= tau);
x(idx) = 1 - abs(tlocal(idx))/tau;
k = -16:16;
ck = zeros(1,length(k));
for i = 1:length(k)
    if k(i)==0 then
        ck(i) = tau/Tp;
    else
        v = %pi*k(i)*tau/Tp;
        ck(i) = (tau/Tp)*(sin(v)/v)^2;
    end
end
scf(45); clf(); gcf().figure_size = [1200 850];
subplot(2,1,1);
plot2d(t, x, color("blue")); xgrid();
xtitle("Periodic Triangular Signal - Tp=4, tau=1", "Time t", "x_p(t)");
subplot(2,1,2);
plot2d3(k, ck, color("blue")); xgrid();
xtitle("Fourier Series Coefficients (all real and nonnegative)", "Harmonic Index k", "c(k)");
a0 = gca(); a0.tight_limits = "on";
xs2png(gcf(), imageDir + "lab6_ex4_3_periodic.png");
mprintf("4.3(b,c): Tp=4, tau=1; c0=%.6f\n", tau/Tp);
