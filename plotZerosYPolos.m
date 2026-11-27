function plotZerosYPolos(tf_sys)


plotoptions = pzoptions;
plotoptions.Grid = 'on';
plotoptions.Title.FontSize = 16;
plotoptions.XLabel.FontSize = 14;
plotoptions.YLabel.FontSize = 14;
plotoptions.TickLabel.FontSize = 12;
h = pzplot(tf_sys, plotoptions, MarkerSize=20, LineWidth=2.5);



end