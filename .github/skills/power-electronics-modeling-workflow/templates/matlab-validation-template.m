function metrics = <unit>_compare_results(reference, simulation, parameters)
%<UNIT>_COMPARE_RESULTS Compare independent reference and model outputs.

commonTime = <unit>_common_time_grid(reference, simulation, parameters);
referenceData = <unit>_resample(reference, commonTime);
simulationData = <unit>_resample(simulation, commonTime);

metrics = struct();
metrics.time = commonTime;
metrics.signals = struct();

signalNames = ["state_1", "output_1"];
for signalName = signalNames
    referenceValues = referenceData.(signalName);
    simulationValues = simulationData.(signalName);
    errorValues = simulationValues - referenceValues;
    metrics.signals.(signalName).maxAbsError = max(abs(errorValues), [], "all");
    metrics.signals.(signalName).rmsError = sqrt(mean(errorValues.^2, "all"));
    metrics.signals.(signalName).reference = referenceValues;
    metrics.signals.(signalName).simulation = simulationValues;
    metrics.signals.(signalName).error = errorValues;
end

% Add task-specific metrics here: settling time, overshoot, ripple,
% saturation ratio, switching events, common-mode or differential-mode error.
end
