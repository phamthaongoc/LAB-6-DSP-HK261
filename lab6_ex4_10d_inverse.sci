clc;
clear;
// Export PNG to ../Images relative to this .sci script.
folder = get_absolute_file_path("lab6_ex4_10d_inverse.sci");
imageDir = folder + "../Images/";
if ~isdir(imageDir) then
    mkdir(imageDir);
end

// Exercise 4.10(d): inverse DTFT of piecewise even spectrum
w = linspace(-%pi, %pi, 2001);
X = zeros(1,length(w));
for i = 1:length(w)
    aw = abs(w(i));
    if aw <= %pi/8 | aw >= 7*%pi/8 then
        X(i) = 2;
    elseif (aw >= %pi/8 & aw <= 3*%pi/8) | (aw >= 6*%pi/8 & aw <= 7*%pi/8) then
        X(i) = 1;
    end
end
n = -20:20;
x = zeros(1,length(n));
for i = 1:length(n)
    if n(i)==0 then
        x(i)=7/8;
    else
        m=n(i);
        x(i)=(sin(%pi*m/8)+sin(3*%pi*m/8)-sin(6*%pi*m/8)-sin(7*%pi*m/8))/(%pi*m);
    end
end
scf(52); clf(); gcf().figure_size = [1200 850];
subplot(2,1,1);
plot2d(w, X, color("blue")); xgrid();
xtitle("Piecewise DTFT Spectrum - Exercise 4.10(d)", "Frequency (rad/sample)", "X(w)");
a0=gca(); a0.data_bounds=[-%pi -0.15; %pi 2.3];
subplot(2,1,2);
plot2d3(n, x, color("blue")); xgrid();
xtitle("Inverse DTFT Sequence", "Sample Index n", "x(n)");
xs2png(gcf(), imageDir + "lab6_ex4_10d_inverse.png");
mprintf("4.10(d): x(0) = %.6f\n",x(find(n==0)));
