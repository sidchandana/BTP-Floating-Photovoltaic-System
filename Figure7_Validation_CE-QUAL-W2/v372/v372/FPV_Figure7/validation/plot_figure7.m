% Figure 7 postprocessor for CE-QUAL-W2 v3.72 FPV run.
% Before running, place w2_surface_temperature.csv in this folder with columns:
%   Day,Tw_sim
% Compare against source-reported monthly reference values; Rahaman et al. report
% that some missing water-temperature records were estimated by regression.
% Day must be day-of-year 1-365 for 2018. If exported W2 JDAY is cumulative
% from the 2017 model start, subtract 365 from 2018 records before saving.

R = readtable('w2_surface_temperature.csv');
if ~all(ismember({'Day','Tw_sim'}, R.Properties.VariableNames))
    error('CSV must contain columns named Day and Tw_sim.');
end

obsDay = [1;32;60;91;121;152;182;213;244;274;305;335];
obsMonth = {'Jan';'Feb';'Mar';'Apr';'May';'Jun';'Jul';'Aug';'Sep';'Oct';'Nov';'Dec'};
TwObs = [24.48;23.65;25.04;22.54;19.64;17.71;15.62;16.60;20.04;19.56;22.54;24.59];

ok = isfinite(R.Day) & isfinite(R.Tw_sim) & R.Day >= 1 & R.Day <= 365;
modelDay = R.Day(ok);
modelTw = R.Tw_sim(ok);
[modelDay, ix] = sort(modelDay);
modelTw = modelTw(ix);
if numel(modelDay) < 2
    error('Need at least two valid daily model output points.');
end

TwSimAtObs = interp1(modelDay, modelTw, obsDay, 'linear', NaN);
valid = isfinite(TwSimAtObs) & isfinite(TwObs) & abs(TwObs) > eps;
relErr = (TwSimAtObs(valid)-TwObs(valid))./TwObs(valid);
ARE = mean(relErr);
RRMSE = sqrt(mean(relErr.^2));

Comparison = table(obsMonth,obsDay,TwObs,TwSimAtObs, ...
    (TwSimAtObs-TwObs)./TwObs, ...
    'VariableNames',{'Month','Day','Tw_reference_C','Tw_simulated_C','Relative_error'});
writetable(Comparison,'FPV_Figure7_comparison.csv');
fprintf('Points compared: %d of 12\nARE: %.6f\nRelative RMSE: %.6f\n', ...
    sum(valid),ARE,RRMSE);

figure('Color','w','Position',[100 100 1000 600]);
plot(modelDay,modelTw,'k-','LineWidth',1.8); hold on;
plot(obsDay,TwObs,'ro','MarkerFaceColor','r','MarkerSize',6);
grid on; xlim([0 335]); ylim([10 30]);
xlabel('Day of year'); ylabel('Water temperature (^{\circ}C)');
legend('Modified CE-QUAL-W2','Source-reported monthly reference values','Location','best');
title(sprintf('Figure 7 water temperature | ARE %.4f | relative RMSE %.4f',ARE,RRMSE));
print(gcf,'Figure7_reproduced.png','-dpng','-r200');
