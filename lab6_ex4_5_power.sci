clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_5_power.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.5: power spectrum of a periodic cosine sum
N = 8;
n = 0:15;
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);
k = 0:7;
c = [2 1 0.5 0.25 0 0.25 0.5 1];
Pk = c.^2;
scf(47); clf(); gcf().figure_size = [1200 850];
subplot(2,1,1);
plot2d3(n, x, color("blue")); xgrid();
xtitle("Periodic Signal (N = 8)", "Sample Index n", "x(n)");
subplot(2,1,2);
plot2d3(k, Pk, color("blue")); xgrid();
xtitle("Discrete Power Spectrum", "Harmonic Index k", "|c(k)|^2");
a0 = gca(); a0.data_bounds = [-0.5 0; 7.5 4.5];
xs2png(gcf(), imageDir + "lab6_ex4_5_power.png");
mprintf("4.5: Theoretical power = 53/8 = %.6f; sum spectrum = %.6f\n",53/8,sum(Pk));
