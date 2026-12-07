clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_4_spectrum.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.4: DTFS of x=[3 2 1 0 1 2], period N=6
N = 6;
xperiod = [3 2 1 0 1 2];
n = 0:17;
x = xperiod(modulo(n,N)+1);
k = 0:N-1;
ck = zeros(1,N);
for kk = 1:N
    ck(kk) = sum(xperiod .* exp(-%i*2*%pi*k(kk)*(0:N-1)/N)) / N;
end
mag = abs(ck);
valid = find(mag > 1.0d-8);
phase = atan(imag(ck(valid)), real(ck(valid)));
scf(46); clf(); gcf().figure_size = [1200 1080];
subplot(3,1,1);
plot2d3(n, x, color("blue")); xgrid();
xtitle("Periodic Discrete-Time Signal (N = 6)", "Sample Index n", "x(n)");
subplot(3,1,2);
plot2d3(k, mag, color("blue")); xgrid();
xtitle("DTFS Magnitude", "Harmonic Index k", "|c(k)|");
subplot(3,1,3);
// Phase is undefined when c(k)=0, so only show nonzero coefficients.
plot2d3(k(valid), phase, color("blue")); xgrid();
xtitle("DTFS Phase (nonzero bins)", "Harmonic Index k", "Phase (rad)");
a0 = gca(); a0.data_bounds = [-0.5 -0.2; 5.5 0.2];
// Mark zero-phase coefficients explicitly (zero stems alone are invisible).
for j = 1:length(valid)
    hmark = xarc(k(valid(j))-0.07, 0.025, 0.14, 0.05, 0, 360*64);
    hmark.foreground = color("blue");
    hmark.thickness = 2;
end
xs2png(gcf(), imageDir + "lab6_ex4_4_spectrum.png");
Pt = sum(xperiod.^2)/N;
Pf = sum(mag.^2);
mprintf("4.4: Power time = %.6f, power frequency = %.6f\n", Pt, Pf);
