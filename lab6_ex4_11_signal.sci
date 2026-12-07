clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_11_signal.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.11: y(n) = x_even(n+2) - j*x_odd(n)
n = -5:3;
yreal = [0.5 0 1 2 1 0 0.5 0 0];
yimag = [0 0 -0.5 0 2 0 -2 0 0.5];
mag = sqrt(yreal.^2 + yimag.^2);
scf(53); clf(); gcf().figure_size = [1200 1050];
subplot(3,1,1);
plot2d3(n, yreal, color("blue")); xgrid();
xtitle("Real Part of Output y(n)", "Sample Index n", "Re{y(n)}");
subplot(3,1,2);
plot2d3(n, yimag, color("blue")); xgrid();
xtitle("Imaginary Part of Output y(n)", "Sample Index n", "Im{y(n)}");
subplot(3,1,3);
plot2d3(n, mag, color("blue")); xgrid();
xtitle("Output Magnitude", "Sample Index n", "|y(n)|");
xs2png(gcf(), imageDir + "lab6_ex4_11_signal.png");
mprintf("4.11: n=0 -> y(0)=%.1f+j%.1f\n",yreal(find(n==0)),yimag(find(n==0)));
