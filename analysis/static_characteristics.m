clear;
clc;
load("/MATLAB Drive/test_log_11-Nov-2026/test_log_11-Nov-2026_18-38.mat")
%load("/MATLAB Drive/test_log_11-Nov-2026/test_log_11-Nov-2026_18-51.mat");

function R = pyramid(n)
    R = [linspace(0, 1, n / 2) linspace(1, 0, n / 2)];
end

test_len =  15;
inp_ampl = 1.0;

window_width = test_len / out.out_Newton(1).TimeInfo.Increment;

inp = pyramid(window_width) * inp_ampl;
outp = double(out.out_measure.Data(:, 2))*321*283/55/203/1000-5.5;

cnv = conv(inp, outp);

[~, max_idx] = max(cnv);

outp_trimmed = outp(max_idx - window_width : max_idx);

ifs = zeros(1, 10);

for i = 1:length(ifs)
    [pf, info] = polyfit([inp 0], outp_trimmed, i);
    ifs(i) = info.normr;
    pfs{i} = pf;
end

pf_chosen = pfs{4};

ax1 = axes(clf(figure(1)), "NextPlot", "add");
ax2 = axes(clf(figure(2)), "NextPlot", "add");
ax3 = axes(clf(figure(3)), "NextPlot", "add");

% plot 1
plot(ax1, outp_trimmed);
plot(ax1, inp * max(outp));

% plot 2
polyx = linspace(min(inp), max(inp), 1000);

plot(ax2, [inp 0], outp_trimmed);
plot(ax2, polyx, polyval(pf_chosen, polyx), "LineWidth", 2);

% plot 3
plot(ax3, ifs);
