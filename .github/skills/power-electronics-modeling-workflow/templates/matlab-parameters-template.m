function parameters = <unit>_parameters(caseName)
%<UNIT>_PARAMETERS Define one auditable parameter snapshot.

arguments
    caseName (1, 1) string = "baseline"
end

parameters = struct();
parameters.caseName = caseName;
parameters.units = "SI";
parameters.sampleTime = <sample_time>;
parameters.controlTime = <control_time>;
parameters.stopTime = <stop_time>;
parameters.solver = "<solver_name>";
parameters.maxStep = <max_step>;

% Power-stage nominal parameters.
parameters.power = struct();
parameters.power.<parameter_name> = <value>;

% Measurement and controller parameters.
parameters.measurement = struct();
parameters.measurement.<parameter_name> = <value>;
parameters.controller = struct();
parameters.controller.<parameter_name> = <value>;

% Validate the snapshot before it reaches a model or reference function.
assert(isfinite(parameters.sampleTime) && parameters.sampleTime > 0);
assert(isfinite(parameters.controlTime) && parameters.controlTime > 0);
assert(parameters.sampleTime <= parameters.controlTime);
assert(isfinite(parameters.stopTime) && parameters.stopTime > 0);
assert(isfinite(parameters.maxStep) && parameters.maxStep > 0);
end
