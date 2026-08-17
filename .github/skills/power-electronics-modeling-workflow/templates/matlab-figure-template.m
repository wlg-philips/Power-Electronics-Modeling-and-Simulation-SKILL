function outputPath = <unit>_plot_<purpose>(data, assetDirectory)
%<UNIT>_PLOT_<PURPOSE> Generate one PNG figure for a defined question.

arguments
    data (1, 1) struct
    assetDirectory (1, 1) string
end

if ~isfolder(assetDirectory)
    mkdir(assetDirectory);
end

figureHandle = figure("Visible", "off", "Color", "white", ...
    "Units", "pixels", "Position", [100, 100, 1400, 850]);
layout = tiledlayout(2, 1, "TileSpacing", "compact", "Padding", "compact");

nexttile(layout);
plot(data.time, data.reference, "LineWidth", 1.4);
hold on;
plot(data.time, data.simulation, "LineWidth", 1.2);
hold off;
grid on;
xlabel("Time (s)");
ylabel("<quantity> (<unit>)");
legend("Reference", "Model", "Location", "best");

nexttile(layout);
plot(data.time, data.error, "LineWidth", 1.2);
grid on;
xlabel("Time (s)");
ylabel("Error (<unit>)");

outputPath = fullfile(assetDirectory, ...
    "<unit>_<purpose>_" + data.caseName + ".png");
exportgraphics(figureHandle, outputPath, "Resolution", 200);
close(figureHandle);
assert(isfile(outputPath) && dir(outputPath).bytes > 0, ...
    "PNG export failed: %s", outputPath);
end
