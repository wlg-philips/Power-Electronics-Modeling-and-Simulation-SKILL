function results = <unit>_run(options)
%<UNIT>_RUN Run one reproducible power-electronics workflow.

arguments
    options.caseName (1, 1) string = "baseline"
    options.runSimulation (1, 1) logical = true
    options.runReference (1, 1) logical = true
    options.generatePlots (1, 1) logical = true
    options.saveResults (1, 1) logical = true
    options.printSummary (1, 1) logical = true
    options.simulationMode (1, 1) string = "normal"
end

assert(any(options.simulationMode == ["normal", "accelerator"]), ...
    "simulationMode must be normal or accelerator.");

scriptDirectory = fileparts(mfilename("fullpath"));
projectDirectory = fileparts(scriptDirectory);
modelPath = <model_path_selector>(projectDirectory, "<model_file>.slx");
assetDirectory = fullfile(projectDirectory, "assets");
resultDirectory = fullfile(projectDirectory, "results");
if ~isfolder(assetDirectory), mkdir(assetDirectory); end
if ~isfolder(resultDirectory), mkdir(resultDirectory); end

parameters = <unit>_parameters(options.caseName);
inputData = <unit>_build_input(parameters, options.caseName);

results = struct();
results.caseName = options.caseName;
results.parameters = parameters;
results.execution = options;
results.modelPath = modelPath;
results.input = inputData;

if options.runReference
    results.reference = <unit>_run_reference(inputData, parameters);
else
    results.reference = struct();
end

if options.runSimulation
    results.simulation = <unit>_run_simulation( ...
        modelPath, inputData, parameters, options.simulationMode);
else
    results.simulation = struct();
end

if options.runReference && options.runSimulation
    results.metrics = <unit>_compare_results( ...
        results.reference, results.simulation, parameters);
else
    results.metrics = struct();
end

if options.generatePlots
    <unit>_plot_results(results, assetDirectory);
end
if options.saveResults
    save(fullfile(resultDirectory, ...
        "<unit>_" + options.caseName + ".mat"), "results");
end
if options.printSummary
    <unit>_print_summary(results);
end
end
