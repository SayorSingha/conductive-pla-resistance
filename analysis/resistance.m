clear;
clc;
close all;
% Resistance measurements (ohms)
data = [
   129.5 142.5 130.2
   54.5 55.7 56.9
   187.2 125.0 130.5
   51.7 49.6 49.8
   194.5 200.0 197.7
   81.1 81.8 83.4
   209.5 203.6 210.0
   75.8 76.8 76.1
   ];
% Average of the three readings for each run
avg = mean(data, 2);
sd = std(data, 0, 2);
run = (1:8)';
results = table(run, avg, sd);
disp(results);
% Layer heights
x = [0.20 0.28];
% Resistance for each combination
y1 = [avg(1) avg(3)];  % 15% infill, 10 mm
y2 = [avg(2) avg(4)];  % 100% infill, 10 mm
y3 = [avg(5) avg(7)];  % 15% infill, 20 mm
y4 = [avg(6) avg(8)];  % 100% infill, 20 mm
figure('Color', 'white', 'Position', [100 100 1000 650]);
plot(x, y1, 'b-o', 'LineWidth', 2, 'MarkerSize', 8);
hold on;
plot(x, y2, 'r-s', 'LineWidth', 2, 'MarkerSize', 8);
plot(x, y3, 'b--o', 'LineWidth', 2, 'MarkerSize', 8);
plot(x, y4, 'r--s', 'LineWidth', 2, 'MarkerSize', 8);
xlabel('Layer Height (mm)', 'FontSize', 16, 'Color', 'black');
ylabel('Average Resistance (\Omega)', 'FontSize', 16, 'Color', 'black');
title('Resistance vs. Layer Height', 'FontSize', 20, 'Color', 'black');
lgd = legend('15% infill, 10 mm', '100% infill, 10 mm', ...
   '15% infill, 20 mm', '100% infill, 20 mm', ...
   'Location', 'southoutside', 'NumColumns', 2);
set(lgd, 'TextColor', 'black', 'Color', 'white', 'FontSize', 12);
set(gca, 'Color', 'white', 'XColor', 'black', ...
   'YColor', 'black', 'FontSize', 14);
xticks([0.20 0.28]);
xticklabels({'0.20', '0.28'});
xlim([0.19 0.29]);
ylim([0 250]);
grid on;
hold off;
% Balanced 2^3 factorial design with three independent prints per cell.
% Columns A, B and C code infill, layer height and length as low/high.
A = [-1;1;-1;1;-1;1;-1;1];
B = [-1;-1;1;1;-1;-1;1;1];
C = [-1;-1;-1;-1;1;1;1;1];
contrasts = [A B C A.*B A.*C B.*C A.*B.*C];
terms = ["Infill"; "Layer height"; "Length"; "Infill x height"; ...
         "Infill x length"; "Height x length"; "Infill x height x length"];
assert(size(data,1) == 8 && size(data,2) == 3);
% Each orthogonal contrast compares four high and four low cell means.
effectOhms = contrasts' * avg / 4;
sumSquares = numel(data) * effectOhms.^2 / 4;
errorDF = numel(data) - size(data,1);
errorSS = sum((data - avg).^2, 'all');
assert(abs(sum(sumSquares) + errorSS - sum((data - mean(data(:))).^2,'all')) < 1e-8);
F = sumSquares / (errorSS / errorDF);
% Upper tail of F(1, errorDF), evaluated with base MATLAB.
pValue = betainc(errorDF ./ (errorDF + F), errorDF/2, 0.5);
anovaTable = table(terms, effectOhms, sumSquares, F, pValue);
disp(anovaTable);
