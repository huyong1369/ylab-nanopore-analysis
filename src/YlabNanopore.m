classdef YlabNanopore < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                       matlab.ui.Figure
        TabGroup                       matlab.ui.container.TabGroup
        NanoporeEventDetection         matlab.ui.container.Tab
        GridLayout23                   matlab.ui.container.GridLayout
        check_all_4                    matlab.ui.control.CheckBox
        check_all_3                    matlab.ui.control.CheckBox
        Folder_List2                   matlab.ui.control.Table
        check_all_2                    matlab.ui.control.CheckBox
        Stop2                          matlab.ui.control.Button
        Importing_Event_Detection      matlab.ui.control.Button
        Original_current_input2        matlab.ui.control.Button
        Clear_the_chart_2              matlab.ui.control.Button
        save_the_image_5               matlab.ui.control.Button
        Overall_Inspection_Chart       matlab.ui.container.Panel
        GridLayout22                   matlab.ui.container.GridLayout
        Preview_of_effectUIAxes_2      matlab.ui.control.UIAxes
        Overall_Inspection_ChartUIAxe  matlab.ui.control.UIAxes
        Display_the_original_data      matlab.ui.container.Panel
        Display_the_original_dataUIAxes  matlab.ui.control.UIAxes
        Select_folder2                 matlab.ui.control.Button
        setting                        matlab.ui.container.Panel
        GridLayout19                   matlab.ui.container.GridLayout
        PolarityDropDown               matlab.ui.control.DropDown
        Label_8                        matlab.ui.control.Label
        MaxTime                        matlab.ui.control.NumericEditField
        msLabel                        matlab.ui.control.Label
        Dynamicwindow                  matlab.ui.control.NumericEditField
        DynamicwindowsLabel            matlab.ui.control.Label
        Threshold_multiplier           matlab.ui.control.NumericEditField
        Label_7                        matlab.ui.control.Label
        Auto                           matlab.ui.control.CheckBox
        Label2                         matlab.ui.control.Label
        Label_6                        matlab.ui.control.Label
        Baselineleveling               matlab.ui.control.CheckBox
        Low_pass_filter_cut_off_frequency  matlab.ui.control.NumericEditField
        LowpassfilteringHzLabel        matlab.ui.control.Label
        Detectionmode                  matlab.ui.container.Panel
        Detection_mode                 matlab.ui.container.CheckBoxTree
        Manualmode                     matlab.ui.container.TreeNode
        Linearbaseline                 matlab.ui.container.TreeNode
        Gaussianbaseline               matlab.ui.container.TreeNode
        Linearmode                     matlab.ui.container.TreeNode
        Gaussianmode                   matlab.ui.container.TreeNode
        Windowmode                     matlab.ui.container.TreeNode
        Confirmparameters              matlab.ui.control.Button
        EffectPreview                  matlab.ui.control.Button
        Event_Visualization            matlab.ui.container.Tab
        Adjust_the_bin2                matlab.ui.control.Button
        Waveform_diagram               matlab.ui.container.Panel
        Page_number                    matlab.ui.control.NumericEditField
        Previous_page                  matlab.ui.control.Button
        Next_page                      matlab.ui.control.Button
        Waveform_diagramUIAxes         matlab.ui.control.UIAxes
        Show_the_picture               matlab.ui.control.Button
        Clear_the_chart_3              matlab.ui.control.Button
        Data_analysis                  matlab.ui.container.Panel
        GridLayout12                   matlab.ui.container.GridLayout
        Total_number_of_events         matlab.ui.control.NumericEditField
        Label_11                       matlab.ui.control.Label
        TimeDate                       matlab.ui.control.NumericEditField
        Label_10                       matlab.ui.control.Label
        Amplitude                      matlab.ui.control.NumericEditField
        Label_9                        matlab.ui.control.Label
        Single_file                    matlab.ui.container.Panel
        GridLayout20                   matlab.ui.container.GridLayout
        blocking_timeUIAxes            matlab.ui.control.UIAxes
        scatter_plot                   matlab.ui.control.UIAxes
        AmplitudeUIAxes                matlab.ui.control.UIAxes
        save_the_image_3               matlab.ui.control.Button
        Folder_List2_2                 matlab.ui.control.Table
    end


    % Public properties that correspond to the Simulink model
    properties (Access = public, Transient)
        Simulation simulink.Simulation
    end

%% ==================== Properties Section (Properties) - Complete Revised Version ====================

% Event Detection Module Properties - prefix all property names with"Event"
properties (Access = public)
    % File Management Properties
    EventSelectedFolder = ''                    % currently selected folder path
    EventCurrentFile = ''                       % currently selected file path
    EventSelectedFileIndex = 0                  % currently selected file index
    EventABFFiles = {}                         % ABFFile List
    EventFileSelection = []                     % file selection status(logical array)
    
    % Data Processing Properties
    EventCurrentRawData = []                    % current raw current data
    EventCurrentFilteredData = []               % current filtered current data
    EventCurrentBaseline = []                   % current baseline data
    EventCurrentTime = []                       % current time axis
    EventCurrentFS = []                         % current sampling rate
    EventCurrentVoltage = 0                     % current voltage
    EventCurrentDtUs = []                       % sampling interval(microseconds)
    
    % Processing Parameter Properties
    EventParams = struct()                      % processing parameter structure
    EventProcessMode = 'manual'                 % processing mode
    EventAutoMode = true                        % automatic mode
    
    % Detection Result Properties
    EventDetectionResults = {}                  % detection results for all files
    EventCurrentEvents = struct()               % current file's event results
    EventThresholdSequence = []                 % threshold sequence(for display)
    EventResultsMap = containers.Map()          % mapping from filenames to results

    % ===== SNR related =====
    EventFileSNR = containers.Map();   % key: filename, value: SNR

    
    % Manual Mode Interface Properties
    EventManualFigure = []                      % manual mode interactive window
    EventManualAxes = []                        % manual mode axes
    EventRegionBounds = []                      % region boundary points
    EventRegionLines = []                       % region boundary line handles
    EventThresholdLines = []                    % threshold line handles
    EventThresholdLabels = []                   % threshold label handles
    EventRegions = []                           % finalized regions
    EventThresholds = []                        % finalized thresholds
    EventIsLocked = false                       % whether regions are locked
    EventDraggingThreshold = false              % whether a threshold is being dragged
    EventDragRegionIdx = 0                      % index of the region being dragged
    EventInteractionData = struct()             % interaction data storage
    
    % Visualization Properties
    EventProcessedFolders = {}                  % processed folder list
    EventVisualizationData = containers.Map()   % visualization data mapping
    EventCurrentWaveformPage = 1                % current waveform page
    EventMaxWaveformPage = 1                    % maximum waveform page
    EventWaveformsPerPage = 20                  % number of waveforms per page
    EventCurrentDisplayData = struct()          % currently displayed data
    
    % Interface State Properties
    EventIsProcessing = false                   % whether processing is in progress
    EventIsPreviewMode = false                  % whether preview mode is active
    EventCurrentDisplayFolder = ''              % currently displayed folder
    EventSelectedVisualizationFolder = ''       % selected visualization folder
    
    % Save Path Properties
    EventSavePath = ''                          % image save path
    EventResultsPath = ''                       % results save path
    
    % temporary display data
    EventTempFilteredData = []                  % temporary filtered data(for preview)
    EventTempBaseline = []                      % temporary baseline data(for preview)
    EventTempTime = []                          % temporary time data(for preview)

    % Detection Mode Selection Properties
    EventLastSelectedModes = {}                 % previously selected mode list
    EventModeSelectionLocked = false            % mode selection lock flag

    % fixed-threshold constant for window mode(added)
    EventWINDOW_FIXED_THRESHOLD = true          % use fixed-threshold mode


    EventHistogramBin = 70                  % Histogrambincount, default70
end

% Constant Properties
properties (Access = public, Constant)
    % Detection Mode Constants
    EventMODE_MANUAL = 'manual'
    EventMODE_LINEAR = 'linear'  
    EventMODE_GAUSSIAN = 'gaussian'
    EventMODE_WINDOW = 'window'
    
    % Baseline Method Constants
    EventBASELINE_LINEAR = 'linear_fit'
    EventBASELINE_GAUSSIAN = 'gaussian_smooth'
    EventBASELINE_DYNAMIC = 'dynamic_median'
    
    % Default Parameter Constants
    EventDEFAULT_CUTOFF = 3000                  % default filter frequency
    EventDEFAULT_SIGMA = 6                      % default threshold multiplier
    EventDEFAULT_WINDOW = 0.1                   % default dynamic window
    EventDEFAULT_MAXTIME = 100                % default maximum event duration
    EventDEFAULT_MAXITER = 10                   % default maximum number of iterations
    EventDEFAULT_BASELINE_TOL = 0.03            % default baseline tolerance(manual mode)
    EventDEFAULT_BASELINE_TOL_WINDOW = 0.05     % default baseline tolerance(window mode)
    
    % Visualization Constants
    EventFIG_WIDTH = 1200                       % figure width
    EventFIG_HEIGHT = 400                       % figure height
    EventDPI = 300                              % image resolution
    EventMANUAL_FIG_WIDTH = 1200                % manual mode window width
    EventMANUAL_FIG_HEIGHT = 600                % manual mode window height
    
    % Color Constants
    EventCOLOR_CURRENT = [0, 0, 1]              % current color(blue)
    EventCOLOR_BASELINE = [0, 0, 0]             % baseline color(black)
    EventCOLOR_THRESHOLD = [1, 0, 1]            % threshold color(magenta)
    EventCOLOR_EVENTS = [1, 0, 0]               % event color(red)
    EventCOLOR_AMPLITUDE = [0.8, 0.2, 0.2]     % amplitude histogram color
    EventCOLOR_DWELLTIME = [0.2, 0.6, 0.8]     % dwell-time histogram color
    EventCOLOR_SCATTER = [0.2, 0.6, 0.8]       % scatter plot color
    EventCOLOR_REGION_BOUNDARY = [0, 0, 0]      % region boundary color(black)
    EventCOLOR_THRESHOLD_DRAG = [1, 0, 0]       % draggable threshold line color(red)
    
    % Interaction Constants
    EventMOUSE_TOLERANCE = 0.02                 % mouse click tolerance(relative toXpercentage of the axis range)
    EventTHRESHOLD_LINE_WIDTH = 4               % threshold line width
    EventREGION_LINE_WIDTH = 2                  % region boundary line width
    
    % Event Detection Constants
    EventEVENT_POLARITY_DOWN = 1                % downward event(positive polarity)
    EventEVENT_POLARITY_UP = -1                 % upward event(negative polarity)
    
    % Iterative Detection Constants(window mode)
    EventWINDOW_MAX_ITERATIONS = 10             % maximum iterations for window mode
    EventWINDOW_BASELINE_TOL = 0.05             % window mode baseline tolerance
    
    % Adaptive Threshold Constants(linear/Gaussian mode)
    EventADAPTIVE_WINDOW_SEC = 0.5              % adaptive threshold calculation window(seconds)
    EventBASELINE_REGRESSION_TOL = 0.01         % baseline regression tolerance coefficient

    % Boundary Detection Parameter Constants(added)
    EventDEFAULT_CHECK_WINDOW = 5           % default check window size
    EventDEFAULT_BOUNDARY_TOLERANCE = 0.02  % default boundary tolerance
    EventDEFAULT_SLOPE_THRESHOLD = 0.015    % default slope threshold

    
end

% Internal State Properties(private)
properties (Access = private)

    % New Fixed-Threshold Properties
    EventFixedThreshold = []                    % fixed threshold value
    EventFixedBaselineMu = []                   % fixed baseline mean
    EventFixedBaselineSigma = []                % fixed baseline standard deviation
    
    % Interface Update Flags
    EventNeedUpdateDisplay = false              % needs display update
    EventNeedUpdateTable = false                % needs table update
    EventNeedUpdateVisualization = false        % needs visualization update
    
    % File Monitoring
    EventLastModified = []                      % file last-modified time
    
    % Error Handling
    EventLastError = ''                         % last error message
    EventErrorCount = 0                         % error count
    
    % Manual Mode Internal State
    EventManualCurrentData = []                 % manual mode current data
    EventManualBaselineData = []                % manual mode baseline data
    EventManualTimeData = []                    % manual mode time data
    EventManualControlPanel = []                % manual mode control panel
    EventManualInstructionText = []             % manual mode instruction text
    EventManualStatusLabel = []                 % manual mode status label
    
    % Performance Optimization Properties
    EventCacheEnabled = true                    % whether caching is enabled
    EventMaxCacheSize = 100                     % maximum cache size

    EventCurrentTimeUnit = 's'        % current time unit
    EventCurrentCurrentUnit = 'nA'    % current current unit
    EventVisualizationFolderSelection = []  % used to store visualization folder selection state

end

        
methods (Access = private)
            
        %% I, File Management and Loading Functions

% modified function names and functionality
function success = loadMultiFormatFilesno_2(app, folder_path)
    success = false;
    try
        % scan files in multiple formats
        abf_info = dir(fullfile(folder_path, '*.abf'));
        xls_info = dir(fullfile(folder_path, '*.xls'));
        xlsx_info = dir(fullfile(folder_path, '*.xlsx'));
        csv_info = dir(fullfile(folder_path, '*.csv'));
        
        all_files = [abf_info; xls_info; xlsx_info; csv_info];
        
        if isempty(all_files)
            uialert(app.UIFigure, 'no supported files found(ABF/XLS/XLSX/CSV)! ', 'Error');
            return;
        end

        app.EventABFFiles = cell(length(all_files), 1);
        for i = 1:length(all_files)
            app.EventABFFiles{i} = fullfile(all_files(i).folder, all_files(i).name);
        end

        app.EventFileSelection = true(length(app.EventABFFiles), 1);
        success = true;

        updateFileTableno_2(app);
        fprintf('Found %d files\n', length(app.EventABFFiles));

    catch ME
        uialert(app.UIFigure, sprintf('error while loading files: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
end

function updateFileTableno_2(app)
    % update file selection table - add select-all synchronization
    
    if isempty(app.EventABFFiles)
        app.Folder_List2.Data = {};
        return;
    end

    n = length(app.EventABFFiles);
    data = cell(n, 3);   % checked | filename | SNR

    for i = 1:n
        [~, name, ~] = fileparts(app.EventABFFiles{i});
        
        % use the internal selection-state array
        if ~isempty(app.EventFileSelection) && i <= length(app.EventFileSelection)
            data{i,1} = app.EventFileSelection(i);
        else
            data{i,1} = false;
        end
        
        data{i,2} = name;

        if isKey(app.EventFileSNR, name)
            data{i,3} = app.EventFileSNR(name);
        else
            data{i,3} = NaN;
        end
    end

    app.Folder_List2.ColumnName = {'Use', 'File', 'SNR'};
    app.Folder_List2.Data = data;

    % ===== SNR < 3 highlight in red =====
    s = uistyle('BackgroundColor',[1 0.8 0.8]);
    removeStyle(app.Folder_List2);

    for i = 1:n
        if ~isnan(data{i,3}) && data{i,3} < 3
            addStyle(app.Folder_List2, s, 'row', i);
        end
    end
    
    % update select-all checkbox state(if all are selected, then check Select All)
    if n > 0
        allSelected = all([data{:,1}]);
        app.check_all_2.Value = allSelected;
    end
end


%load data for the currently selected file
function [success, current_raw, dt_ms] = loadCurrentFileno_2(app, file_path)
    success = false;
    current_raw = [];
    dt_ms = [];

      % ===== added: clear old data before loading a new file, avoid length mismatches =====
    app.EventCurrentRawData = [];
    app.EventCurrentFilteredData = [];
    app.EventCurrentBaseline = [];
    app.EventCurrentTime = [];
    app.EventThresholdSequence = [];
    % ===== end of additions =====

    try
        [~, ~, ext] = fileparts(file_path);
        
        switch lower(ext)
            case '.abf'
                % ABF file processing(preserve the original logic)
                [data, dt_ms, h] = abfload(file_path);
                current_raw = data(:, 1);
                
                % extract voltage information
                if size(data, 2) > 1
                    app.EventCurrentVoltage = round(data(1, 2));
                else
                    app.EventCurrentVoltage = extractVoltageFromFilenameno_2(app, file_path);
                end
                
                % calculate the time axis and sampling rate
                app.EventCurrentFS = 1/(dt_ms*1e-6);
                app.EventCurrentTime = (0:length(current_raw)-1)' * dt_ms * 1e-6;
                app.EventCurrentDtUs = dt_ms;
                
                % ABF unit identification
                try
                    if isfield(h, 'recChUnits') && length(h.recChUnits) >= 1
                        app.EventCurrentCurrentUnit = strtrim(h.recChUnits{1});
                    else
                        app.EventCurrentCurrentUnit = autoDetectCurrentUnit(app, current_raw);
                    end
                catch
                    app.EventCurrentCurrentUnit = 'nA';
                end
                app.EventCurrentTimeUnit = 's';
                
            case {'.xls', '.xlsx', '.csv'}
                % Excel/CSV file processing
                data = readmatrix(file_path);
                if size(data, 2) < 2
                    error('the file must contain at least two columns(time and current)');
                end
                
                time = data(:, 1);
                current_raw = data(:, 2);
                
                % clean invalid data
                validIdx = ~(isnan(time) | isnan(current_raw) | isinf(time) | isinf(current_raw));
                time = time(validIdx);
                current_raw = current_raw(validIdx);
                
                % calculate the sampling rate
                if length(time) > 1
                    dt = mean(diff(time));
                    app.EventCurrentFS = 1 / dt;
                    dt_ms = dt * 1e6;  % convert to microseconds
                else
                    app.EventCurrentFS = 1;
                    dt_ms = 1e6;
                end
                
                app.EventCurrentTime = time;
                app.EventCurrentDtUs = dt_ms;
                app.EventCurrentVoltage = 0;  % Excel/CSV no voltage information
                
                % try to identify units from the header
                [app.EventCurrentTimeUnit, app.EventCurrentCurrentUnit] = ...
                    parseUnitsFromFile(app, file_path);
                
            otherwise
                error('unsupported file format: %s', ext);
        end
        
        app.EventCurrentRawData = current_raw;
        success = true;


        fprintf('file loaded successfully: %s\nsampling rate: %.0f Hz\ntime unit: %s, current unit: %s\n', ...
            extractFileNameno_2(app, file_path), app.EventCurrentFS, ...
            app.EventCurrentTimeUnit, app.EventCurrentCurrentUnit);

    catch ME
        uialert(app.UIFigure, sprintf('failed to read file: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
end

% automatically detect the current unit(based on the magnitude of the values)
function unit = autoDetectCurrentUnit(app, current)
    maxVal = max(abs(current));
    if maxVal < 1e-9
        unit = 'pA';
    elseif maxVal < 1e-6
        unit = 'nA';
    elseif maxVal < 1e-3
        unit = 'μA';
    else
        unit = 'mA';
    end
end

% parse units from the file header
function [timeUnit, currentUnit] = parseUnitsFromFile(app, file_path)
    timeUnit = 's';
    currentUnit = 'nA';
    try
        [~, ~, ext] = fileparts(file_path);
        if strcmpi(ext, '.csv')
            fid = fopen(file_path, 'r');
            headerLine = fgetl(fid);
            fclose(fid);
            headers = strsplit(headerLine, ',');
        else
            [~, ~, raw] = xlsread(file_path);
            headers = raw(1, :);
        end
        
        if length(headers) >= 2
            timeUnit = extractTimeUnitSymbol_no2(app, char(headers{1}));
            currentUnit = extractCurrentUnitSymbol_no2(app, char(headers{2}));
        end
    catch
        % parsing failed, use default values
    end
end

function unitSymbol = extractTimeUnitSymbol_no2(app, headerStr)
    headerStr = lower(headerStr);
    if contains(headerStr, 'ms')
        unitSymbol = 'ms';
    elseif contains(headerStr, 'μs') || contains(headerStr, 'us')
        unitSymbol = 'μs';
    elseif contains(headerStr, 'min')
        unitSymbol = 'min';
    else
        unitSymbol = 's';
    end
end

function unitSymbol = extractCurrentUnitSymbol_no2(app, headerStr)
    headerStr = lower(headerStr);
    if contains(headerStr, 'pa')
        unitSymbol = 'pA';
    elseif contains(headerStr, 'na')
        unitSymbol = 'nA';
    elseif contains(headerStr, 'μa') || contains(headerStr, 'ua')
        unitSymbol = 'μA';
    elseif contains(headerStr, 'ma')
        unitSymbol = 'mA';
    else
        unitSymbol = 'nA';
    end
end

%extract voltage information from the filename
function voltage = extractVoltageFromFilenameno_2(app, filename)
        % extract voltage information from the filename
        try
            numbers = regexp(filename, '\d+', 'match');
            if length(numbers) >= 3
                voltage = str2double(numbers{end-2});
            else
                voltage = 0;
            end
        catch
            voltage = 0;
        end
    end

%extract the filename
function filename = extractFileNameno_2(app, full_path)
        % extract the filename
        [~, filename, ~] = fileparts(full_path);
    end


%% II, Data Preprocessing Functions

%preprocess the current data
function success = preprocessCurrentDatano_2(app)
        % preprocess the current data
        success = false;
        
        try
            if isempty(app.EventCurrentRawData)
                return;
            end
            
            % determine the processing order based on the mode
            if strcmp(app.EventParams.process_mode, app.EventMODE_WINDOW)
                % window mode: calculate the baseline first, then filter
                app.EventCurrentBaseline = calculateBaselineno_2(app, ...
                    app.EventCurrentRawData, app.EventParams, app.EventCurrentFS);
                app.EventCurrentFilteredData = applyLowpassFilterno_2(app, ...
                    app.EventCurrentRawData, app.EventCurrentFS, app.EventParams.cutoff_low);
            else
                % other modes: filter first, then calculate the baseline
                app.EventCurrentFilteredData = applyLowpassFilterno_2(app, ...
                    app.EventCurrentRawData, app.EventCurrentFS, app.EventParams.cutoff_low);
                app.EventCurrentBaseline = calculateBaselineno_2(app, ...
                    app.EventCurrentFilteredData, app.EventParams, app.EventCurrentFS);
            end
            
            % baseline leveling
            if app.EventParams.do_baseline_flat
                app.EventCurrentFilteredData = app.EventCurrentFilteredData - app.EventCurrentBaseline;
                app.EventCurrentBaseline = zeros(size(app.EventCurrentBaseline));
            end
            
            success = true;
            
        catch ME
            uialert(app.UIFigure, sprintf('data preprocessing failed: %s', ME.message), 'Error');
            app.EventLastError = ME.message;
        end
    end

%apply low-pass filtering
function current_filt = applyLowpassFilterno_2(app, current_raw, fs, cutoff_freq)
    current_filt = current_raw;  % return the raw data by default
    
    try
         % ✅ added: check and adjust filter parameters
        adjustFilterParameters_no2(app, fs);
        
        % check whether filtering should be skipped
        if cutoff_freq <= 0
            fprintf('skip low-pass filtering(cutoff frequency <= 0)\n');
            return;
        end
        
        nyquistFreq = fs / 2;
        
        % frequency limit check
        if cutoff_freq >= nyquistFreq
            maxAllowedFreq = nyquistFreq * 0.9;
            
            % sampling rate is too low, skip filtering entirely
            if maxAllowedFreq < 1
                fprintf('Warning: sampling rate is too low (%.2f Hz), skip low-pass filtering\n', fs);
                return;
            end
            
            % automatically adjust the frequency
            fprintf('Warning: low-pass filter frequency (%.1f Hz) exceeds the Nyquist frequency (%.1f Hz)\n', ...
                cutoff_freq, nyquistFreq);
            fprintf('automatically adjust to %.1f Hz for filtering\n', maxAllowedFreq);
            normalizedFreq = maxAllowedFreq / nyquistFreq;
            
            try
                [b, a] = butter(4, normalizedFreq, 'low');
                current_filt = filtfilt(b, a, current_raw);
            catch ME
                fprintf('filtering failed: %s\nskip the filtering step\n', ME.message);
            end
        else
            % filtering within the normal range
            normalizedFreq = cutoff_freq / nyquistFreq;
            normalizedFreq = min(max(normalizedFreq, 0.001), 0.999);  % limit to a safe range
            
            try
                [b, a] = butter(4, normalizedFreq, 'low');
                current_filt = filtfilt(b, a, current_raw);
            catch ME
                fprintf('filtering failed: %s\nskip the filtering step\n', ME.message);
            end
        end
        
    catch ME
        fprintf('error during filtering: %s\nuse the raw data\n', ME.message);
    end
end

% smart filter parameter checking and adjustment(call after loading the file)
function adjustFilterParameters_no2(app, fs)
    % intelligently adjust filter parameters based on the sampling rate
    nyquistFreq = fs / 2;

    if app.EventParams.cutoff_low >= nyquistFreq
        suggestedFreq = round(fs / 4);
        suggestedFreq = max(suggestedFreq, 1);

        choice = uiconfirm(app.UIFigure, ...
            sprintf(['Current cutoff (%.0f Hz) is too high for sample rate (%.1f Hz)\n\n' ...
                    'Nyquist frequency: %.1f Hz\n' ...
                    'Suggested value: %.0f Hz\n\n' ...
                    'Adjust filter parameters automatically?'], ...
                    app.EventParams.cutoff_low, fs, nyquistFreq, suggestedFreq), ...
            'Filter parameter adjustment', ...
            'Options', {'Auto adjust', 'Skip filtering', 'Set manually', 'Cancel'}, ...
            'DefaultOption', 1);

        switch choice
            case 'Auto adjust'
                app.EventParams.cutoff_low = suggestedFreq;
                app.Low_pass_filter_cut_off_frequency.Value = suggestedFreq;
                fprintf('filter frequency automatically adjusted to: %.0f Hz\n', suggestedFreq);
            case 'Skip filtering'
                app.EventParams.cutoff_low = 0;
                app.Low_pass_filter_cut_off_frequency.Value = 0;
                fprintf('low-pass filtering has been disabled\n');
            case 'Set manually'
                newFreq = inputdlg('Enter a new low-pass cutoff frequency (Hz):', ...
                    'Manual settings', 1, {num2str(suggestedFreq)});
                if ~isempty(newFreq)
                    app.EventParams.cutoff_low = str2double(newFreq{1});
                    app.Low_pass_filter_cut_off_frequency.Value = app.EventParams.cutoff_low;
                    fprintf('filter frequency has been set to: %.0f Hz\n', app.EventParams.cutoff_low);
                end
            case 'Cancel'
                % keep the original parameters
        end
    end
end

%% III, Baseline Calculation Functions

%unified baseline calculation function
function baseline = calculateBaselineno_2(app, current, params, fs)
        % unified baseline calculation function
        
        switch lower(params.process_mode)
            case app.EventMODE_LINEAR
                baseline = baselineLinearFitno_2(app, current);
                
            case app.EventMODE_GAUSSIAN
                window_size = round(params.dynamic_window_sec * fs);
                baseline = baselineGaussSmoothno_2(app, current, window_size);
                
            case app.EventMODE_WINDOW
                window_size = round(params.dynamic_window_sec * fs);
                baseline = baselineDynamicMedianno_2(app, current, window_size);
                
            case app.EventMODE_MANUAL
                if params.use_linear_baseline
                    baseline = baselineLinearFitno_2(app, current);
                else
                    window_size = round(params.dynamic_window_sec * fs);
                    baseline = baselineGaussSmoothno_2(app, current, window_size);
                end
                
            otherwise
                window_size = round(params.dynamic_window_sec * fs);
                baseline = baselineGaussSmoothno_2(app, current, window_size);
        end
    end

%linear baseline fitting
 function bl = baselineLinearFitno_2(app, I)
        % linear baseline fitting
        x = (1:numel(I))';
        p = polyfit(x, I, 1);
        bl = polyval(p, x);
    end

%Gaussian-smoothed baseline
function bl = baselineGaussSmoothno_2(app, I, win)
    % block-wise Gaussian-smoothed baseline (fully aligned with MethodE)
    N = numel(I);
    bl = zeros(N, 1);
    win = max(round(win), 3);
    
    for s0 = 1:win:N
        s1 = min(s0 + win - 1, N);
        idx = s0:s1;
        % local smoothing window: use a fraction of the data segment length of10%, at least3
        smooth_win = max(round(0.10 * numel(I(idx))), 3);
        bl(idx) = smoothdata(I(idx), 'gaussian', smooth_win);
    end
end

%dynamic median baseline
function bl = baselineDynamicMedianno_2(app, I, win)
        % dynamic median baseline
        bl = movmedian(I, win);
    end

%% IV, Main Event Detection Function

%perform event detection according to the mode
function events = performEventDetectionno_2(app, current_filt, baseline, time, fs, params, mode)
        % perform event detection according to the mode
        
        switch lower(mode)
            case app.EventMODE_MANUAL
                events = manualDetectionno_2(app, current_filt, baseline, time, params);
            case app.EventMODE_LINEAR
                events = linearDetectionno_2(app, current_filt, baseline, time, fs, params);
            case app.EventMODE_GAUSSIAN
                events = gaussianDetectionno_2(app, current_filt, baseline, time, fs, params);
            case app.EventMODE_WINDOW
                events = windowDetectionno_2(app, current_filt, baseline, time, fs, params);
            otherwise
                events = manualDetectionno_2(app, current_filt, baseline, time, params);
        end
    end

%% V, manual mode detection

%manual mode detection
function events = manualDetectionno_2(app, current_filt, baseline, time, params)
        % manual mode detection - exactly following the original file logic
        fprintf('manual mode: use the preset baseline method\n');
        
        % use the preset baseline method
        if params.use_linear_baseline
            fprintf('manual mode: use a linearly fitted baseline\n');
            manual_baseline = baselineLinearFitno_2(app, current_filt);
        else
            fprintf('manual mode: use a Gaussian-smoothed baseline\n');
            fs = 1/mean(diff(time));
            window_size = round(params.dynamic_window_sec * fs);
            manual_baseline = baselineGaussSmoothno_2(app, current_filt, window_size);
        end
        
        % prepare current data for the interactive interface
        display_current = current_filt;
        display_baseline = manual_baseline;
        
        % according to the user's baseline-leveling selection, determine the data displayed in the interactive interface
        if params.do_baseline_flat
            display_current = current_filt - manual_baseline;
            display_baseline = zeros(size(manual_baseline));
            fprintf('manual mode: display the baseline-leveled current\n');
        else
            display_current = current_filt;
            display_baseline = manual_baseline;
            fprintf('manual mode: display the original filtered current and baseline\n');
        end
        
        % interactive region and threshold selection
        [regions, thresholds] = selectRegionsAndThresholdsno_2(app, display_current, display_baseline, time, params);
        
        if isempty(regions)
            events = initializeEmptyEventsno_2(app);
            return;
        end
        
        % event extraction
        events = extractEventsFromRegionsFixedno_2(app, display_current, time, display_baseline, regions, thresholds, params);
        
        % add information specific to manual mode
        events.detection_mode = 'manual';
        events.regions = regions;
        events.thresholds = thresholds;
    end

%interactively select regions and thresholds
function [regions, thresholds] = selectRegionsAndThresholdsno_2(app, current_filt, baseline, time, params)
    % interactively select regions and thresholds - implement exactly as in the original file
    
    regions = [];
    thresholds = [];
    
    % create the interactive interface - adjust the window position: move it down and to the right
    fig = figure('Name', 'Region Selection and Threshold Settings', ...
                'Position', [0, 50, app.EventMANUAL_FIG_WIDTH, app.EventMANUAL_FIG_HEIGHT + 150]); 
    app.EventManualFigure = fig;
    
    % main plotting area - move to the upper area, leave space below
    ax_main = axes('Units', 'normalized', 'Position', [0.05, 0.25, 0.9, 0.7]);
    app.EventManualAxes = ax_main;
    
    plot(ax_main, time, current_filt, 'b', 'LineWidth', 1.2); 
    hold(ax_main, 'on');
    plot(ax_main, time, baseline, 'k--', 'LineWidth', 1.5);
    grid(ax_main, 'on');
    xlabel(ax_main, 'Time (s)'); 
    ylabel(ax_main, 'Current (nA)');
    
    % show different titles depending on whether leveling is enabled
    if all(baseline == 0)
        title(ax_main, 'blue: baseline-leveled current    black dashed line: zero baseline (left-click: select region boundaries | right-click: delete the last boundary | double-click: delete the specified boundary)');
    else
        title(ax_main, 'blue: filtered current    black dashed line: baseline (left-click: select region boundaries | right-click: delete the last boundary | double-click: delete the specified boundary)');
    end
    
    % Control Panel - move to the bottom
    control_panel = uipanel('Parent', fig, 'Title', 'Control Panel', ...
        'Units', 'normalized', 'Position', [0.05, 0.02, 0.9, 0.2]);
    app.EventManualControlPanel = control_panel;
    
    % instruction text - position on the left side of the lower panel
    instruction_text = uicontrol('Parent', control_panel, 'Style', 'text', ...
        'String', {'Instructions: ', '• left-click: add a region boundary', '• right-click: delete the last boundary', '• double-click: delete the specified boundary', '• Shift+left-click: delete the last boundary(alternative)', '', 'Tip: double-click near the boundary line', 'Note: region boundaries must be specified in pairs'}, ...
        'Units', 'normalized', 'Position', [0.02, 0.1, 0.3, 0.8], ...
        'FontSize', 8, 'HorizontalAlignment', 'left');
    app.EventManualInstructionText = instruction_text;
    
    % initialize interaction variables
    app.EventRegionBounds = [];
    app.EventRegionLines = [];
    app.EventIsLocked = false;
    app.EventDraggingThreshold = false;
    app.EventDragRegionIdx = 0;
    
    % store the current data
    app.EventManualCurrentData = current_filt;
    app.EventManualBaselineData = baseline;
    app.EventManualTimeData = time;
    
    % Button - arrange horizontally in the center of the lower panel
    btn_clear = uicontrol('Parent', control_panel, 'Style', 'pushbutton', ...
        'String', 'Clear All Boundaries', 'Units', 'normalized', 'Position', [0.35, 0.6, 0.12, 0.3], ...
        'Callback', @(~,~) clearAllBoundsno_2(app));
    
    btn_lock = uicontrol('Parent', control_panel, 'Style', 'pushbutton', ...
        'String', 'Lock Regions', 'Units', 'normalized', 'Position', [0.5, 0.6, 0.12, 0.3], ...
        'Callback', @(~,~) lockRegionsno_2(app, params));
    
    btn_confirm = uicontrol('Parent', control_panel, 'Style', 'pushbutton', ...
        'String', 'Confirm and Continue', 'Units', 'normalized', 'Position', [0.65, 0.6, 0.12, 0.3], ...
        'Callback', @(~,~) uiresume(fig), 'Enable', 'off');
    
    % status display area - on the right side of the lower panel
    status_panel = uipanel('Parent', control_panel, 'Title', 'Status Information', ...
        'Units', 'normalized', 'Position', [0.8, 0.1, 0.18, 0.8]);
    
    % store button handles
    app.EventInteractionData.btn_lock = btn_lock;
    app.EventInteractionData.btn_confirm = btn_confirm;
    
    % mouse callback
    set(fig, 'WindowButtonDownFcn', @(~,~) mouseClickno_2(app));
    
    % wait for user interaction
    uiwait(fig);
    
    % retrieve the results
    if ishandle(fig)
        regions = app.EventRegions;
        thresholds = app.EventThresholds;
        close(fig);
    end
    
    % cleanup
    app.EventManualFigure = [];
    app.EventManualAxes = [];
end

%% mouse click event handling
function mouseClickno_2(app)
        % mouse click event handling - exactly following the original file logic
        
        if app.EventIsLocked
            return;
        end
        
        pt = get(app.EventManualAxes, 'CurrentPoint');
        x_click = pt(1, 1);
        selection_type = get(app.EventManualFigure, 'SelectionType');
        
        if strcmp(selection_type, 'normal')  % left-click: add a boundary
            % add a region boundary
            app.EventRegionBounds(end+1) = x_click;
            line_h = line([x_click, x_click], ylim(app.EventManualAxes), ...
                'Color', app.EventCOLOR_REGION_BOUNDARY, 'LineWidth', app.EventREGION_LINE_WIDTH, ...
                'Parent', app.EventManualAxes);
            app.EventRegionLines(end+1) = line_h;
            
            % update status information
            updateStatusInfono_2(app);
            
            fprintf('added boundary line at x = %.3f\n', x_click);
            
        elseif strcmp(selection_type, 'alt')  % right-click: delete the last boundary
            % delete the last boundary
            if ~isempty(app.EventRegionBounds)
                deleted_x = app.EventRegionBounds(end);
                app.EventRegionBounds(end) = [];
                if ~isempty(app.EventRegionLines) && length(app.EventRegionLines) >= 1
                    if ishandle(app.EventRegionLines(end))
                        delete(app.EventRegionLines(end));
                    end
                    app.EventRegionLines(end) = [];
                end
                updateStatusInfono_2(app);
                fprintf('delete the last boundary line x = %.3f\n', deleted_x);
            else
                fprintf('there are no boundary lines to delete\n');
            end
            
        elseif strcmp(selection_type, 'open')  % double-click: delete the specified boundary
            % find and delete the nearest boundary line
            if ~isempty(app.EventRegionBounds)
                [min_dist, closest_idx] = min(abs(app.EventRegionBounds - x_click));
                
                % only delete when the click is sufficiently close to a boundary line
                x_range = range(xlim(app.EventManualAxes));
                tolerance = x_range * app.EventMOUSE_TOLERANCE;
                
                if min_dist <= tolerance
                    deleted_x = app.EventRegionBounds(closest_idx);
                    
                    % delete the specified boundary
                    app.EventRegionBounds(closest_idx) = [];
                    if closest_idx <= length(app.EventRegionLines) && ishandle(app.EventRegionLines(closest_idx))
                        delete(app.EventRegionLines(closest_idx));
                        app.EventRegionLines(closest_idx) = [];
                    end
                    updateStatusInfono_2(app);
                    fprintf('delete the boundary line x = %.3f (click position: %.3f)\n', deleted_x, x_click);
                else
                    fprintf('click position is too far from the nearest boundary line (distance: %.3f, tolerance: %.3f)\n', min_dist, tolerance);
                end
            else
                fprintf('there are no boundary lines to delete\n');
            end
            
        elseif strcmp(selection_type, 'extend')  % Shift+left-click: can also delete the last boundary
            % delete the last boundary(alternative method)
            if ~isempty(app.EventRegionBounds)
                deleted_x = app.EventRegionBounds(end);
                app.EventRegionBounds(end) = [];
                if ~isempty(app.EventRegionLines) && length(app.EventRegionLines) >= 1
                    if ishandle(app.EventRegionLines(end))
                        delete(app.EventRegionLines(end));
                    end
                    app.EventRegionLines(end) = [];
                end
                updateStatusInfono_2(app);
                fprintf('delete the last boundary line x = %.3f (Shift+left-click)\n', deleted_x);
            else
                fprintf('there are no boundary lines to delete\n');
            end
        end
    end

%update status information
function updateStatusInfono_2(app)
        % update status information
        n_bounds = length(app.EventRegionBounds);
        n_regions = floor(n_bounds / 2);
        
        if n_bounds == 0
            status_str = 'Status: no boundaries selected';
        elseif mod(n_bounds, 2) == 0
            status_str = sprintf('Status: %dboundaries, %dcomplete regions', n_bounds, n_regions);
        else
            status_str = sprintf('Status: %dboundaries, %dcomplete regions, 1unpaired boundary', n_bounds, n_regions);
        end
        
        % create or update the status label dynamically
        status_label = findobj(app.EventManualControlPanel, 'Tag', 'status_label');
        if isempty(status_label)
            status_label = uicontrol('Parent', app.EventManualControlPanel, 'Style', 'text', ...
                'String', status_str, 'Units', 'normalized', 'Position', [0.05, 0.55, 0.9, 0.08], ...
                'FontSize', 9, 'HorizontalAlignment', 'left', 'Tag', 'status_label');
            app.EventManualStatusLabel = status_label;
        else
            set(status_label, 'String', status_str);
        end
    end

%Clear All Boundaries
function clearAllBoundsno_2(app)
        % Clear All Boundaries
        app.EventRegionBounds = [];
        for i = 1:length(app.EventRegionLines)
            if ishandle(app.EventRegionLines(i))
                delete(app.EventRegionLines(i));
            end
        end
        app.EventRegionLines = [];
        updateStatusInfono_2(app);
        
        % if locked, unlock
        if app.EventIsLocked
            app.EventIsLocked = false;
            set(app.EventInteractionData.btn_lock, 'String', 'Lock Regions');
            set(app.EventInteractionData.btn_confirm, 'Enable', 'off');
            % clear threshold controls
            clearThresholdControlsno_2(app);
        end
    end

%lock regions and create threshold controls
function lockRegionsno_2(app, params)
    % lock regions and create threshold controls - adapt to the lower-panel layout
    if mod(length(app.EventRegionBounds), 2) ~= 0
        uialert(app.UIFigure, 'please ensure that region boundaries are specified in pairs! ', 'Warning');
        return;
    end
    
    if isempty(app.EventRegionBounds)
        uialert(app.UIFigure, 'please select region boundaries first! ', 'Warning');
        return;
    end
    
    app.EventIsLocked = true;
    region_count = length(app.EventRegionBounds) / 2;
    
    % organize regions
    app.EventRegions = reshape(sort(app.EventRegionBounds), 2, [])';
    app.EventThresholds = zeros(region_count, 1);
    
    % clear previous threshold controls
    clearThresholdControlsno_2(app);
    
    % create threshold controls for each region - arrange horizontally in the lower panel
    for i = 1:region_count
        region_mask = app.EventManualTimeData >= app.EventRegions(i, 1) & app.EventManualTimeData <= app.EventRegions(i, 2);
        
        % set the initial threshold based on polarity and the currently displayed data
        region_current = app.EventManualCurrentData(region_mask);
        region_baseline = app.EventManualBaselineData(region_mask);
        region_mean_baseline = mean(region_baseline);
        region_std = std(region_current);
        
        if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
            initial_threshold = region_mean_baseline - 2 * region_std;
        else  % upward event
            initial_threshold = region_mean_baseline + 2 * region_std;
        end
        
        app.EventThresholds(i) = initial_threshold;
        
        % create region labels and sliders in the lower panel - horizontal arrangement
        x_pos = 0.35 + (i-1) * 0.08;  % distribute horizontally
        
        % Region Label
        uicontrol('Parent', app.EventManualControlPanel, 'Style', 'text', ...
            'String', sprintf('Region%d', i), ...
            'Units', 'normalized', 'Position', [x_pos, 0.05, 0.06, 0.15], ...
            'FontSize', 8);
        
        % Threshold Slider(vertical direction)
        slider_h = uicontrol('Parent', app.EventManualControlPanel, 'Style', 'slider', ...
            'Min', min(app.EventManualCurrentData), 'Max', max(app.EventManualCurrentData), ...
            'Value', initial_threshold, ...
            'Units', 'normalized', 'Position', [x_pos, 0.25, 0.06, 0.3], ...
            'Callback', @(src, ~) updateSliderThresholdno_2(app, src, i));
        
        % create draggable threshold lines(show with a thicker line)
        threshold_line = line([app.EventRegions(i, 1), app.EventRegions(i, 2)], ...
            [initial_threshold, initial_threshold], ...
            'Color', app.EventCOLOR_THRESHOLD_DRAG, 'LineWidth', app.EventTHRESHOLD_LINE_WIDTH, ...
            'Parent', app.EventManualAxes, 'Tag', 'threshold_line', 'UserData', i);
        
        app.EventThresholdLines(end+1) = threshold_line;
        
        % add a threshold label in the middle of each region
        region_center = (app.EventRegions(i, 1) + app.EventRegions(i, 2)) / 2;
        text_h = text(region_center, initial_threshold + 0.1 * range(get(app.EventManualAxes, 'YLim')), ...
            sprintf('Region%d: %.3f', i, initial_threshold), ...
            'Parent', app.EventManualAxes, 'HorizontalAlignment', 'center', ...
            'FontSize', 10, 'FontWeight', 'bold', 'Color', app.EventCOLOR_THRESHOLD_DRAG, ...
            'Tag', 'threshold_label', 'UserData', i);
        
        app.EventThresholdLabels(end+1) = text_h;
    end
        
        % set up mouse events for dragging
        set(app.EventManualFigure, 'WindowButtonMotionFcn', @(~,~) dragThresholdMotionno_2(app));
        set(app.EventManualFigure, 'WindowButtonUpFcn', @(~,~) stopDragThresholdno_2(app));
        
        % update the instruction text
        set(app.EventManualInstructionText, 'String', {'Instructions: ', '• left-click: add a region boundary', '• right-click: delete the last boundary', '• double-click: delete the specified boundary', '• drag the thick red line: adjust the threshold', '', 'Note: region boundaries must be specified in pairs'});
        
        % update button states
        set(app.EventInteractionData.btn_lock, 'String', 'Locked');
        set(app.EventInteractionData.btn_confirm, 'Enable', 'on');
        
        % update the legend
        if all(app.EventManualBaselineData == 0)
            legend(app.EventManualAxes, {'baseline-leveled current', 'zero baseline', 'region boundary', 'draggable threshold line'}, 'Location', 'northeastoutside');
        else
            legend(app.EventManualAxes, {'filtered current', 'baseline', 'region boundary', 'draggable threshold line'}, 'Location', 'northeastoutside');
        end
    end


%slider threshold adjustment callback
function updateSliderThresholdno_2(app, slider_src, region_idx)
    % slider threshold adjustment callback
    new_threshold = get(slider_src, 'Value');
    app.EventThresholds(region_idx) = new_threshold;
    
    % update the threshold line position
    if region_idx <= length(app.EventThresholdLines) && ishandle(app.EventThresholdLines(region_idx))
        set(app.EventThresholdLines(region_idx), 'YData', [new_threshold, new_threshold]);
    end
    
    % update the threshold label
    if region_idx <= length(app.EventThresholdLabels) && ishandle(app.EventThresholdLabels(region_idx))
        current_pos = get(app.EventThresholdLabels(region_idx), 'Position');
        if length(current_pos) >= 2
            new_pos = [current_pos(1), new_threshold + 0.1 * range(get(app.EventManualAxes, 'YLim'))];
            if length(current_pos) >= 3
                new_pos(3) = current_pos(3);
            end
            set(app.EventThresholdLabels(region_idx), 'Position', new_pos);
            set(app.EventThresholdLabels(region_idx), 'String', ...
                sprintf('Region%d: %.3f', region_idx, new_threshold));
        end
    end
end

%clear threshold controls
function clearThresholdControlsno_2(app)
        % clear threshold controls
        
        % clear threshold lines
        for i = 1:length(app.EventThresholdLines)
            if ishandle(app.EventThresholdLines(i))
                delete(app.EventThresholdLines(i));
            end
        end
        app.EventThresholdLines = [];
        
        % clear threshold labels
        for i = 1:length(app.EventThresholdLabels)
            if ishandle(app.EventThresholdLabels(i))
                delete(app.EventThresholdLabels(i));
            end
        end
        app.EventThresholdLabels = [];
        
        % reset drag state
        app.EventDraggingThreshold = false;
        app.EventDragRegionIdx = 0;
        
        % restore the mouse pointer
        if ishandle(app.EventManualFigure)
            set(app.EventManualFigure, 'Pointer', 'arrow');
        end
    end

%start dragging the threshold line
function startDragThresholdno_2(app, src, evt, region_idx)
        % start dragging the threshold line
        if ~app.EventIsLocked
            return;
        end
        
        app.EventDraggingThreshold = true;
        app.EventDragRegionIdx = region_idx;
        
        % change the mouse pointer
        set(app.EventManualFigure, 'Pointer', 'hand');
        
        % highlight the threshold line currently being dragged
        set(src, 'LineWidth', app.EventTHRESHOLD_LINE_WIDTH + 2);
    end

%mouse-movement callback while dragging a threshold line
function dragThresholdMotionno_2(app)
        % mouse-movement callback while dragging a threshold line
        if ~app.EventDraggingThreshold || app.EventDragRegionIdx == 0
            return;
        end
        
        % get the current mouse position
        current_point = get(app.EventManualAxes, 'CurrentPoint');
        new_y = current_point(1, 2);
        
        % constrain the threshold to a reasonable range
        y_limits = get(app.EventManualAxes, 'YLim');
        new_y = max(y_limits(1), min(y_limits(2), new_y));
        
        % update the threshold value
        app.EventThresholds(app.EventDragRegionIdx) = new_y;
        
        % update the threshold line position
        if app.EventDragRegionIdx <= length(app.EventThresholdLines) && ishandle(app.EventThresholdLines(app.EventDragRegionIdx))
            set(app.EventThresholdLines(app.EventDragRegionIdx), 'YData', [new_y, new_y]);
        end
        
        % update the threshold label
        if app.EventDragRegionIdx <= length(app.EventThresholdLabels) && ishandle(app.EventThresholdLabels(app.EventDragRegionIdx))
            current_pos = get(app.EventThresholdLabels(app.EventDragRegionIdx), 'Position');
            if length(current_pos) >= 2
                % safely update the position
                new_pos = [current_pos(1), new_y + 0.1 * range(get(app.EventManualAxes, 'YLim'))];
                if length(current_pos) >= 3
                    new_pos(3) = current_pos(3); % preserveZcoordinate
                end
                set(app.EventThresholdLabels(app.EventDragRegionIdx), 'Position', new_pos);
                set(app.EventThresholdLabels(app.EventDragRegionIdx), 'String', ...
                    sprintf('Region%d: %.3f', app.EventDragRegionIdx, new_y));
            end
        end
    end

%stop dragging the threshold line
function stopDragThresholdno_2(app)
        % stop dragging the threshold line
        if app.EventDraggingThreshold && app.EventDragRegionIdx > 0
            % restore the mouse pointer
            set(app.EventManualFigure, 'Pointer', 'arrow');
            
            % restore the threshold line width
            if app.EventDragRegionIdx <= length(app.EventThresholdLines) && ishandle(app.EventThresholdLines(app.EventDragRegionIdx))
                set(app.EventThresholdLines(app.EventDragRegionIdx), 'LineWidth', app.EventTHRESHOLD_LINE_WIDTH);
            end
            
            fprintf('Region %d threshold adjusted to: %.3f\n', app.EventDragRegionIdx, app.EventThresholds(app.EventDragRegionIdx));
        end
        
        app.EventDraggingThreshold = false;
        app.EventDragRegionIdx = 0;
    end

%extract events from the selected regions(baseline-backtracked boundaries)
 function events = extractEventsFromRegionsFixedno_2(app, current_filt, time, baseline, regions, thresholds, params)
    % extract events from the selected regions - revised standard pipeline
    
    fprintf('manual mode: execute the standard pipeline (coarse extraction -> physical merging -> fine identification)\n');
    
    events = initializeEmptyEventsno_2(app);
    dt = mean(diff(time));
    fs = 1/dt;
    
    % === Stage 1: iterate through the regions, collect all“coarse threshold-crossing points” ===
    all_coarse_start = [];
    all_coarse_end = [];
    
    for r = 1:size(regions, 1)
        region_mask = time >= regions(r, 1) & time <= regions(r, 2);
        region_indices = find(region_mask);
        
        if length(region_indices) < 10, continue; end
        
        seg = current_filt(region_mask);
        threshold = thresholds(r);
        
        % find threshold crossing points
        if params.event_polarity == app.EventEVENT_POLARITY_DOWN
            startMask = [false; diff(seg < threshold) == 1];
            endMask = [diff(seg < threshold) == -1; false];
        else
            startMask = [false; diff(seg > threshold) == 1];
            endMask = [diff(seg > threshold) == -1; false];
        end
        
        startIdx = find(startMask);
        endIdx = find(endMask);
        
        % ensure pairs and validate their validity (start point < end point)
        num = min(length(startIdx), length(endIdx));
        if num == 0, continue; end
        
        startIdx = startIdx(1:num);
        endIdx = endIdx(1:num);
        valid = startIdx < endIdx;
        
        % convert to global indices and collect
        all_coarse_start = [all_coarse_start; region_indices(startIdx(valid))];
        all_coarse_end = [all_coarse_end; region_indices(endIdx(valid))];
    end
    
    if isempty(all_coarse_start)
        fprintf('manual mode: no coarse events detected\n');
        return;
    end
    
    % === Stage 2: physical merging (call the updated pore-type-aware merging function) ===
    temp_coarse.start_indices = all_coarse_start;
    temp_coarse.end_indices = all_coarse_end;
    merged_coarse = mergeOverlappingEventsno_2(app, current_filt, baseline, temp_coarse, params, fs);
    
    % === Stage 3: fine identification (geometric intercept) and parameter extraction ===
    amplitude = [];
    dwell_time = [];
    final_start = [];
    final_mark = [];
    final_extremum = [];
    final_end = [];
    
    for i = 1:length(merged_coarse.start_indices)
        mark_start = merged_coarse.start_indices(i);
        mark_end = merged_coarse.end_indices(i);
        
        % call fine geometric-intercept identification to determine the true boundaries
        [real_start, real_end] = findEventBoundariesno_2(app, current_filt, baseline, mark_start, mark_end, params);
        
        event_duration_ms = (real_end - real_start) / fs * 1e3;
        if event_duration_ms <= 0 || event_duration_ms > params.max_time
            continue;  
        end
        
        % extract extrema and amplitudes
        [peakIdx, event_amp] = calculatePeakAndAmplitudeno_2(current_filt, baseline, real_start, real_end, params, app);
        
        amplitude(end+1) = event_amp;
        dwell_time(end+1) = event_duration_ms;
        final_start(end+1) = real_start;
        final_mark(end+1) = mark_start;
        final_extremum(end+1) = peakIdx;
        final_end(end+1) = real_end;
    end
    
    % === Stage 4: assemble the final results ===
    if ~isempty(amplitude)
        events.amplitude = amplitude(:);
        events.dwell_time = dwell_time(:);
        events.start_indices = final_start(:);
        events.mark_indices = final_mark(:);
        events.extremum_indices = final_extremum(:);
        events.end_indices = final_end(:);
        
        if length(final_start) > 1
            events.interarrival_time = diff(time(final_start));
        end
        events.baseline_mu = mean(baseline(final_extremum));
    end
    
    events.detection_mode = 'manual';
    events.regions = regions;
    events.thresholds = thresholds;
    events.baseline_regression_enabled = true;
end

%% VI, Linear Mode Detection

function events = linearDetectionno_2(app, current_filt, baseline, time, fs, params)
        % Linear Mode Detection - use a linear baseline and an adaptive threshold sequence
        
        fprintf('linear mode: detect using a linear baseline and adaptive thresholds\n');
        
        % ensure that a linear baseline is used
        linear_baseline = baselineLinearFitno_2(app, current_filt);
        
        % calculate residuals and the adaptive threshold sequence
        residual = current_filt - linear_baseline;
        win_sec = app.EventADAPTIVE_WINDOW_SEC;  % 500mswindow
        win_pts = round(win_sec * fs);
        sigma_seq = movstd(residual, win_pts, 'omitnan');
        mu_seq = movmean(linear_baseline, win_pts, 'omitnan');
        
        % calculate the threshold sequence
        if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
            thr_seq = mu_seq - params.sigma * sigma_seq;
        else  % upward event
            thr_seq = mu_seq + params.sigma * sigma_seq;
        end
        
        % call the unified adaptive-threshold detection function
        events = detectEventsWithAdaptiveThresholdSequenceno_2(app, current_filt, linear_baseline, time, fs, thr_seq, params);
        events.detection_mode = 'linear';
        events.threshold_sequence = thr_seq;
        events.baseline_method = 'linear_fit';
        
        % store the threshold sequence for display
        app.EventThresholdSequence = thr_seq;
        
        fprintf('linear mode completed: detected %d events\n', length(events.amplitude));
    end


%% VII, Gaussian Mode Detection

function events = gaussianDetectionno_2(app, current_filt, baseline, time, fs, params)
    % Gaussian Mode Detection - use a Gaussian-smoothed baseline and adaptive thresholds
    
    fprintf('Gaussian mode: detect using a Gaussian-smoothed baseline and adaptive thresholds\n');
    
    % ensure that a Gaussian-smoothed baseline is used
     win_sec = app.EventADAPTIVE_WINDOW_SEC;  % use uniformly0.5-second window
     window_size = round(win_sec * fs);
     gaussian_baseline = baselineGaussSmoothno_2(app, current_filt, window_size);
    
    % calculate residuals and the adaptive threshold sequence
    residual = current_filt - gaussian_baseline;
    win_sec = app.EventADAPTIVE_WINDOW_SEC;  % 500mswindow
    win_pts = round(win_sec * fs);  % use the same window
    sigma_seq = movstd(residual, win_pts, 'omitnan');
    
    % === key addition: add a constraint based on MAD noise-floor lower bound ===
    sigma_floor = 1.4826 * median(abs(residual - median(residual, 'omitnan')), 'omitnan');
    sigma_seq = max(sigma_seq, sigma_floor);
    % ==============================================
    
    mu_seq = movmean(gaussian_baseline, win_pts, 'omitnan');
    
    % calculate the threshold sequence
    if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
        thr_seq = mu_seq - params.sigma * sigma_seq;
    else  % upward event
        thr_seq = mu_seq + params.sigma * sigma_seq;
    end
    
    % call the unified adaptive-threshold detection function
    events = detectEventsWithAdaptiveThresholdSequenceno_2(app, current_filt, gaussian_baseline, time, fs, thr_seq, params);
    events.detection_mode = 'gaussian';
    events.threshold_sequence = thr_seq;
    events.baseline_method = 'gaussian_smooth';
    
    % store the threshold sequence for display
    app.EventThresholdSequence = thr_seq;
    
    fprintf('Gaussian mode completed: detected %d events\n', length(events.amplitude));
end

%% VIII, Window Mode Detection(fixed-threshold version)

function events = windowDetectionno_2(app, current_filt, baseline, time, fs, params)
    % Window Mode Detection - fixed-threshold version, baseline regression start/end point
    
    fprintf('window mode: fixed-threshold detection, baseline-regression boundary localization\n');
    
    % initialize
    events = initializeEmptyEventsno_2(app);
    
    % calculate global statistics and the fixed threshold
    try
        pd = fitdist(current_filt, 'Normal');
        app.EventFixedBaselineMu = pd.mu;
        app.EventFixedBaselineSigma = pd.sigma;
        
        % set the fixed threshold according to polarity
        if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
            fixed_threshold = pd.mu - params.sigma * pd.sigma;
        else  % upward event
            fixed_threshold = pd.mu + params.sigma * pd.sigma;
        end
        
        app.EventFixedThreshold = fixed_threshold;
        
        fprintf('    fixed threshold: μ=%.3f, σ=%.3f, threshold=%.3f\n', ...
                pd.mu, pd.sigma, fixed_threshold);
                
    catch ME
        fprintf('failed to calculate the fixed threshold: %s\n', ME.message);
        return;
    end
    
    % Step 1: detect threshold crossings(mark points)
    n = length(current_filt);
    mark_points = [];
    
    if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
        for i = 2:n
            % cross the threshold from above to below
            if current_filt(i-1) >= fixed_threshold && current_filt(i) < fixed_threshold
                mark_points(end+1) = i;
            end
        end
    else  % upward event
        for i = 2:n
            % cross the threshold from below to above
            if current_filt(i-1) <= fixed_threshold && current_filt(i) > fixed_threshold
                mark_points(end+1) = i;
            end
        end
    end
    
    if isempty(mark_points)
        fprintf('    no threshold-crossing events detected\n');
        return;
    end
    
    fprintf('    detected %d threshold crossing points\n', length(mark_points));
    
    % Step 2: determine the true start and end points using baseline regression
    % use the global standard deviation for baseline regression
    residual = current_filt - baseline;
    global_std = std(residual, 'omitnan');
    baseline_tolerance = app.EventBASELINE_REGRESSION_TOL * global_std;  % baseline tolerance
    
    fprintf('    baseline tolerance: %.4f nA (std: %.4f nA)\n', baseline_tolerance, global_std);
    
    amplitude = [];
    dwell_time = [];
    start_indices = [];
    mark_indices = [];
    extremum_indices = [];
    end_indices = [];
    
    for i = 1:length(mark_points)
        mark_point = mark_points(i);
        
        % === baseline regression logic(keep consistent with the other modes)===
        % new code(replace with): 
        [start_point, end_point] = findEventBoundariesno_2(app, current_filt, baseline, mark_point, mark_point, params);
        
        % check whether the event length is reasonable
        event_duration_ms = (end_point - start_point) / fs * 1e3;
        if event_duration_ms <= 0 || event_duration_ms > params.max_time
            fprintf('        event %d: unreasonable duration (%.1f ms), skip\n', i, event_duration_ms);
            continue;  % skip unreasonable events
        end
        % === end of baseline regression logic ===
        
        % === call the unified extrema and amplitude extraction function ===
        [peak_index, event_amplitude] = calculatePeakAndAmplitudeno_2(current_filt, baseline, start_point, end_point, params, app);
        
        % store event parameters
        amplitude(end+1) = event_amplitude;
        dwell_time(end+1) = event_duration_ms;
        start_indices(end+1) = start_point;      % baseline-backtracked start point
        mark_indices(end+1) = mark_point;        % threshold crossing point
        extremum_indices(end+1) = peak_index;
        end_indices(end+1) = end_point;          % baseline-backtracked end point
        
        fprintf('        event %d: threshold point[%d] -> baseline point[%d,%d], amplitude=%.3f nA, duration=%.1f ms\n', ...
                length(amplitude), mark_point, start_point, end_point, event_amplitude, event_duration_ms);
    end
    
    % calculate the inter-event interval
    if length(start_indices) > 1
        interarrival_time = diff(time(start_indices));
    else
        interarrival_time = [];
    end
    
    % assemble the final results
    if ~isempty(amplitude)
        events.amplitude = amplitude(:);
        events.dwell_time = dwell_time(:);
        events.interarrival_time = interarrival_time(:);
        events.start_indices = start_indices(:);
        events.mark_indices = mark_indices(:);
        events.extremum_indices = extremum_indices(:);
        events.end_indices = end_indices(:);
        events.baseline_mu = pd.mu;
        events.final_threshold = fixed_threshold;
        
        fprintf('window fixed-threshold mode completed: detected a total of %d valid events(use baseline-backtracked boundaries)\n', length(amplitude));
    else
        fprintf('window fixed-threshold mode: no valid events detected\n');
    end
    
    events.detection_mode = 'window_fixed';
    events.iterations = 0;  % mark as non-iterative
    events.baseline_regression_enabled = true;  % mark that baseline backtracking is enabled
    % merge overlapping events(process multi-level events)
    events = mergeOverlappingEventsno_2(app, events);
    
    % recalculate the inter-event interval
    if ~isempty(events.start_indices) && length(events.start_indices) > 1
        events.interarrival_time = diff(time(events.start_indices));
    end
end

%% IX, Unified Adaptive-Threshold Detection Function

function events = detectEventsWithAdaptiveThresholdSequenceno_2(app, current_filt, baseline, time, fs, thr_seq, params)
    % event detection based on an adaptive threshold sequence(used for linear and Gaussian modes)
    
    events = initializeEmptyEventsno_2(app);
    
    if length(thr_seq) ~= length(current_filt)
        return;
    end
    
    % 1. uniformly define the inside and outside of the threshold
    if params.event_polarity == app.EventEVENT_POLARITY_DOWN  
        inside_threshold = current_filt < thr_seq;  
    else  
        inside_threshold = current_filt > thr_seq;  
    end
    
    % 2. get coarse entry/exit points
    threshold_diff = diff([false; inside_threshold; false]);
    entry_points = find(threshold_diff == 1);   % enter the threshold region (mark_start)
    exit_points = find(threshold_diff == -1);   % exit the threshold region (mark_end)
    
    num_events = min(length(entry_points), length(exit_points));
    if num_events == 0, return; end
    
    entry_points = entry_points(1:num_events);
    exit_points = exit_points(1:num_events);
    
    valid_events = entry_points < exit_points;
    entry_points = entry_points(valid_events);
    exit_points = exit_points(valid_events);
    
    if isempty(entry_points), return; end
    
    % 3. construct a temporary structure, call physical merging (pore-type identification)
    temp_coarse.start_indices = entry_points;
    temp_coarse.end_indices = exit_points;
    merged_coarse = mergeOverlappingEventsno_2(app, current_filt, baseline, temp_coarse, params, fs);
    
    % 4. call fine geometric-intercept identification uniformly for the merged independent events
    amplitude = [];
    dwell_time = [];
    start_indices = [];
    mark_indices = [];
    extremum_indices = [];
    end_indices = [];
    
    for i = 1:length(merged_coarse.start_indices)
        mark_point = merged_coarse.start_indices(i);  
        exit_point = merged_coarse.end_indices(i);   
        
        % call fine geometric-intercept identification to determine the true boundaries
        [start_point, end_point] = findEventBoundariesno_2(app, current_filt, baseline, mark_point, exit_point, params);
        
        event_duration_ms = (end_point - start_point) / fs * 1e3;
        if event_duration_ms <= 0 || event_duration_ms > params.max_time
            continue;  
        end
        
        % extract extrema and amplitudes
        [peak_index, event_amplitude] = calculatePeakAndAmplitudeno_2(current_filt, baseline, start_point, end_point, params, app);
        
        amplitude(end+1) = event_amplitude;
        dwell_time(end+1) = event_duration_ms;
        start_indices(end+1) = start_point;
        mark_indices(end+1) = mark_point; % record coarse entry points
        extremum_indices(end+1) = peak_index;
        end_indices(end+1) = end_point;
    end
    
    % 5. assemble the final results
    if ~isempty(amplitude)
        events.amplitude = amplitude(:);
        events.dwell_time = dwell_time(:);
        events.start_indices = start_indices(:);
        events.mark_indices = mark_indices(:);
        events.extremum_indices = extremum_indices(:);
        events.end_indices = end_indices(:);
        
        if length(start_indices) > 1
            events.interarrival_time = diff(time(start_indices));
        end
        events.baseline_mu = mean(baseline);
    end
end

function [peak_index, event_amplitude] = calculatePeakAndAmplitudeno_2(signal_data, baseline_data, start_idx, end_idx, params, app)
    % calculatePeakAndAmplitude: Unified Event Extremum and Amplitude Calculation Function
    %
    % Input:
    %   signal_data   - signal data (can be the complete data current_filt, or a data segment seg)
    %   baseline_data - baseline data (can be a scalar mu, or can be an array signal_data of the same length as baseline)
    %   start_idx     - event start index
    %   end_idx       - event end index
    %   params, app   - structure containing polarity settings and constants/object
    % Output:
    %   peak_index      - extremum point within the passed-in signal_data relative index in/absolute index
    %   event_amplitude - calculated absolute amplitude

    % 1. extract the event segment
    event_segment = signal_data(start_idx:end_idx);
    
    % 2. find the extremum point according to polarity(peak)position
    if params.event_polarity == app.EventEVENT_POLARITY_DOWN  % downward event
        [~, peak_pos] = min(event_segment);
    else  % upward event
        [~, peak_pos] = max(event_segment);
    end
    
    % 3. calculate the actual index of the extremum point in the input data
    peak_index = start_idx + peak_pos - 1;
    
    % 4. calculate the amplitude(absolute difference between the signal at the extremum point and the corresponding baseline)
    % compatibility handling: if a fixed mean is passed in mu(scalar), use it directly; if a baseline array is passed in, use the value at the corresponding index
    if isscalar(baseline_data)
        local_baseline = baseline_data;
    else
        local_baseline = baseline_data(peak_index);
    end
    
    event_amplitude = abs(signal_data(peak_index) - local_baseline);
end

%% X, Helper Functions

%initialize an empty event structure
function events = initializeEmptyEventsno_2(app)
        % initialize an empty event structure - revised version
    events = struct();
    events.amplitude = [];
    events.dwell_time = [];
    events.interarrival_time = [];
    events.start_indices = [];
    events.mark_indices = [];
    events.extremum_indices = [];  % ensure this field exists
    events.end_indices = [];
    events.baseline_mu = NaN;
    events.detection_mode = '';
    events.iterations = 0;
    events.final_threshold = NaN;
    events.threshold_sequence = [];
    events.baseline_method = '';
    events.regions = [];
    events.thresholds = [];
    end

    function merged_events = mergeOverlappingEventsno_2(app, signal, baseline, temp_events, params, fs)
    % physically merge events based on coarse identification points (distinguish between solid-state pores and biological pores)
    
    merged_events = struct('start_indices', [], 'end_indices', []);
    
    if isempty(temp_events.start_indices)
        return;
    end
    
    n_events = length(temp_events.start_indices);
    
    % calculate the number of gap points
    gap_ms = 0.1;
    if isfield(params, 'merge_gap_ms')
        gap_ms = params.merge_gap_ms;
    end
    minDist = round(gap_ms * 1e-3 * fs);
    
    final_gs = [];
    final_ge = [];
    current_gs = temp_events.start_indices(1);
    current_ge = temp_events.end_indices(1);
    
    if strcmpi(params.pore_type, 'solid')
        % --- [solid-state nanopore mode] ---
        for k = 1 : n_events - 1
            start_idx_next = temp_events.start_indices(k+1);
            
            % if the next start point is too close to the current end point, then merge
            if (start_idx_next - current_ge) <= minDist
                current_ge = max(current_ge, temp_events.end_indices(k+1));
            else
                final_gs(end+1) = current_gs;
                final_ge(end+1) = current_ge;
                current_gs = temp_events.start_indices(k+1);
                current_ge = temp_events.end_indices(k+1);
            end
        end
    else
        % --- [biological nanopore mode] ---
        % calculate the global safe baseline
        global_base = median(signal, 'omitnan');
        global_std = 1.4826 * median(abs(signal - global_base), 'omitnan'); 
        recovery_multiplier = 1.5; 
        
        if params.event_polarity == app.EventEVENT_POLARITY_DOWN
            safe_threshold = global_base - recovery_multiplier * global_std;
        else
            safe_threshold = global_base + recovery_multiplier * global_std;
        end
        
        for k = 1 : n_events - 1
            start_idx_next = temp_events.start_indices(k+1);
            
            % extract the segment between two coarse events gap signal
            if start_idx_next > current_ge + 1
                gap_signal = signal(current_ge + 1 : start_idx_next - 1);
            else
                gap_signal = [];
            end
            
            is_real_gap = false;
            if ~isempty(gap_signal)
                if params.event_polarity == app.EventEVENT_POLARITY_DOWN
                    if max(gap_signal) >= safe_threshold, is_real_gap = true; end
                else
                    if min(gap_signal) <= safe_threshold, is_real_gap = true; end
                end
            end
            
            % regardless of the distance, as long as the signal has not returned to the safe baseline, force a merge
            if is_real_gap && (start_idx_next - current_ge > minDist)
                final_gs(end+1) = current_gs;
                final_ge(end+1) = current_ge;
                current_gs = temp_events.start_indices(k+1);
                current_ge = temp_events.end_indices(k+1);
            else
                % merge
                current_ge = max(current_ge, temp_events.end_indices(k+1));
            end
        end
    end
    
    % store the last event
    final_gs(end+1) = current_gs;
    final_ge(end+1) = current_ge;
    
    merged_events.start_indices = final_gs(:);
    merged_events.end_indices = final_ge(:);
end


%% XI, Parameter Management Functions

% initialize default parameters
function initializeDefaultParamsno_2(app)
        % initialize default parameters
        app.EventParams = struct();
        app.EventParams.cutoff_low = app.EventDEFAULT_CUTOFF;
        app.EventParams.sigma = app.EventDEFAULT_SIGMA;
        app.EventParams.dynamic_window_sec = app.EventDEFAULT_WINDOW;
        app.EventParams.max_time = app.EventDEFAULT_MAXTIME;
        app.EventParams.max_iterations = app.EventDEFAULT_MAXITER;
        app.EventParams.do_baseline_flat = true;
        app.EventParams.event_polarity = app.EventEVENT_POLARITY_DOWN; % 1for downward events, -1for upward events
        app.EventParams.process_mode = app.EventMODE_MANUAL;
        app.EventParams.use_linear_baseline = false;
        app.EventParams.baseline_tolerance = app.EventDEFAULT_BASELINE_TOL;
        app.EventParams.baseline_tolerance_window = app.EventDEFAULT_BASELINE_TOL_WINDOW;

        % added: boundary detection parameters
        app.EventParams.check_window = app.EventDEFAULT_CHECK_WINDOW;
        app.EventParams.boundary_tolerance = app.EventDEFAULT_BOUNDARY_TOLERANCE;
        app.EventParams.slope_threshold = app.EventDEFAULT_SLOPE_THRESHOLD;

        % added: physical event-merging stitch gap (default 0.1ms)
        app.EventParams.merge_gap_ms = 0.1;
        
        % update interface controls
        updateParameterControlsno_2(app);
end

function [start_idx, end_idx] = findEventBoundariesno_2(app, current_filt, baseline, mark_point, exit_point, params)
    
    n = length(current_filt);

    % ========================================================
    % === sampling rate retrieval ===
    % ========================================================
    if isfield(params, 'sample_rate')
        fs = params.sample_rate;
    else
        fs = 125000;
    end
    
    event_duration_ms = (exit_point - mark_point) / fs * 1000;
    event_samples     = exit_point - mark_point;   % total number of event samples
    
% ========================================================
    % === dynamic adaptive parameter allocation (continuous-function smoothing optimization version) ===
    % ========================================================
    % t for the duration of the current event(milliseconds)
    t = event_duration_ms;
    
    % 1. tolerance ratio (inverse-square-root decay, range 0.05 ~ 0.40)
    tol_ratio = 0.20 / sqrt(t);
    tol_ratio = max(0.05, min(0.40, tol_ratio));
    
    % 2. fitting window (logarithmic growth, range 6 ~ 20)
    % avoid t being too small, which would cause log10 it to become negative or infinite
    safe_t = max(0.1, t); 
    fit_window = round(12 * log10(safe_t) + 12);
    fit_window = max(6, min(20, fit_window));
    
    % 3. baseline reference window (linear growth, range 18 ~ 100)
    base_window = round(25 * t + 15);
    base_window = max(18, min(100, base_window));
    
    % 4. search expansion window (linear growth, range 8 ~ 30)
    search_ext = round(10 * t + 5);
    search_ext = max(8, min(30, search_ext));
    
    % safety fallback: prevent, in very short events, search_ext crossing the event midpoint, and finding the opposite-side slope
    event_samples = exit_point - mark_point;
    search_ext = min(search_ext, max(1, floor(event_samples / 3)));
    
    half_fit = floor(fit_window / 2);
    
    
    % determine event polarity
    is_downward = current_filt(mark_point) < baseline(mark_point);

    % ========================================================
    % 1. find the event start point (Start Point)
    % ========================================================
    start_idx = mark_point;
    
    % a. scan to the left, find the start point where the signal physically crosses the baseline
    true_base_cross_start = mark_point;
    while true_base_cross_start > 1
        if is_downward && current_filt(true_base_cross_start) >= baseline(true_base_cross_start)
            break;
        elseif ~is_downward && current_filt(true_base_cross_start) <= baseline(true_base_cross_start)
            break;
        end
        true_base_cross_start = true_base_cross_start - 1;
    end
    
    % b. calculate the baseline intercept at the start point mu_base
    base_start_idx = max(1, true_base_cross_start - base_window);
    mu_base = mean(baseline(base_start_idx:true_base_cross_start));

    % c. find the steepest"entry slope"(★ use dynamic search_ext replace hard-coded values 15)
    search_end   = min(n, mark_point + search_ext);
    local_signal = current_filt(true_base_cross_start:search_end);
    if length(local_signal) > 1
        local_diff = diff(local_signal);
        if is_downward
            [~, max_diff_idx_local] = min(local_diff);
        else
            [~, max_diff_idx_local] = max(local_diff);
        end
        steepest_point = true_base_cross_start + max_diff_idx_local - 1;

        % d. least-squares linear fit
        fit_start = max(1, steepest_point - half_fit);
        fit_end   = min(n, steepest_point + half_fit);
        x_fit = (fit_start:fit_end)';
        y_fit = current_filt(fit_start:fit_end);
        
        if length(x_fit) >= 3
            p_start = polyfit(x_fit, y_fit, 1);
            k_start = p_start(1);
            b_start = p_start(2);
            
            if abs(k_start) > 1e-12
                x_intersect = (mu_base - b_start) / k_start;
                temp_start  = round(x_intersect);
                
                % ★ also use for the valid range search_ext expand
                if temp_start >= 1 && temp_start <= mark_point + search_ext
                    y_actual_start = current_filt(temp_start);
                    event_depth    = abs(baseline(mark_point) - current_filt(mark_point));
                    
                    if abs(y_actual_start - mu_base) < tol_ratio * event_depth
                        start_idx = temp_start;
                    else
                        start_idx = true_base_cross_start;
                    end
                else
                    start_idx = true_base_cross_start;
                end
            else
                start_idx = true_base_cross_start;
            end
        else
            start_idx = true_base_cross_start;
        end
    else
        start_idx = true_base_cross_start;
    end

    % ========================================================
    % 2. find the event end point (End Point)
    % ========================================================
    end_idx = exit_point;
    
    % a. scan to the right, until the signal truly crosses the baseline
    true_base_cross_end = exit_point;
    while true_base_cross_end < n
        if is_downward && current_filt(true_base_cross_end) >= baseline(true_base_cross_end)
            break;
        elseif ~is_downward && current_filt(true_base_cross_end) <= baseline(true_base_cross_end)
            break;
        end
        true_base_cross_end = true_base_cross_end + 1;
    end
    
    % b. calculate the baseline intercept at the end point mu_base_end
    base_end_idx = min(n, true_base_cross_end + base_window);
    mu_base_end  = mean(baseline(true_base_cross_end:base_end_idx));

    % c. at [exit_point - search_ext, true_base_cross_end] find the steepest"recovery slope"
    % ★ use dynamic search_ext replace hard-coded values 15
    search_start_end = max(1, exit_point - search_ext);
    local_signal_end = current_filt(search_start_end:true_base_cross_end);
    local_diff_end   = diff(local_signal_end);
    
    if ~isempty(local_diff_end)
        if is_downward
            [~, max_diff_idx_local_end] = max(local_diff_end);
        else
            [~, max_diff_idx_local_end] = min(local_diff_end);
        end
        steepest_point_end = search_start_end + max_diff_idx_local_end - 1;

        % d. linear fit of the recovery slope
        fit_start_end = max(1, steepest_point_end - half_fit);
        fit_end_end   = min(n, steepest_point_end + half_fit);
        x_fit_end = (fit_start_end:fit_end_end)';
        y_fit_end = current_filt(fit_start_end:fit_end_end);
        
        if length(x_fit_end) >= 3
            p_end = polyfit(x_fit_end, y_fit_end, 1);
            k_end = p_end(1);
            b_end = p_end(2);
            
            if abs(k_end) > 1e-12
                x_intersect_end = (mu_base_end - b_end) / k_end;
                temp_end        = round(x_intersect_end);
                
                % ★ also use for the valid range search_ext expand
                if temp_end >= exit_point - search_ext && temp_end <= n
                    y_actual    = current_filt(temp_end);
                    event_depth = abs(baseline(mark_point) - current_filt(mark_point));
                    
                    if abs(y_actual - mu_base_end) < tol_ratio * event_depth
                        end_idx = temp_end;
                    else
                        end_idx = true_base_cross_end;
                    end
                end
            end
        end
    end
end


% update the parameter control display
 function updateParameterControlsno_2(app)
        % update the parameter control display
        app.Low_pass_filter_cut_off_frequency.Value = app.EventParams.cutoff_low;
        app.Threshold_multiplier.Value = app.EventParams.sigma;
        app.Dynamicwindow.Value = app.EventParams.dynamic_window_sec;
        app.MaxTime.Value = app.EventParams.max_time;
        app.Baselineleveling.Value = app.EventParams.do_baseline_flat;
        
        % set polarity
        if app.EventParams.event_polarity == app.EventEVENT_POLARITY_DOWN
            app.PolarityDropDown.Value = 'Positive current (downward)';
        else
            app.PolarityDropDown.Value = 'Negative current (upward)';
        end
    end

% update parameters from the controls
function updateParamsFromControlsno_2(app)
    % update parameters from the controls
    app.EventParams.cutoff_low = app.Low_pass_filter_cut_off_frequency.Value;
    app.EventParams.sigma = app.Threshold_multiplier.Value;
    app.EventParams.dynamic_window_sec = app.Dynamicwindow.Value;
    app.EventParams.max_time = app.MaxTime.Value;
    app.EventParams.do_baseline_flat = app.Baselineleveling.Value;
    
    % get polarity
    if strcmp(app.PolarityDropDown.Value, 'Positive current (downward)')
        app.EventParams.event_polarity = app.EventEVENT_POLARITY_DOWN;
    else
        app.EventParams.event_polarity = app.EventEVENT_POLARITY_UP;
    end

    % get pore type (solid-state pore/biological pore) 
    if app.check_all_3.Value == true
        app.EventParams.pore_type = 'solid';
    elseif app.check_all_4.Value == true
        app.EventParams.pore_type = 'biological';
    else
        app.EventParams.pore_type = 'solid'; % default fallback
    end
    
    % get detection mode - revised logic
    selected_nodes = app.Detection_mode.CheckedNodes;
    if ~isempty(selected_nodes)
        mode_texts = {selected_nodes.Text};
        
        % check mode combinations
        has_manual = any(contains(mode_texts, 'Manual'));
        has_linear = any(contains(mode_texts, 'Linear baseline + adaptive threshold'));
        has_gaussian = any(contains(mode_texts, 'Gaussian line + adaptive threshold'));
        has_window = any(contains(mode_texts, 'Dynamic baseline + Fixed threshold'));
        
        if has_window
            app.EventParams.process_mode = app.EventMODE_WINDOW;
        elseif has_manual && has_linear
            app.EventParams.process_mode = app.EventMODE_MANUAL;
            app.EventParams.use_linear_baseline = true;
        elseif has_manual && has_gaussian
            app.EventParams.process_mode = app.EventMODE_MANUAL;
            app.EventParams.use_linear_baseline = false;
        elseif has_manual
            app.EventParams.process_mode = app.EventMODE_MANUAL;
            % check baseline-method sub-options
            if any(contains(mode_texts, 'Linear fitting'))
                app.EventParams.use_linear_baseline = true;
            else
                app.EventParams.use_linear_baseline = false;
            end
        elseif has_linear
            app.EventParams.process_mode = app.EventMODE_LINEAR;
        elseif has_gaussian
            app.EventParams.process_mode = app.EventMODE_GAUSSIAN;
        else
            app.EventParams.process_mode = app.EventMODE_MANUAL; % default
        end
    else
        app.EventParams.process_mode = app.EventMODE_MANUAL; % default
    end
    
    app.EventProcessMode = app.EventParams.process_mode;
    app.EventAutoMode = app.Auto.Value;
    
    % parameter validation
    validateParamsno_2(app);
end
% parameter validation
function validateParamsno_2(app)
        % parameter validation
        if app.EventParams.cutoff_low <= 0
            app.EventParams.cutoff_low = app.EventDEFAULT_CUTOFF;
        end
        if app.EventParams.sigma <= 0
            app.EventParams.sigma = app.EventDEFAULT_SIGMA;
        end
        if app.EventParams.dynamic_window_sec <= 0
            app.EventParams.dynamic_window_sec = app.EventDEFAULT_WINDOW;
        end
        if app.EventParams.max_time <= 0
            app.EventParams.max_time = app.EventDEFAULT_MAXTIME;
        end
    end

%% XII, Display Update Functions

%update the raw data display
function updateOriginalDataDisplayno_2(app)
    % update the raw data display - revised version: display the unprocessed raw data
    if isempty(app.EventCurrentRawData) || isempty(app.EventCurrentTime)
        cla(app.Display_the_original_dataUIAxes);
        title(app.Display_the_original_dataUIAxes, 'Raw Current and Processed Data Plot');
        return;
    end
    
    % clear the old display
    cla(app.Display_the_original_dataUIAxes);
    hold(app.Display_the_original_dataUIAxes, 'on');
    
    % plot the original unprocessed current data
    plot(app.Display_the_original_dataUIAxes, app.EventCurrentTime, app.EventCurrentRawData, ...
        'Color', app.EventCOLOR_CURRENT, 'LineWidth', 1.2, 'DisplayName', 'Current');
    
    % if filtered data is available, it can be overlaid for comparison
    if ~isempty(app.EventCurrentFilteredData)
        plot(app.Display_the_original_dataUIAxes, app.EventCurrentTime, app.EventCurrentFilteredData, ...
            '--', 'Color', [0.8, 0.5, 0.2], 'LineWidth', 1, 'DisplayName', 'filtered current');
    end
    
    % plot the baseline(if available)
    if ~isempty(app.EventCurrentBaseline)
        plot(app.Display_the_original_dataUIAxes, app.EventCurrentTime, app.EventCurrentBaseline, ...
            '--', 'Color', app.EventCOLOR_BASELINE, 'LineWidth', 1.5, 'DisplayName', 'baseline');
    end
    
    % plot the threshold line(if available)
    if ~isempty(app.EventThresholdSequence)
        plot(app.Display_the_original_dataUIAxes, app.EventCurrentTime, app.EventThresholdSequence, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5, 'DisplayName', 'threshold line');
    end
    
    % plot event extrema(if available)- add safety checks
    if ~isempty(app.EventCurrentEvents) && isstruct(app.EventCurrentEvents) && ...
       isfield(app.EventCurrentEvents, 'extremum_indices') && ...
       ~isempty(app.EventCurrentEvents.extremum_indices)
        
        % ensure indices are within the valid range
        valid_indices = app.EventCurrentEvents.extremum_indices;
        valid_indices = valid_indices(valid_indices > 0 & valid_indices <= length(app.EventCurrentRawData));
        
        if ~isempty(valid_indices)
            plot(app.Display_the_original_dataUIAxes, ...
                app.EventCurrentTime(valid_indices), ...
                app.EventCurrentRawData(valid_indices), ...
                'o', 'Color', app.EventCOLOR_EVENTS, 'MarkerSize', 6, 'MarkerFaceColor', app.EventCOLOR_EVENTS, ...
                'DisplayName', 'detect events');
        end
    end
    
    xlabel(app.Display_the_original_dataUIAxes, 'Time (s)');
    ylabel(app.Display_the_original_dataUIAxes, 'Current (nA)');
    title(app.Display_the_original_dataUIAxes, 'Raw Current and Processed Data Plot');
    grid(app.Display_the_original_dataUIAxes, 'on');
    legend(app.Display_the_original_dataUIAxes, 'show', 'Location', 'best');
    hold(app.Display_the_original_dataUIAxes, 'off');
end

%update the event detection display
function updateEventDetectionDisplayno_2(app)
    % update the event detection display - revised version
    
    % check whether event data is valid
    if isempty(app.EventCurrentEvents) || ~isstruct(app.EventCurrentEvents) || ...
       ~isfield(app.EventCurrentEvents, 'amplitude') || isempty(app.EventCurrentEvents.amplitude)
        cla(app.Overall_Inspection_ChartUIAxe);
        title(app.Overall_Inspection_ChartUIAxe, 'event detection results');
        return;
    end
    
    % clear the old display
    cla(app.Overall_Inspection_ChartUIAxe);
    hold(app.Overall_Inspection_ChartUIAxe, 'on');
    
    % plot the filtered current
    if ~isempty(app.EventCurrentFilteredData) && ~isempty(app.EventCurrentTime)
        plot(app.Overall_Inspection_ChartUIAxe, app.EventCurrentTime, app.EventCurrentFilteredData, ...
            'Color', app.EventCOLOR_CURRENT, 'LineWidth', 1);
    end
    
    % plot the baseline
    if ~isempty(app.EventCurrentBaseline) && ~isempty(app.EventCurrentTime)
        plot(app.Overall_Inspection_ChartUIAxe, app.EventCurrentTime, app.EventCurrentBaseline, ...
            '--', 'Color', app.EventCOLOR_BASELINE, 'LineWidth', 1.5);
    end
    
    % plot the threshold line
    if ~isempty(app.EventThresholdSequence) && ~isempty(app.EventCurrentTime)
        plot(app.Overall_Inspection_ChartUIAxe, app.EventCurrentTime, app.EventThresholdSequence, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5);
    elseif isfield(app.EventCurrentEvents, 'final_threshold') && ~isnan(app.EventCurrentEvents.final_threshold)
        plot(app.Overall_Inspection_ChartUIAxe, app.EventCurrentTime, ...
            ones(size(app.EventCurrentTime)) * app.EventCurrentEvents.final_threshold, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5);
    end
    
    % plot event extrema - add safety checks
    if isfield(app.EventCurrentEvents, 'extremum_indices') && ...
       ~isempty(app.EventCurrentEvents.extremum_indices) && ...
       ~isempty(app.EventCurrentTime) && ~isempty(app.EventCurrentFilteredData)
        
        % ensure indices are within the valid range
        valid_indices = app.EventCurrentEvents.extremum_indices;
        valid_indices = valid_indices(valid_indices > 0 & valid_indices <= length(app.EventCurrentFilteredData));
        
        if ~isempty(valid_indices)
            plot(app.Overall_Inspection_ChartUIAxe, ...
                app.EventCurrentTime(valid_indices), ...
                app.EventCurrentFilteredData(valid_indices), ...
                'o', 'Color', app.EventCOLOR_EVENTS, 'MarkerSize', 6, 'MarkerFaceColor', app.EventCOLOR_EVENTS);
        end
    end
    
    xlabel(app.Overall_Inspection_ChartUIAxe, 'Time (s)');
    ylabel(app.Overall_Inspection_ChartUIAxe, 'Current (nA)');
    title(app.Overall_Inspection_ChartUIAxe, sprintf('Event detection result (detected %d events)', length(app.EventCurrentEvents.amplitude)));
    grid(app.Overall_Inspection_ChartUIAxe, 'on');
    hold(app.Overall_Inspection_ChartUIAxe, 'off');
end



%% XIII, Auxiliary Visualization Functions

%update the visualization folder table
function updateVisualizationTableno_2(app)
    % update the visualization folder table - simplified version: display folder names only
    if isempty(app.EventProcessedFolders)
        app.Folder_List2_2.Data = {};
        return;
    end

    % build the table data - single column only: folder name
    table_data = cell(length(app.EventProcessedFolders), 1);
    for i = 1:length(app.EventProcessedFolders)
        [~, folder_name] = fileparts(app.EventProcessedFolders{i});
        table_data{i, 1} = folder_name;
    end

    % set the table data
    app.Folder_List2_2.Data = table_data;
    app.Folder_List2_2.ColumnFormat = {'char'}; % single column of text only
    app.Folder_List2_2.ColumnEditable = false; % not editable
    
    % automatically select the first folder
    if ~isempty(app.EventProcessedFolders)
        app.EventSelectedVisualizationFolder = app.EventProcessedFolders{1};
        [~, folder_name] = fileparts(app.EventSelectedVisualizationFolder);
        fprintf('automatically select the first folder: %s\n', folder_name);
    end
end

function updateVisualizationDisplayno_2(app, all_events)
    % update the visualization display - English-title version, no legend, includingR²calculate (use normal distributions for all fits)
    
    try
        if isempty(all_events.amplitude)
            fprintf('Warning: no event data available for display\n');
            return;
        end
        
        fprintf('update the visualization display, number of events: %d, useBincount: %d\n', length(all_events.amplitude), app.EventHistogramBin);

        % 1. amplitude distribution plot(with a normal distribution fit)
        try
            cla(app.AmplitudeUIAxes);
            h_amp = histogram(app.AmplitudeUIAxes, all_events.amplitude, app.EventHistogramBin, ...
                'FaceColor', [0.8, 0.2, 0.2], 'EdgeColor', 'none');
            hold(app.AmplitudeUIAxes, 'on');
            
            r2_amp = 0;
            try
                pd_amp = fitdist(all_events.amplitude, 'Normal');
                x_fit = linspace(min(all_events.amplitude), max(all_events.amplitude), 200);
                y_fit = pdf(pd_amp, x_fit) * length(all_events.amplitude) * h_amp.BinWidth;
                plot(app.AmplitudeUIAxes, x_fit, y_fit, 'k-', 'LineWidth', 2);
                
                % calculate R²
                bin_centers = h_amp.BinEdges(1:end-1) + h_amp.BinWidth/2;
                [counts, ~] = histcounts(all_events.amplitude, h_amp.BinEdges);
                pdf_obs = counts / (sum(counts) * h_amp.BinWidth);
                pdf_exp = pdf(pd_amp, bin_centers);
                valid_idx = pdf_obs > 0;
                if sum(valid_idx) > 1
                    ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                    if ss_tot > 0
                        r2_amp = max(0, 1 - sum((pdf_obs(valid_idx) - pdf_exp(valid_idx)).^2)/ss_tot);
                    end
                end
            catch
                fprintf('amplitude normal fit failed\n');
            end
            
            xlabel(app.AmplitudeUIAxes, 'Amplitude (nA)');
            ylabel(app.AmplitudeUIAxes, 'Count');
            title(app.AmplitudeUIAxes, sprintf('Amplitude Distribution (R² = %.4f)', r2_amp)); 
            grid(app.AmplitudeUIAxes, 'on');
            hold(app.AmplitudeUIAxes, 'off');
        catch ME
            fprintf('error while updating the amplitude distribution plot: %s\n', ME.message);
        end
        
        % 2. dwell-time distribution plot(switch back to a normal distribution Normal)
        try
            cla(app.blocking_timeUIAxes);
            h_dwell = histogram(app.blocking_timeUIAxes, all_events.dwell_time, app.EventHistogramBin, ...
                'FaceColor', app.EventCOLOR_DWELLTIME, 'EdgeColor', 'none');
            hold(app.blocking_timeUIAxes, 'on');
            
            r2_dwell = 0;
            try
                pd_dwell = fitdist(all_events.dwell_time, 'Normal');
                x_fit = linspace(min(all_events.dwell_time), max(all_events.dwell_time), 200);
                y_fit = pdf(pd_dwell, x_fit) * length(all_events.dwell_time) * h_dwell.BinWidth;
                plot(app.blocking_timeUIAxes, x_fit, y_fit, 'k-', 'LineWidth', 2);
                
                % calculate R²
                bin_centers = h_dwell.BinEdges(1:end-1) + h_dwell.BinWidth/2;
                [counts, ~] = histcounts(all_events.dwell_time, h_dwell.BinEdges);
                pdf_obs = counts / (sum(counts) * h_dwell.BinWidth);
                pdf_exp = pdf(pd_dwell, bin_centers);
                valid_idx = pdf_obs > 0;
                if sum(valid_idx) > 1
                    ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                    if ss_tot > 0
                        r2_dwell = max(0, 1 - sum((pdf_obs(valid_idx) - pdf_exp(valid_idx)).^2)/ss_tot);
                    end
                end
            catch ME
                fprintf('dwell-time fit failed: %s\n', ME.message);
            end
            
            xlabel(app.blocking_timeUIAxes, 'Dwell Time (ms)');
            ylabel(app.blocking_timeUIAxes, 'Count');
            title(app.blocking_timeUIAxes, sprintf('Dwell Time Distribution (R² = %.4f)', r2_dwell));
            grid(app.blocking_timeUIAxes, 'on');
            hold(app.blocking_timeUIAxes, 'off');
        catch ME
            fprintf('error while updating the dwell-time distribution plot: %s\n', ME.message);
        end
        
        % 3. scatter plot
        try
            cla(app.scatter_plot);
            scatter(app.scatter_plot, all_events.dwell_time, all_events.amplitude, 50, ...
                'filled', 'MarkerFaceColor', app.EventCOLOR_SCATTER, 'MarkerFaceAlpha', 0.6);
            xlabel(app.scatter_plot, 'Dwell Time (ms)');
            ylabel(app.scatter_plot, 'Amplitude (nA)');
            title(app.scatter_plot, sprintf('Scatter Plot (Total Events: %d)', length(all_events.amplitude)));
            grid(app.scatter_plot, 'on');
        catch ME
            fprintf('error while updating the scatter plot: %s\n', ME.message);
        end
        
        % 4. update the waveform display
        try
            app.EventMaxWaveformPage = max(1, ceil(length(all_events.amplitude) / app.EventWaveformsPerPage));
            app.EventCurrentWaveformPage = 1;
            app.Page_number.Value = 1;
            updateWaveformDisplayno_2(app);
        catch ME
            fprintf('error while updating the waveform display: %s\n', ME.message);
        end
        
        % 5. update the data statistics display
        try
            if isvalid(app.Total_number_of_events)
                app.Total_number_of_events.Value = length(all_events.amplitude);
            end
            if isvalid(app.Amplitude)
                if ~isempty(all_events.amplitude)
                    app.Amplitude.Value = mean(all_events.amplitude);
                end
            end
            if isvalid(app.TimeDate) 
                if ~isempty(all_events.dwell_time)
                    app.TimeDate.Value = mean(all_events.dwell_time);
                end
            end
        catch ME
            fprintf('error while updating the statistics display: %s\n', ME.message);
        end
        
    catch ME
        fprintf('error occurred while updating the visualization display: %s\n', ME.message);
    end
end


%% XIV, Waveform Display and Saving Functions(MATfile waveform data section)


% update the waveform display(multi-file support)
function updateWaveformDisplayno_2(app)
    % update the waveform display - multi-file support version
    
    try
        % clear the current axes
        cla(app.Waveform_diagramUIAxes);
        
        % check whether there is data currently being displayed
        if isempty(app.EventCurrentDisplayData) || isempty(app.EventCurrentDisplayData.amplitude)
            title(app.Waveform_diagramUIAxes, 'waveform plot');
            return;
        end
        
        % calculate the event range on the current page
        total_events = length(app.EventCurrentDisplayData.amplitude);
        start_idx = (app.EventCurrentWaveformPage - 1) * app.EventWaveformsPerPage + 1;
        end_idx = min(app.EventCurrentWaveformPage * app.EventWaveformsPerPage, total_events);
        
        % check whether multi-file data is supported
        if isfield(app.EventCurrentDisplayData, 'all_files_data') && ...
           isfield(app.EventCurrentDisplayData, 'event_file_mapping')
            
            % multi-file mode: determine the required file data based on the event range
            generateMultiFileWaveformImageno_2(app, start_idx, end_idx);
        else
            % single-file mode: use the original logic
            if isfield(app.EventCurrentDisplayData, 'file_events') && ...
               ~isempty(app.EventCurrentDisplayData.file_events) && ...
               isfield(app.EventCurrentDisplayData.file_events, 'current_data')
                
                % generate and display waveform images
                generateAndDisplayWaveformImageno_2(app, start_idx, end_idx);
            else
                % if detailed data is unavailable, display statistical charts
                showStatisticalChartno_2(app, start_idx, end_idx);
            end
        end
        
    catch ME
        title(app.Waveform_diagramUIAxes, sprintf('waveform display error: %s', ME.message));
        fprintf('waveform display error: %s\n', ME.message);
    end
end

function generateAndDisplayWaveformImageno_2(app, start_idx, end_idx)
    % generate waveform images and display them inUIAxesdisplay in(change to5rows4column layout)- fixed version
    
    try
        file_events = app.EventCurrentDisplayData.file_events;
        current_data = file_events.current_data;
        time_data = file_events.time_data;
        events = file_events.events;
        
        % getUIAxesactual pixel dimensions of the
        try
            axes_pos = getpixelposition(app.Waveform_diagramUIAxes);
            ui_width = axes_pos(3);
            ui_height = axes_pos(4);
        catch
            ui_width = 539;
            ui_height = 578;
        end
        dpi_scale = 2.0;
        height_scale = 7;
        width_scale = 2;
        
        fig_width = round(ui_width * dpi_scale * width_scale);
        fig_height = round(ui_height * dpi_scale * height_scale);
        
        fprintf('UIAxessize: %dx%d pixels, generated image size: %dx%d pixels\n', ui_width, ui_height, fig_width, fig_height);
        
        % create a temporary figure
        temp_fig = figure('Visible', 'off', 'Color', 'w', ...
                         'Position', [100, 100, fig_width, fig_height], ...
                         'PaperPositionMode', 'auto', ...
                         'Units', 'pixels');
        
        % calculate the number of events displayed on the current page
        num_events_this_page = min(app.EventWaveformsPerPage, end_idx - start_idx + 1);
        num_events_this_page = min(num_events_this_page, length(events.start_indices) - start_idx + 1);
        
        % if there are no events to display
        if num_events_this_page <= 0
            close(temp_fig);
            cla(app.Waveform_diagramUIAxes);
            title(app.Waveform_diagramUIAxes, sprintf('Page %d of %d - no event data', app.EventCurrentWaveformPage, app.EventMaxWaveformPage));
            return;
        end
        
        % change to5rows4column layout
        rows = 5;
        cols = 4;
        actual_events = min(num_events_this_page, 20);
        
        fprintf('generate waveform plots: display page %d-%d events, of %d subplots(5rows4column layout)\n', start_idx, start_idx + actual_events - 1, actual_events);
        
        % adjust subplot spacing to fit the image size
        subplot_margin = 0.02;
        
        % plot the waveform for each event - use5rows4column layout
        for i = 1:actual_events
            event_idx = start_idx + i - 1;
            
            % ===== fix: breakchange tocontinue =====
            if event_idx > length(events.start_indices)
                fprintf('  event index %d exceedsstart_indiceslength %d, skip\n', event_idx, length(events.start_indices));
                continue;  % fix: originally wasbreak
            end
            % ===== fix completed =====
            
            % create subplots, use5rows4column layout
            ax = subplot(rows, cols, i);
            
            try
                % calculate the display window - consistent with the original file
                event_duration = events.end_indices(event_idx) - events.start_indices(event_idx);
                pre_points = round(0.6 * event_duration);
                post_points = round(0.6 * event_duration);
                
                win_start = max(1, events.start_indices(event_idx) - pre_points);
                win_end = min(length(current_data), events.end_indices(event_idx) + post_points);
                
                % plot the waveform - consistent with the original file
                plot(ax, time_data(win_start:win_end), current_data(win_start:win_end), 'b-', 'LineWidth', 1.5 * dpi_scale / 2);
                hold(ax, 'on');
                
                % mark key points - consistent with the original file
                plot(ax, time_data(events.start_indices(event_idx)), current_data(events.start_indices(event_idx)), ...
                     'go', 'MarkerSize', 6 * dpi_scale / 2, 'LineWidth', 1.5 * dpi_scale / 2);
                plot(ax, time_data(events.end_indices(event_idx)), current_data(events.end_indices(event_idx)), ...
                     'bs', 'MarkerSize', 6 * dpi_scale / 2, 'LineWidth', 1.5 * dpi_scale / 2);
                
                if isfield(events, 'extremum_indices') && event_idx <= length(events.extremum_indices)
                    plot(ax, time_data(events.extremum_indices(event_idx)), current_data(events.extremum_indices(event_idx)), ...
                         'ro', 'MarkerSize', 5 * dpi_scale / 2, 'MarkerFaceColor', 'r');
                end
                
                % set subplot properties - according toDPIadjust font size when scaling
                base_font_size = round(7 * dpi_scale / 2);
                title_font_size = round(8 * dpi_scale / 2);
                
                title(ax, sprintf('event %d\n%.2f nA / %.1f ms', event_idx, events.amplitude(event_idx), events.dwell_time(event_idx)), ...
                    'FontSize', title_font_size, 'FontWeight', 'normal');
                xlabel(ax, 'Time (s)', 'FontSize', base_font_size);
                ylabel(ax, 'Current (nA)', 'FontSize', base_font_size);
                grid(ax, 'on');
                
                % adjust the axes font size
                set(ax, 'FontSize', base_font_size);
                
                % adjust subplot margins
                pos = get(ax, 'Position');
                pos(1) = pos(1) + subplot_margin/2;
                pos(2) = pos(2) + subplot_margin/2;
                pos(3) = pos(3) - subplot_margin;
                pos(4) = pos(4) - subplot_margin;
                set(ax, 'Position', pos);
                
                hold(ax, 'off');
                
            catch sub_ME
                % if an individual subplot encounters an error, display the error message
                cla(ax);
                text(ax, 0.5, 0.5, sprintf('event %d\ndisplay error', event_idx), ...
                    'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
                    'FontSize', base_font_size);
                fprintf('subplot %d display error: %s\n', i, sub_ME.message);
            end
        end
        
        % add an overall title - consistent with the original file
        title_font_size = round(12 * dpi_scale / 2);
        sgtitle(temp_fig, sprintf('Event waveform diagram (Page %d of %d, event %d-%d)', ...
            app.EventCurrentWaveformPage, app.EventMaxWaveformPage, start_idx, end_idx), ...
            'FontSize', title_font_size, 'FontWeight', 'bold');
        
        % save the image to a temporary file
        temp_folder = tempdir;
        temp_filename = fullfile(temp_folder, sprintf('temp_waveforms_page_%d_%d.png', app.EventCurrentWaveformPage, randi(100000)));
        
        % set the figure size and save(use highDPI)
        resolution_dpi = round(150 * dpi_scale);
        
        % ensure the figure dimensions are set correctly
        set(temp_fig, 'PaperUnits', 'inches');
        set(temp_fig, 'PaperPosition', [0 0 fig_width/resolution_dpi fig_height/resolution_dpi]);
        set(temp_fig, 'PaperSize', [fig_width/resolution_dpi fig_height/resolution_dpi]);
        
        print(temp_fig, temp_filename, '-dpng', sprintf('-r%d', resolution_dpi));
        
        % close the temporary figure
        close(temp_fig);
        
        % check whether the image was generated successfully
        if exist(temp_filename, 'file')
            try
                % read the image data
                img_data = imread(temp_filename);
                
                % clear the currentUIAxes
                cla(app.Waveform_diagramUIAxes);
                
                % atUIAxesdisplay the image in
                imshow(img_data, 'Parent', app.Waveform_diagramUIAxes, 'InitialMagnification', 'fit');
                
                % set the title
                title(app.Waveform_diagramUIAxes, sprintf('Event waveform diagram (Page %d of %d)', ...
                    app.EventCurrentWaveformPage, app.EventMaxWaveformPage), ...
                    'FontSize', 12, 'FontWeight', 'bold');
                
                % delete the temporary file
                delete(temp_filename);
                
                fprintf('waveform image displayed successfully, actual image size: %dx%d pixels\n', size(img_data, 2), size(img_data, 1));
                
            catch display_ME
                fprintf('error while displaying the image: %s\n', display_ME.message);
                % delete the temporary file
                if exist(temp_filename, 'file')
                    delete(temp_filename);
                end
                % display alternative statistical charts
                showStatisticalChartno_2(app, start_idx, end_idx);
            end
        else
            error('image file generation failed');
        end
        
    catch ME
        % ensure the temporary figure is closed
        if exist('temp_fig', 'var') && ishandle(temp_fig)
            close(temp_fig);
        end
        
        % delete any leftover temporary files
        if exist('temp_filename', 'var') && exist(temp_filename, 'file')
            delete(temp_filename);
        end
        
        % display the error message
        fprintf('error while generating the waveform image: %s\n', ME.message);
        
        % atUIAxesdisplay the error message in
        cla(app.Waveform_diagramUIAxes);
        text(app.Waveform_diagramUIAxes, 0.5, 0.5, sprintf('waveform plot generation failed\n%s', ME.message), ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
            'Units', 'normalized', 'FontSize', 10);
        
        % as an alternative, display statistical charts
        try
            showStatisticalChartno_2(app, start_idx, end_idx);
        catch
            title(app.Waveform_diagramUIAxes, 'waveform display failed');
        end
    end
end

% generate multi-file waveform images
function generateMultiFileWaveformImageno_2(app, start_idx, end_idx)
    % generate multi-file waveform images - fixed version: correct the local-index calculation logic
    
    try
        all_files_data = app.EventCurrentDisplayData.all_files_data;
        event_file_mapping = app.EventCurrentDisplayData.event_file_mapping;
        file_list = app.EventCurrentDisplayData.file_list;
        
        % ===== fix: consistency check =====
        total_events_check = length(app.EventCurrentDisplayData.amplitude);
        if length(event_file_mapping) ~= total_events_check
            fprintf('Critical Warning: event_file_mappinglength(%d) != total number of events(%d)\n', ...
                length(event_file_mapping), total_events_check);
            % truncate to the smaller value, prevent out-of-bounds access
            end_idx = min(end_idx, min(length(event_file_mapping), total_events_check));
        end
        % ===== fix completed =====
        
        % getUIAxesactual pixel dimensions of the
        try
            axes_pos = getpixelposition(app.Waveform_diagramUIAxes);
            ui_width = axes_pos(3);
            ui_height = axes_pos(4);
        catch
            ui_width = 539;
            ui_height = 578;
        end
        
        % create a figure with the sameUIAxesdimensions
        fig_width = ui_width * 2;
        fig_height = ui_height * 2;
        
        fprintf('UIAxessize: %dx%d pixels, generated image size: %dx%d pixels\n', ui_width, ui_height, fig_width, fig_height);
        
        % create a temporary figure
        temp_fig = figure('Color', 'w', 'Position', [100, 100, fig_width, fig_height], 'Visible', 'off');
        
        % calculate the number of events displayed on the current page
        num_events_this_page = min(app.EventWaveformsPerPage, end_idx - start_idx + 1);
        actual_events = min(num_events_this_page, 20);
        
        if actual_events <= 0
            close(temp_fig);
            cla(app.Waveform_diagramUIAxes);
            title(app.Waveform_diagramUIAxes, sprintf('Page %d of %d - no event data', app.EventCurrentWaveformPage, app.EventMaxWaveformPage));
            return;
        end
        
        fprintf('generate waveform plots: display page %d-%d events, of %d subplots(5rows4column layout)\n', start_idx, end_idx, actual_events);
        
        % ===== fix addition: precompute cumulative event offsets for each file =====
        % this allows global event indices to be accurately converted to local indices within each file
        file_event_counts = zeros(length(file_list), 1);
        for f = 1:length(file_list)
            fname = file_list{f};
            if isKey(all_files_data, fname)
                fdata = all_files_data(fname);
                if isfield(fdata, 'events') && isfield(fdata.events, 'start_indices')
                    file_event_counts(f) = length(fdata.events.start_indices);
                end
            end
        end
        file_event_offsets = [0; cumsum(file_event_counts(1:end-1))];
        fprintf('event count for each file: %s, cumulative offset: %s\n', ...
            mat2str(file_event_counts'), mat2str(file_event_offsets'));
        % ===== end of fix addition =====
        
        % plot the waveform for each event - use5rows4column layout
        subplot_idx = 1;
        skipped_count = 0;
        
        for i = 1:actual_events
            if subplot_idx > 20
                break;
            end
            
            event_idx = start_idx + i - 1;
            
            % ===== fix: safety check =====
            if event_idx > length(event_file_mapping)
                fprintf('  event %d out of mapping range(%d), skip\n', event_idx, length(event_file_mapping));
                skipped_count = skipped_count + 1;
                continue;  % fix: usecontinueis notbreak
            end
            % ===== fix completed =====
            
            % determine which file this event belongs to
            file_index = event_file_mapping(event_idx);
            if file_index > length(file_list)
                fprintf('  event %d file index of %d exceeds the file list(%d), skip\n', event_idx, file_index, length(file_list));
                skipped_count = skipped_count + 1;
                continue;
            end
            
            filename = file_list{file_index};
            if ~isKey(all_files_data, filename)
                fprintf('  file %s not in the data, skip the event %d\n', filename, event_idx);
                skipped_count = skipped_count + 1;
                continue;
            end
            
            file_data = all_files_data(filename);
            
            % create subplots - change to5rows4column
            subplot(5, 4, subplot_idx);
            
            try
                % ===== core fix: rewrite the local-index calculation logic =====
                % method: count inevent_file_mapping, from position1toevent_idx, 
                % belonging to the same file(file_index)number of events, is the local index
                same_file_before = event_file_mapping(1:event_idx) == file_index;
                event_in_file_idx = sum(same_file_before);
                
                % get the event data for this file
                events = file_data.events;
                current_data = file_data.current_data;
                time_data = file_data.time_data;
                
                % check the local index for safety
                if event_in_file_idx < 1 || event_in_file_idx > length(events.start_indices)
                    fprintf('  event %d: local index %d exceeds the file %s event range(of%ditems), skip\n', ...
                        event_idx, event_in_file_idx, filename, length(events.start_indices));
                    skipped_count = skipped_count + 1;
                    text(0.5, 0.5, sprintf('event %d\nindex out of range', event_idx), ...
                        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
                        'FontSize', 9);
                    subplot_idx = subplot_idx + 1;
                    continue;  % fix: usecontinueis notbreak
                end
                % ===== end of core fix =====
                
                % calculate the display window
                event_duration = events.end_indices(event_in_file_idx) - events.start_indices(event_in_file_idx);
                pre_points = round(0.6 * event_duration);
                post_points = round(0.6 * event_duration);
                
                win_start = max(1, events.start_indices(event_in_file_idx) - pre_points);
                win_end = min(length(current_data), events.end_indices(event_in_file_idx) + post_points);
                
                % plot the waveform
                plot(time_data(win_start:win_end), current_data(win_start:win_end), 'b-', 'LineWidth', 1.5);
                hold on;
                
                % mark key points
                plot(time_data(events.start_indices(event_in_file_idx)), current_data(events.start_indices(event_in_file_idx)), ...
                     'go', 'MarkerSize', 8, 'LineWidth', 1.5);
                plot(time_data(events.end_indices(event_in_file_idx)), current_data(events.end_indices(event_in_file_idx)), ...
                     'bs', 'MarkerSize', 8, 'LineWidth', 1.5);
                
                % title format
                title(sprintf('event %d\n%.2f nA / %.1f ms', event_idx, ...
                    events.amplitude(event_in_file_idx), events.dwell_time(event_in_file_idx)), ...
                    'FontSize', 9, 'FontWeight', 'normal');
                
                % addX, Yaxis labels
                xlabel('Time (s)', 'FontSize', 8);
                ylabel('Current (nA)', 'FontSize', 8);
                
                % set tick-label font size
                set(gca, 'FontSize', 7);
                
                % show grid
                grid on;
                
            catch sub_ME
                % if an individual subplot encounters an error, display the error message
                text(0.5, 0.5, sprintf('event %d\ndisplay error', event_idx), ...
                    'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
                    'FontSize', 9);
                fprintf('    subplot %d display error: %s\n', subplot_idx, sub_ME.message);
            end
            
            subplot_idx = subplot_idx + 1;
        end
        
        % ===== fix addition: output diagnostic information =====
        success_count = subplot_idx - 1 - skipped_count;
        fprintf('waveform plot generation completed: try %d events, successfully %d items, skip %d items\n', ...
            actual_events, success_count, skipped_count);
        % ===== end of fix addition =====
        
        % add an overall title
        [~, folder_name] = fileparts(app.EventCurrentDisplayFolder);
        sgtitle(sprintf('event waveform - %s (Page %d of %d)', folder_name, app.EventCurrentWaveformPage, app.EventMaxWaveformPage), ...
                'FontSize', 14, 'FontWeight', 'bold');
        
        % save the image to a temporary file
        temp_folder = tempdir;
        temp_filename = fullfile(temp_folder, sprintf('temp_waveforms_page_%d_%d.png', app.EventCurrentWaveformPage, randi(100000)));
        
        % save - use300 DPI
        print(temp_fig, temp_filename, '-dpng', '-r300');
        
        % close the temporary figure
        close(temp_fig);
        
        % check whether the image was generated successfully
        if exist(temp_filename, 'file')
            try
                % read the image data
                img_data = imread(temp_filename);
                
                % clear the currentUIAxes
                cla(app.Waveform_diagramUIAxes);
                
                % atUIAxesdisplay the image in
                imshow(img_data, 'Parent', app.Waveform_diagramUIAxes, 'InitialMagnification', 'fit');
                
                % set the title
                title(app.Waveform_diagramUIAxes, sprintf('Event waveform diagram (Page %d of %d)', ...
                    app.EventCurrentWaveformPage, app.EventMaxWaveformPage), ...
                    'FontSize', 12, 'FontWeight', 'bold');
                
                % delete the temporary file
                delete(temp_filename);
                
                fprintf('waveform image displayed successfully, actual image size: %dx%d pixels\n', size(img_data, 2), size(img_data, 1));
                
            catch display_ME
                fprintf('error while displaying the image: %s\n', display_ME.message);
                if exist(temp_filename, 'file')
                    delete(temp_filename);
                end
                showStatisticalChartno_2(app, start_idx, end_idx);
            end
        else
            error('image file generation failed');
        end
        
    catch ME
        if exist('temp_fig', 'var') && ishandle(temp_fig)
            close(temp_fig);
        end
        
        if exist('temp_filename', 'var') && exist(temp_filename, 'file')
            delete(temp_filename);
        end
        
        fprintf('error while generating multi-file waveform images: %s\n', ME.message);
        fprintf('detailed error: %s\n', getReport(ME));
        
        cla(app.Waveform_diagramUIAxes);
        text(app.Waveform_diagramUIAxes, 0.5, 0.5, sprintf('waveform plot generation failed\n%s', ME.message), ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
            'Units', 'normalized', 'FontSize', 10);
        
        try
            showStatisticalChartno_2(app, start_idx, end_idx);
        catch
            title(app.Waveform_diagramUIAxes, 'waveform display failed');
        end
    end
end

% display statistical charts(alternative)
function showStatisticalChartno_2(app, start_idx, end_idx)
    % display statistical charts(fallback solution when waveform images cannot be generated)
    
    try
        % display the amplitude and dwell time of events on the current page
        page_amplitudes = app.EventCurrentDisplayData.amplitude(start_idx:end_idx);
        page_dwell_times = app.EventCurrentDisplayData.dwell_time(start_idx:end_idx);
        
        % create a dualY-axis chart
        yyaxis(app.Waveform_diagramUIAxes, 'left');
        x_pos = 1:length(page_amplitudes);
        bar(app.Waveform_diagramUIAxes, x_pos, page_amplitudes, 'FaceColor', [0.8, 0.2, 0.2]);
        ylabel(app.Waveform_diagramUIAxes, 'Amplitude (nA)');
        
        yyaxis(app.Waveform_diagramUIAxes, 'right');
        plot(app.Waveform_diagramUIAxes, x_pos, page_dwell_times, 'o-', 'Color', [0.2, 0.6, 0.8], 'LineWidth', 2);
        ylabel(app.Waveform_diagramUIAxes, 'dwell time (ms)');
        
        xlabel(app.Waveform_diagramUIAxes, sprintf('event number (No.%dpage)', app.EventCurrentWaveformPage));
        title(app.Waveform_diagramUIAxes, sprintf('event statistics (Page %d of %d, event %d-%d)', ...
            app.EventCurrentWaveformPage, app.EventMaxWaveformPage, start_idx, end_idx));
        grid(app.Waveform_diagramUIAxes, 'on');
        
    catch ME
        fprintf('error while displaying statistical charts: %s\n', ME.message);
        title(app.Waveform_diagramUIAxes, sprintf('display error: %s', ME.message));
    end
end

% clean up the waveform display
function cleanupWaveformSubplotsno_2(app)
    % clean up the waveform display
    try
        if ~isempty(app.Waveform_diagramUIAxes) && isvalid(app.Waveform_diagramUIAxes)
            cla(app.Waveform_diagramUIAxes);
            title(app.Waveform_diagramUIAxes, 'waveform plot');
        end
    catch ME
        fprintf('error while cleaning up the waveform display: %s\n', ME.message);
    end
end

% generate event waveform image files(fixed multi-file processing version)
function generateEventWaveformImagesno_2(app, current_filt, time, events, filename, save_folder)
    % generate event waveform image files - fixed multi-file processing version
    
    try
        if isempty(events.amplitude) || length(events.amplitude) == 0
            return;
        end
        
        num_events = length(events.amplitude);
        events_per_page = 20;  % maximum per page20events
        total_pages = ceil(num_events / events_per_page);
        
        fprintf('    generate waveform images: %devents, of%dpage\n', num_events, total_pages);
        
        for page = 1:total_pages
            start_idx = (page - 1) * events_per_page + 1;
            end_idx = min(page * events_per_page, num_events);
            
            % create waveform plots
            fig = figure('Color', 'w', 'Position', [100, 100, 1600, 800], 'Visible', 'off');
            
            subplot_idx = 1;
            for i = start_idx:end_idx
                if subplot_idx > 20 || i > length(events.start_indices)
                    break;
                end
                
                subplot(5, 4, subplot_idx);
                
                try
                    % calculate the display window
                    event_duration = events.end_indices(i) - events.start_indices(i);
                    pre_points = round(0.6 * event_duration);
                    post_points = round(0.6 * event_duration);
                    
                    win_start = max(1, events.start_indices(i) - pre_points);
                    win_end = min(length(current_filt), events.end_indices(i) + post_points);
                    
                    % plot the waveform
                    plot(time(win_start:win_end), current_filt(win_start:win_end), 'b-', 'LineWidth', 1.5);
                    hold on;
                    
                    % mark key points
                    plot(time(events.start_indices(i)), current_filt(events.start_indices(i)), ...
                         'go', 'MarkerSize', 8, 'LineWidth', 1.5);
                    plot(time(events.end_indices(i)), current_filt(events.end_indices(i)), ...
                         'bs', 'MarkerSize', 8, 'LineWidth', 1.5);
                    
                    if isfield(events, 'extremum_indices') && i <= length(events.extremum_indices)
                        plot(time(events.extremum_indices(i)), current_filt(events.extremum_indices(i)), ...
                             'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
                    end
                    
                    title(sprintf('event %d\n%.2f nA / %.1f ms', i, events.amplitude(i), events.dwell_time(i)), 'FontSize', 10);
                    xlabel('Time (s)', 'FontSize', 8);
                    ylabel('Current (nA)', 'FontSize', 8);
                    grid on;
                    set(gca, 'FontSize', 8);
                    hold off;
                    
                catch sub_ME
                    text(0.5, 0.5, sprintf('event %d\ndisplay error', i), ...
                        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle');
                end
                
                subplot_idx = subplot_idx + 1;
            end
            
            sgtitle(sprintf('Event waveform diagram - %s - Page %d of %d (event %d-%d)', ...
                filename, page, total_pages, start_idx, end_idx), ...
                'FontSize', 14, 'FontWeight', 'bold');
            
            % save waveform plots - improve filename generation
            if total_pages == 1
                waveform_filename = sprintf('%s_waveforms.png', filename);
            else
                waveform_filename = sprintf('%s_waveforms_page_%d.png', filename, page);
            end
            
            % ensure the save path is correct
            full_save_path = fullfile(save_folder, waveform_filename);
            print(fig, full_save_path, '-dpng', '-r300');
            close(fig);
            
            fprintf('      waveform plot page%dpage saved: %s\n', page, waveform_filename);
        end
        
    catch ME
        fprintf('error while generating event waveform images: %s\n', ME.message);
    end
end

% generate and save all waveform plot pages
function generateAndSaveAllWaveformPagesno_2(app, all_events, save_folder)
    % generate and save all waveform plot pages - fixed version
    
    try
        if ~isfield(app.EventCurrentDisplayData, 'all_files_data') || ...
           ~isfield(app.EventCurrentDisplayData, 'event_file_mapping')
            fprintf('no detailed waveform data, skip saving waveform plots\n');
            return;
        end
        
        all_files_data = app.EventCurrentDisplayData.all_files_data;
        event_file_mapping = app.EventCurrentDisplayData.event_file_mapping;
        file_list = app.EventCurrentDisplayData.file_list;
        
        total_events = length(all_events.amplitude);
        
        % ===== fix: consistency check =====
        if length(event_file_mapping) ~= total_events
            fprintf('Critical Warning: event_file_mappinglength(%d) != total number of events(%d)\n', ...
                length(event_file_mapping), total_events);
            total_events = min(total_events, length(event_file_mapping));
        end
        
        % ensure the number of items per page is valid
        if isempty(app.EventWaveformsPerPage) || app.EventWaveformsPerPage <= 0
            app.EventWaveformsPerPage = 20;
        end
        % ===== fix completed =====
        
        total_pages = ceil(total_events / app.EventWaveformsPerPage);
        
        fprintf('start saving waveform plots: %devents, of%dpage\n', total_events, total_pages);
        
        % font size configuration
        title_font_size = 10;
        axis_label_font_size = 9;
        tick_font_size = 8;
        
        for page = 1:total_pages
            start_idx = (page - 1) * app.EventWaveformsPerPage + 1;
            end_idx = min(page * app.EventWaveformsPerPage, total_events);
            
            fprintf('  generate page%dwaveform plot (event %d-%d)\n', page, start_idx, end_idx);
            
            % create a figure
            fig = figure('Color', 'w', 'Position', [100, 100, 1600, 800], 'Visible', 'off');
            
            % calculate the number of events displayed on the current page
            num_events_this_page = min(app.EventWaveformsPerPage, end_idx - start_idx + 1);
            actual_events = min(num_events_this_page, 20);
            
            % plot the waveform for each event
            subplot_idx = 1;
            skipped_count = 0;
            
            for i = 1:actual_events
                if subplot_idx > 20
                    break;
                end
                
                event_idx = start_idx + i - 1;
                
                % ===== fix: safety check =====
                if event_idx > length(event_file_mapping)
                    fprintf('    event %d out of mapping range(%d), skip\n', event_idx, length(event_file_mapping));
                    skipped_count = skipped_count + 1;
                    continue;  % fix: usecontinueis notbreak
                end
                % ===== fix completed =====
                
                % determine which file this event belongs to
                file_index = event_file_mapping(event_idx);
                if file_index > length(file_list)
                    skipped_count = skipped_count + 1;
                    continue;
                end
                
                filename = file_list{file_index};
                if ~isKey(all_files_data, filename)
                    skipped_count = skipped_count + 1;
                    continue;
                end
                
                file_data = all_files_data(filename);
                
                % create subplots: 4rows5column
                ax = subplot(4, 5, subplot_idx);
                
                try
                    % ===== core fix: rewrite the local-index calculation logic =====
                    same_file_before = event_file_mapping(1:event_idx) == file_index;
                    event_in_file_idx = sum(same_file_before);
                    
                    % get the event data for this file
                    events = file_data.events;
                    current_data = file_data.current_data;
                    time_data = file_data.time_data;
                    
                    % check the local index for safety
                    if event_in_file_idx < 1 || event_in_file_idx > length(events.start_indices)
                        fprintf('    event %d: local index %d exceeds the file %s range(of%ditems), skip\n', ...
                            event_idx, event_in_file_idx, filename, length(events.start_indices));
                        cla(ax);
                        text(ax, 0.5, 0.5, sprintf('event %d\nindex out of range', event_idx), ...
                            'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
                            'FontSize', title_font_size);
                        skipped_count = skipped_count + 1;
                        subplot_idx = subplot_idx + 1;
                        continue;  % fix: usecontinueis notbreak
                    end
                    % ===== end of core fix =====
                    
                    % calculate the display window
                    event_duration = events.end_indices(event_in_file_idx) - events.start_indices(event_in_file_idx);
                    pre_points = round(0.6 * event_duration);
                    post_points = round(0.6 * event_duration);
                    
                    win_start = max(1, events.start_indices(event_in_file_idx) - pre_points);
                    win_end = min(length(current_data), events.end_indices(event_in_file_idx) + post_points);
                    
                    % plot the waveform
                    plot(ax, time_data(win_start:win_end), current_data(win_start:win_end), 'b-', 'LineWidth', 1.5);
                    hold(ax, 'on');
                    
                    % mark key points
                    plot(ax, time_data(events.start_indices(event_in_file_idx)), current_data(events.start_indices(event_in_file_idx)), ...
                         'go', 'MarkerSize', 8, 'LineWidth', 1.5);
                    plot(ax, time_data(events.end_indices(event_in_file_idx)), current_data(events.end_indices(event_in_file_idx)), ...
                         'bs', 'MarkerSize', 8, 'LineWidth', 1.5);
                    
                    % set the title
                    title(ax, sprintf('event %d\n%.2f nA / %.1f ms', event_idx, ...
                        events.amplitude(event_in_file_idx), events.dwell_time(event_in_file_idx)), ...
                        'FontSize', title_font_size, 'FontWeight', 'normal');
                    
                    % addX, Yaxis labels
                    xlabel(ax, 'Time (s)', 'FontSize', axis_label_font_size);
                    ylabel(ax, 'Current (nA)', 'FontSize', axis_label_font_size);
                    
                    % set tick-label font size
                    set(ax, 'FontSize', tick_font_size);
                    
                    % show grid
                    grid(ax, 'on');
                    
                    hold(ax, 'off');
                    
                catch sub_ME
                    % if an individual subplot encounters an error, display the error message
                    cla(ax);
                    text(ax, 0.5, 0.5, sprintf('event %d\ndisplay error', event_idx), ...
                        'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
                        'FontSize', title_font_size);
                    fprintf('    subplot %d display error: %s\n', subplot_idx, sub_ME.message);
                end
                
                subplot_idx = subplot_idx + 1;
            end
            
            % ===== fix addition: output diagnostic information =====
            success_count = subplot_idx - 1 - skipped_count;
            fprintf('    No.%dpage: try %d items, successfully %d items, skip %d items\n', ...
                page, actual_events, success_count, skipped_count);
            % ===== end of fix addition =====
            
            % add an overall title
            [~, folder_name] = fileparts(app.EventCurrentDisplayFolder);
            sgtitle(fig, sprintf('event waveform - %s (Page %d of %d)', folder_name, page, total_pages), ...
                    'FontSize', 14, 'FontWeight', 'bold');
            
            % save waveform plots
            if total_pages == 1
                waveform_filename = 'waveforms.png';
            else
                waveform_filename = sprintf('waveforms_page_%d.png', page);
            end
            
            full_save_path = fullfile(save_folder, waveform_filename);
            print(fig, full_save_path, '-dpng', '-r300');
            close(fig);
            
            fprintf('    waveform plot page%dpage saved: %s\n', page, waveform_filename);
        end
        
        fprintf('all waveform plots have been saved\n');
        
    catch ME
        fprintf('error while generating and saving waveform plots: %s\n', ME.message);
        fprintf('detailed error: %s\n', getReport(ME));
    end
end

% save the currently displayed waveform plot
function saveCurrentDisplayedWaveformno_2(app, save_folder)
    % save the currently displayed waveform plot
    try
        if isempty(app.EventCurrentDisplayData) || isempty(app.EventCurrentDisplayData.amplitude)
            fprintf('there is no currently displayed waveform plot to save\n');
            return;
        end
        
        % get the currentUIAxescontent displayed in
        fig = figure('Visible', 'off');
        copyobj(app.Waveform_diagramUIAxes, fig);
        
        % resize the figure
        set(fig, 'Position', [100, 100, 800, 600], 'Color', 'w');
        
        % save the currently displayed waveform plot
        current_display_file = fullfile(save_folder, 'current_waveform_display.png');
        print(fig, current_display_file, '-dpng', '-r300');
        close(fig);
        
        fprintf('the currently displayed waveform plot has been saved: current_waveform_display.png\n');
        
    catch ME
        fprintf('error while saving the currently displayed waveform plot: %s\n', ME.message);
    end
end


%% XV, Image Saving Functions(with a progress bar)


% generate the detection overview image(with a progress bar)
function success = generateDetectionSummaryImageWithProgressno_2(app, file_path, events, voltage, save_folder)
    % generate the detection overview image - progress-bar version
    
    success = false;
    
    % create a progress bar
    h_wait = waitbar(0, 'generating the detection overview image...', 'Name', 'image generation progress');
    
    try
        % reload the file data
        waitbar(0.1, h_wait, 'load file data...');
        [load_success, current_raw, dt_ms] = loadCurrentFileno_2(app, file_path);
        if ~load_success
            close(h_wait);
            return;
        end
        
        % preprocess the data
        waitbar(0.3, h_wait, 'preprocess the data...');
        preprocess_success = preprocessCurrentDatano_2(app);
        if ~preprocess_success
            close(h_wait);
            return;
        end
        
        [~, filename, ~] = fileparts(file_path);
        
        % generate a simplified detection plot
        waitbar(0.5, h_wait, 'generate a simplified detection plot...');
        generateSimpleDetectionImageno_2(app, filename, events, voltage, save_folder);
        
        % generate a full detection plot
        waitbar(0.7, h_wait, 'generate a full detection plot...');
        generateCompleteDetectionImageno_2(app, filename, events, voltage, save_folder);
        
        
        waitbar(1.0, h_wait, 'completed! ');
        pause(0.5);
        close(h_wait);
        
        success = true;
        
    catch ME
        if ishandle(h_wait)
            close(h_wait);
        end
        fprintf('error while generating the detection overview image: %s\n', ME.message);
    end
end

% generate a simplified detection plot
function generateSimpleDetectionImageno_2(app, filename, events, voltage, save_folder)
    % generate a simplified detection plot
    fig = figure('Color', 'w', 'Position', [100, 100, app.EventFIG_WIDTH, app.EventFIG_HEIGHT], 'Visible', 'off');
    plot(app.EventCurrentTime, app.EventCurrentFilteredData, 'b-', 'LineWidth', 1);
    hold on;
    
    if ~isempty(events.extremum_indices)
        valid_indices = events.extremum_indices;
        valid_indices = valid_indices(valid_indices > 0 & valid_indices <= length(app.EventCurrentFilteredData));
        if ~isempty(valid_indices)
            plot(app.EventCurrentTime(valid_indices), app.EventCurrentFilteredData(valid_indices), ...
                 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
        end
    end
    
    xlabel('Time (s)');
    ylabel('Current (nA)');
    % change the title to English
    title(sprintf('Translocation event - %s - Voltage: %d mV - Events: %d', filename, voltage, length(events.amplitude)));
    legend({'Filtered Current', 'Event Extrema'}, 'Location', 'northeastoutside');
    grid on;
    
    print(fig, fullfile(save_folder, [filename '_detection_simple.png']), '-dpng', ['-r' num2str(app.EventDPI)]);
    close(fig);
end

% generate a full detection plot
function generateCompleteDetectionImageno_2(app, filename, events, voltage, save_folder)
    % generate a full detection plot
    fig = figure('Color', 'w', 'Position', [100, 100, app.EventFIG_WIDTH, app.EventFIG_HEIGHT], 'Visible', 'off');
    plot(app.EventCurrentTime, app.EventCurrentFilteredData, 'b-', 'LineWidth', 1);
    hold on;
    plot(app.EventCurrentTime, app.EventCurrentBaseline, 'k--', 'LineWidth', 1.5);
    
    % add threshold lines according to the detection mode
    if isfield(events, 'threshold_sequence') && ~isempty(events.threshold_sequence)
        plot(app.EventCurrentTime, events.threshold_sequence, 'm--', 'LineWidth', 1.5);
        threshold_legend = 'Adaptive Threshold';
    elseif isfield(events, 'final_threshold') && ~isnan(events.final_threshold)
        plot(app.EventCurrentTime, ones(size(app.EventCurrentTime)) * events.final_threshold, 'm--', 'LineWidth', 1.5);
        threshold_legend = 'Final Threshold';
    elseif isfield(events, 'thresholds') && ~isempty(events.thresholds) && isfield(events, 'regions')
        for i = 1:size(events.regions, 1)
            plot([events.regions(i, 1), events.regions(i, 2)], ...
                 [events.thresholds(i), events.thresholds(i)], ...
                 'r--', 'LineWidth', 1.5);
        end
        threshold_legend = 'Region Thresholds';
    else
        threshold_legend = '';
    end
    
    if ~isempty(events.extremum_indices)
        valid_indices = events.extremum_indices;
        valid_indices = valid_indices(valid_indices > 0 & valid_indices <= length(app.EventCurrentFilteredData));
        if ~isempty(valid_indices)
            plot(app.EventCurrentTime(valid_indices), app.EventCurrentFilteredData(valid_indices), ...
                 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
        end
    end
    
    xlabel('Time (s)');
    ylabel('Current (nA)');
    % change the title to English
    title(sprintf('Translocation event - %s - Voltage: %d mV - Events: %d', filename, voltage, length(events.amplitude)));
    
    % build the legend
    legend_items = {'Filtered Current', 'Baseline', 'Event Extrema'};
    if ~isempty(threshold_legend)
        legend_items = {'Filtered Current', 'Baseline', threshold_legend, 'Event Extrema'};
    end
    legend(legend_items, 'Location', 'northeastoutside');
    grid on;
    
    print(fig, fullfile(save_folder, [filename '_detection_complete.png']), '-dpng', ['-r' num2str(app.EventDPI)]);
    close(fig);
end


%% XVI, Complete Image Generation and Data Saving Functions


% generate a scatter plot
function generateScatterPlotno_2(app, all_events, save_folder)
    % generate a scatter plot(300 DPI)- revised version: English labels, right-side parameter panel
    try
        % parameter validation
        if ~isstruct(all_events)
            error('all_eventsmust be a structure');
        end
        
        if ~isfield(all_events, 'amplitude') || ~isfield(all_events, 'dwell_time')
            error('all_eventsmust containamplitudeanddwell_timefields');
        end
        
        if isempty(all_events.amplitude) || isempty(all_events.dwell_time)
            fprintf('Warning: no event data available for generating the scatter plot\n');
            return;
        end
        
        % create a figure, leave space for the right-side parameter panel
        fig = figure('Color', 'w', 'Position', [100, 100, 1200, 700], 'Visible', 'off');
        
        % adjust the axes position, leave space for the right-side text box
        ax = axes('Position', [0.1, 0.15, 0.65, 0.75]);
        
        scatter(ax, all_events.dwell_time, all_events.amplitude, 30, 'filled', ...
                'MarkerFaceColor', [0.2, 0.6, 0.8], 'MarkerFaceAlpha', 0.7, 'MarkerEdgeColor', 'none');
        
        xlabel(ax, 'Dwell Time (ms)', 'FontSize', 14, 'FontWeight', 'bold');
        ylabel(ax, 'Amplitude (nA)', 'FontSize', 14, 'FontWeight', 'bold');
        title(ax, 'Event Scatter Plot', 'FontSize', 16, 'FontWeight', 'bold');
        
        grid(ax, 'on');
        set(ax, 'FontSize', 12);
        
        % calculate statistics
        mean_amp = mean(all_events.amplitude);
        mean_dwell = mean(all_events.dwell_time);
        
        % add a statistics text box on the right
        text_str = sprintf(['Statistics:\n', ...
                           'Mean Amplitude: %.3f nA\n', ...
                           'Mean Dwell Time: %.1f ms\n', ...
                           'Total Events: %d'], ...
                          mean_amp, mean_dwell, length(all_events.amplitude));
        
        annotation(fig, 'textbox', [0.78, 0.7, 0.2, 0.2], ...
                   'String', text_str, 'FontSize', 11, 'BackgroundColor', 'white', ...
                   'EdgeColor', 'black', 'FitBoxToText', 'on', ...
                   'VerticalAlignment', 'top', 'HorizontalAlignment', 'left');
        
        print(fig, fullfile(save_folder, 'scatter_plot.png'), '-dpng', '-r300');
        close(fig);
        
        fprintf('scatter plot saved successfully: %s\n', fullfile(save_folder, 'scatter_plot.png'));
        
    catch ME
        fprintf('error while generating the scatter plot: %s\n', ME.message);
    end
end

function generateSimpleHistogramno_2(app, data, label, unit, color, save_folder, filename)
    % generate a simple histogram(no fit, 300 DPI)- useapp.EventHistogramBin
    if isempty(data)
        return;
    end
    
    try
        % create a figure, leave space for the right-side parameter panel
        fig = figure('Color', 'w', 'Position', [100, 100, 1200, 700], 'Visible', 'off');
        
        % adjust the axes position, leave space for the right-side text box
        ax = axes('Position', [0.1, 0.15, 0.65, 0.75]);
        
        % useapp.EventHistogramBinasbincount
        n_bins = app.EventHistogramBin;
        
        % create a histogram, no border
        h = histogram(ax, data, n_bins, 'FaceColor', color, 'EdgeColor', 'none');
        
        % calculate statistics
        mean_val = mean(data);
        std_val = std(data);
        median_val = median(data);
        min_val = min(data);
        max_val = max(data);
        
        % unified English labels
        if contains(lower(label), 'amplitude')
            xlabel(ax, 'Amplitude (nA)', 'FontSize', 14, 'FontWeight', 'bold');
            title(ax, 'Amplitude Distribution', 'FontSize', 16, 'FontWeight', 'bold');
            param_name = 'Amplitude';
        else % dwell time
            xlabel(ax, 'Dwell Time (ms)', 'FontSize', 14, 'FontWeight', 'bold');
            title(ax, 'Dwell Time Distribution', 'FontSize', 16, 'FontWeight', 'bold');
            param_name = 'Dwell Time';
        end
        
        ylabel(ax, 'Count', 'FontSize', 14, 'FontWeight', 'bold');
        grid(ax, 'on');
        set(ax, 'FontSize', 12);
        
        % add a statistics text box on the right
        text_str = sprintf(['%s Statistics:\n\n', ...
                           'Mean: %.3f %s\n', ...
                           'Std Dev: %.3f %s\n', ...
                           'Median: %.3f %s\n', ...
                           'Min Value: %.3f %s\n', ...
                           'Max Value: %.3f %s\n', ...
                           'Sample Size: %d'], ...
                          param_name, mean_val, unit, std_val, unit, ...
                          median_val, unit, min_val, unit, max_val, unit, ...
                          length(data));
        
        annotation(fig, 'textbox', [0.78, 0.6, 0.2, 0.3], ...
                   'String', text_str, 'FontSize', 11, 'BackgroundColor', 'white', ...
                   'EdgeColor', 'black', 'FitBoxToText', 'on', ...
                   'VerticalAlignment', 'top', 'HorizontalAlignment', 'left');
        
        % addbincount information
        annotation(fig, 'textbox', [0.78, 0.3, 0.2, 0.15], ...
                   'String', sprintf('Histogram Settings:\nBin Count: %d\nBin Width: %.4f %s', ...
                   n_bins, range(data)/n_bins, unit), ...
                   'FontSize', 10, 'BackgroundColor', 'white', ...
                   'EdgeColor', 'black', 'FitBoxToText', 'on');
        
        % save the image
        full_path = fullfile(save_folder, filename);
        print(fig, full_path, '-dpng', '-r300');
        close(fig);
        
        fprintf('simple histogram saved successfully: %s (Bin=%d)\n', filename, n_bins);
        
    catch ME
        fprintf('error while generating the simple histogram: %s\n', ME.message);
        if exist('fig', 'var') && ishandle(fig)
            close(fig);
        end
    end
end

% generate distribution fit plots (use normal fits for all distributions Normal)
function generateDistributionWithFitno_2(app, data, label, unit, color, save_folder, filename)
    if isempty(data)
        return;
    end
    try
        fig = figure('Color', 'w', 'Position', [100, 100, 1200, 700], 'Visible', 'off');
        ax = axes('Position', [0.1, 0.15, 0.65, 0.75]);
        
        n_bins = app.EventHistogramBin;
        h = histogram(ax, data, n_bins, 'FaceColor', color, 'EdgeColor', 'none');
        hold(ax, 'on');
        
        % [modified points]: no longer distinguish Lognormal, use uniformly for all Normal fit
        pd = fitdist(data(:), 'Normal');
        x_fit = linspace(min(data), max(data), 200);
        dist_name = 'Normal';
        param_str = sprintf('μ = %.4f %s\nσ = %.4f %s', pd.mu, unit, pd.sigma, unit);
        
        if contains(lower(label), 'amplitude')
            xlabel(ax, 'Amplitude (nA)', 'FontSize', 14, 'FontWeight', 'bold');
            title(ax, 'Amplitude Distribution with Normal Fit', 'FontSize', 16, 'FontWeight', 'bold');
        else 
            xlabel(ax, 'Dwell Time (ms)', 'FontSize', 14, 'FontWeight', 'bold');
            title(ax, 'Dwell Time Distribution with Normal Fit', 'FontSize', 16, 'FontWeight', 'bold');
        end
        
        y_fit = pdf(pd, x_fit) * length(data) * h.BinWidth;
        plot(ax, x_fit, y_fit, 'k-', 'LineWidth', 3);
        
        % R² calculate
        bin_edges = h.BinEdges;
        bin_width = h.BinWidth;
        bin_centers = bin_edges(1:end-1) + bin_width/2;
        [counts, ~] = histcounts(data, bin_edges);
        pdf_observed = counts / (sum(counts) * bin_width);
        pdf_expected = pdf(pd, bin_centers);
        
        valid_idx = pdf_observed > 0;
        r_squared = 0;
        if sum(valid_idx) > 1
            ss_tot = sum((pdf_observed(valid_idx) - mean(pdf_observed(valid_idx))).^2);
            if ss_tot > 0
                r_squared = max(0, 1 - sum((pdf_observed(valid_idx) - pdf_expected(valid_idx)).^2)/ss_tot);
            end
        end
        
        ylabel(ax, 'Count', 'FontSize', 14, 'FontWeight', 'bold');
        grid(ax, 'on');
        set(ax, 'FontSize', 12);
        
        text_str = sprintf(['%s Distribution Parameters:\n', ...
                           '%s\n\n', ...
                           'Fit Quality:\n', ...
                           'R² = %.4f\n\n', ... 
                           'Data Statistics:\n', ...
                           'Sample Size = %d\n', ...
                           'Mean = %.4f %s\n', ...
                           'Min Value = %.4f %s\n', ...
                           'Max Value = %.4f %s'], ...
                          dist_name, param_str, r_squared, ...
                          length(data), mean(data), unit, min(data), unit, max(data), unit);
                          
        annotation(fig, 'textbox', [0.78, 0.6, 0.2, 0.3], ...
                   'String', text_str, 'FontSize', 10, 'BackgroundColor', 'white', ...
                   'EdgeColor', 'black', 'FitBoxToText', 'on', ...
                   'VerticalAlignment', 'top', 'HorizontalAlignment', 'left');
                   
        print(fig, fullfile(save_folder, filename), '-dpng', '-r300');
        close(fig);
    catch ME
        fprintf('error while generating distribution fit plots: %s\n', ME.message);
    end
end

% generate summary statistics plots
function generateSummaryPlotno_2(app, all_events, save_folder, folder_name)
    % generate summary statistics plots(300 DPI)- English-title version, additionalR²calculate (all normal distributions)
    try
        fig = figure('Color', 'w', 'Position', [100, 100, 1400, 1000], 'Visible', 'off');
        
        % upper left: amplitude histogram
        subplot(2, 2, 1);
        h_amp = histogram(all_events.amplitude, app.EventHistogramBin,  'FaceColor', [0.8, 0.2, 0.2], 'EdgeColor', 'none');
        hold on;
        r2_amp = 0;
        try
            pd_amp = fitdist(all_events.amplitude, 'Normal');
            x_fit = linspace(min(all_events.amplitude), max(all_events.amplitude), 200);
            y_fit = pdf(pd_amp, x_fit) * length(all_events.amplitude) * h_amp.BinWidth;
            plot(x_fit, y_fit, 'k-', 'LineWidth', 2);
            
            bin_centers = h_amp.BinEdges(1:end-1) + h_amp.BinWidth/2;
            [counts, ~] = histcounts(all_events.amplitude, h_amp.BinEdges);
            pdf_obs = counts / (sum(counts) * h_amp.BinWidth);
            pdf_exp = pdf(pd_amp, bin_centers);
            valid_idx = pdf_obs > 0;
            if sum(valid_idx) > 1
                ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                if ss_tot > 0
                    r2_amp = max(0, 1 - sum((pdf_obs(valid_idx)-pdf_exp(valid_idx)).^2)/ss_tot);
                end
            end
        catch
        end
        xlabel('Amplitude (nA)', 'FontSize', 12);
        ylabel('Count', 'FontSize', 12);
        title('Amplitude Distribution', 'FontSize', 14, 'FontWeight', 'bold');
        grid on;
        hold off;
        
        % upper right: dwell-time histogram (switch back to a normal distribution)
        subplot(2, 2, 2);
        h_dwell = histogram(all_events.dwell_time, app.EventHistogramBin,  'FaceColor', [0.2, 0.6, 0.8], 'EdgeColor', 'none');
        hold on;
        r2_dwell = 0;
        try
            pd_dwell = fitdist(all_events.dwell_time, 'Normal');
            x_fit = linspace(min(all_events.dwell_time), max(all_events.dwell_time), 200);
            y_fit = pdf(pd_dwell, x_fit) * length(all_events.dwell_time) * h_dwell.BinWidth;
            plot(x_fit, y_fit, 'k-', 'LineWidth', 2);
            
            bin_centers = h_dwell.BinEdges(1:end-1) + h_dwell.BinWidth/2;
            [counts, ~] = histcounts(all_events.dwell_time, h_dwell.BinEdges);
            pdf_obs = counts / (sum(counts) * h_dwell.BinWidth);
            pdf_exp = pdf(pd_dwell, bin_centers);
            valid_idx = pdf_obs > 0;
            if sum(valid_idx) > 1
                ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                if ss_tot > 0
                    r2_dwell = max(0, 1 - sum((pdf_obs(valid_idx)-pdf_exp(valid_idx)).^2)/ss_tot);
                end
            end
        catch
        end
        xlabel('Dwell Time (ms)', 'FontSize', 12);
        ylabel('Count', 'FontSize', 12);
        title('Dwell Time Distribution', 'FontSize', 14, 'FontWeight', 'bold');
        grid on;
        hold off;
        
        % lower left: scatter plot
        subplot(2, 2, 3);
        scatter(all_events.dwell_time, all_events.amplitude, 30, 'filled', ...
                'MarkerFaceColor', [0.2, 0.6, 0.8], 'MarkerFaceAlpha', 0.6, 'MarkerEdgeColor', 'none');
        xlabel('Dwell Time (ms)', 'FontSize', 12);
        ylabel('Amplitude (nA)', 'FontSize', 12);
        title('Scatter Plot', 'FontSize', 14, 'FontWeight', 'bold');
        grid on;
        
        % lower right: statistical information
        subplot(2, 2, 4);
        axis off;
        stats_text = sprintf(['Event Detection Summary\n\n', ...
                             'Data Source: %s\n', ...
                             'Total Events: %d\n\n', ...
                             'Amplitude Statistics:\n', ...
                             '  Mean: %.3f nA\n', ...
                             '  Std Dev: %.3f nA\n', ...
                             '  Min Value: %.3f nA\n', ...
                             '  Max Value: %.3f nA\n', ...
                             '  Fit R²: %.4f\n\n', ...
                             'Dwell Time Statistics:\n', ...
                             '  Mean: %.1f ms\n', ...
                             '  Std Dev: %.1f ms\n', ...
                             '  Min Value: %.1f ms\n', ...
                             '  Max Value: %.1f ms\n', ...
                             '  Fit R²: %.4f'], ...
                            folder_name, length(all_events.amplitude), ...
                            mean(all_events.amplitude), std(all_events.amplitude), ...
                            min(all_events.amplitude), max(all_events.amplitude), r2_amp, ...
                            mean(all_events.dwell_time), std(all_events.dwell_time), ...
                            min(all_events.dwell_time), max(all_events.dwell_time), r2_dwell);
                            
        text(0.1, 0.9, stats_text, 'Units', 'normalized', 'VerticalAlignment', 'top', ...
             'FontSize', 11, 'BackgroundColor', 'white', 'EdgeColor', 'black');
             
        sgtitle(sprintf('Event Detection Summary - %s', folder_name), 'FontSize', 16, 'FontWeight', 'bold');
        
        print(fig, fullfile(save_folder, 'summary_plot.png'), '-dpng', '-r300');
        close(fig);
    catch ME
        fprintf('error while generating summary statistics plots: %s\n', ME.message);
    end
end

%% XVII, Optimized Processing Functions

% automatically process all selected files(with a progress bar)
function processAllSelectedFilesno_2(app)
    % automatically process all selected files - progress-bar version
    
    if isempty(app.EventABFFiles) || isempty(app.EventFileSelection)
        uialert(app.UIFigure, 'no files to process! ', 'Warning', 'Icon', 'warning');
        return;
    end
    
    % get the selected files
    selected_files = app.EventABFFiles(app.EventFileSelection);
    
    if isempty(selected_files)
        uialert(app.UIFigure, 'please check the files to process in the file list! ', 'Warning', 'Icon', 'warning');
        return;
    end
    
    app.EventIsProcessing = true;
    total_files = length(selected_files);
    processed_count = 0;
    failed_count = 0;
    
    % create a progress bar
    h_wait = waitbar(0, sprintf('processing file 0/%d...', total_files), 'Name', 'batch processing progress');
    
    try
        for i = 1:total_files
            if ~app.EventIsProcessing  % check whether the user has stopped the process
                break;
            end
            
            file_path = selected_files{i};
            [~, filename, ~] = fileparts(file_path);
            
            % update the progress bar
            waitbar(i/total_files, h_wait, sprintf('processing file %d/%d: %s', i, total_files, filename));
            
            try
                % load file data
                [success, ~, ~] = loadCurrentFileno_2(app, file_path);
                if ~success
                    failed_count = failed_count + 1;
                    fprintf('file loading failed: %s\n', filename);
                    continue;
                end
                
                % preprocess the data
                success = preprocessCurrentDatano_2(app);
                if ~success
                    failed_count = failed_count + 1;
                    fprintf('data preprocessing failed: %s\n', filename);
                    continue;
                end
                
                % perform event detection
                app.EventCurrentEvents = performEventDetectionno_2(app, ...
                    app.EventCurrentFilteredData, app.EventCurrentBaseline, ...
                    app.EventCurrentTime, app.EventCurrentFS, app.EventParams, app.EventProcessMode);
                
                % ===== calculate the current file's SNR(batch processing)=====
snr_val = calculateSNRno_2(app, ...
    app.EventCurrentFilteredData, ...
    app.EventCurrentBaseline, ...
    app.EventCurrentEvents);

app.EventFileSNR(filename) = snr_val;
updateFileTableno_2(app);   % <<< refresh Folder_List2 table


                
                % ensure the event structure is complete
                if isempty(app.EventCurrentEvents) || ~isstruct(app.EventCurrentEvents)
                    app.EventCurrentEvents = initializeEmptyEventsno_2(app);
                end
                
                % ensure required fields exist
                if ~isfield(app.EventCurrentEvents, 'extremum_indices')
                    app.EventCurrentEvents.extremum_indices = [];
                end
                if ~isfield(app.EventCurrentEvents, 'amplitude')
                    app.EventCurrentEvents.amplitude = [];
                end
                
                % store results in the mapping table
                app.EventResultsMap(filename) = struct(...
                    'filename', filename, ...
                    'events', app.EventCurrentEvents, ...
                    'voltage', app.EventCurrentVoltage, ...
                    'params', app.EventParams, ...
                    'file_path', file_path);
                
                % store results in the array(backward compatibility)
                app.EventDetectionResults{end+1} = struct(...
                    'filename', filename, ...
                    'events', app.EventCurrentEvents, ...
                    'voltage', app.EventCurrentVoltage, ...
                    'params', app.EventParams);
                
                processed_count = processed_count + 1;
                
                num_events = length(app.EventCurrentEvents.amplitude);
                fprintf('file %s processing completed, detected %d events\n', filename, num_events);
                
            catch file_ME
                failed_count = failed_count + 1;
                fprintf('process file %s error occurred: %s\n', filename, file_ME.message);
                continue;
            end
        end
        
        close(h_wait);
        
        % if this is a new folder, add it to the processed folder list
        if ~any(strcmp(app.EventProcessedFolders, app.EventSelectedFolder))
            app.EventProcessedFolders{end+1} = app.EventSelectedFolder;
            updateVisualizationTableno_2(app);
        end
        
        % display the results from the last successfully processed file
        if processed_count > 0
            % update the display to show the last processed file
            last_file = selected_files{end};
            [~, last_filename, ~] = fileparts(last_file);
            if isKey(app.EventResultsMap, last_filename)
                result = app.EventResultsMap(last_filename);
                app.EventCurrentEvents = result.events;
                app.EventCurrentVoltage = result.voltage;
                
                % reload the last file for display
                [success, ~, ~] = loadCurrentFileno_2(app, last_file);
                if success
                    app.EventParams = result.params;
                    success = preprocessCurrentDatano_2(app);
                    if success
                        updateEventDetectionDisplayno_2(app);
                    end
                end
            end
        end
        
        app.EventIsProcessing = false;
        
        % display processing results
        mode_name = '';
        switch app.EventProcessMode
            case app.EventMODE_MANUAL
                mode_name = 'Manual';
            case app.EventMODE_LINEAR
                mode_name = 'Linear baseline + adaptive threshold';
            case app.EventMODE_GAUSSIAN
                mode_name = 'Gaussian line + adaptive threshold';
            case app.EventMODE_WINDOW
                mode_name = 'Dynamic baseline + Fixed threshold';
        end
        
        if failed_count == 0
            uialert(app.UIFigure, sprintf('batch processing completed! \n\nmode: %s\nprocessed successfully: %d files\nfailed: %d files\n\ndetection results for all files have been saved, \navailable in"Event Visualization"module', ...
                mode_name, processed_count, failed_count), 'processing completed', 'Icon', 'success');
        else
            uialert(app.UIFigure, sprintf('batch processing completed! \n\nmode: %s\nprocessed successfully: %d files\nfailed: %d files\n\nplease check the error messages in the Command Window', ...
                mode_name, processed_count, failed_count), 'processing completed', 'Icon', 'warning');
        end
        
    catch ME
        if ishandle(h_wait)
            close(h_wait);
        end
        app.EventIsProcessing = false;
        rethrow(ME);
    end
end

% process a single file
function processSingleFileno_2(app)
    % process a single file(original logic)
    
    app.EventIsProcessing = true;
    
    % display processing progress
    [~, filename, ~] = fileparts(app.EventCurrentFile);
    fprintf('start processing the file: %s, mode: %s\n', filename, app.EventProcessMode);
    
    % perform event detection - add error handling
    try
        app.EventCurrentEvents = performEventDetectionno_2(app, ...
            app.EventCurrentFilteredData, app.EventCurrentBaseline, ...
            app.EventCurrentTime, app.EventCurrentFS, app.EventParams, app.EventProcessMode);
        % ===== calculate the current file's SNR(single-file processing)=====
snr_val = calculateSNRno_2(app, ...
    app.EventCurrentFilteredData, ...
    app.EventCurrentBaseline, ...
    app.EventCurrentEvents);

[~, filename, ~] = fileparts(app.EventCurrentFile);
app.EventFileSNR(filename) = snr_val;
updateFileTableno_2(app);

    catch ME
        app.EventIsProcessing = false;
        uialert(app.UIFigure, sprintf('error during event detection: %s\n\npossible solutions: \n1. check data quality\n2. adjust parameter settings\n3. try another detection mode', ME.message), 'detection error');
        return;
    end
    
    % ensure the event structure is complete
    if isempty(app.EventCurrentEvents) || ~isstruct(app.EventCurrentEvents)
        app.EventCurrentEvents = initializeEmptyEventsno_2(app);
    end
    
    % ensure required fields exist
    if ~isfield(app.EventCurrentEvents, 'extremum_indices')
        app.EventCurrentEvents.extremum_indices = [];
    end
    if ~isfield(app.EventCurrentEvents, 'amplitude')
        app.EventCurrentEvents.amplitude = [];
    end
    
    % update the event detection display
    updateEventDetectionDisplayno_2(app);
    
    app.EventIsProcessing = false;
    app.EventIsPreviewMode = false;
    
    % store results in the mapping table
    app.EventResultsMap(filename) = struct(...
        'filename', filename, ...
        'events', app.EventCurrentEvents, ...
        'voltage', app.EventCurrentVoltage, ...
        'params', app.EventParams, ...
        'file_path', app.EventCurrentFile);
    
    % store results in the array(backward compatibility)
    app.EventDetectionResults{end+1} = struct(...
        'filename', filename, ...
        'events', app.EventCurrentEvents, ...
        'voltage', app.EventCurrentVoltage, ...
        'params', app.EventParams);
    
    % if this is a new folder, add it to the processed folder list
    if ~any(strcmp(app.EventProcessedFolders, app.EventSelectedFolder))
        app.EventProcessedFolders{end+1} = app.EventSelectedFolder;
        updateVisualizationTableno_2(app);
    end
    
    num_events = length(app.EventCurrentEvents.amplitude);
    mode_name = '';
    switch app.EventProcessMode
        case app.EventMODE_MANUAL
            mode_name = 'Manual';
        case app.EventMODE_LINEAR
            mode_name = 'Linear baseline + adaptive threshold';
        case app.EventMODE_GAUSSIAN
            mode_name = 'Gaussian line + adaptive threshold';
        case app.EventMODE_WINDOW
            mode_name = 'Dynamic baseline + Fixed threshold';
            if isfield(app.EventCurrentEvents, 'iterations')
                mode_name = sprintf('%s(%diterations)', mode_name, app.EventCurrentEvents.iterations);
            end
    end
    
    uialert(app.UIFigure, sprintf('parameter confirmation completed! \n\nfile: %s\nmode: %s\nnumber of detected events: %d\n\ndetection results are displayed in"Event Detection section"', ...
        filename, mode_name, num_events), 'detection completed', 'Icon', 'success');
end


%% XVIII, Auxiliary Display Functions


% update the raw data display on the specified axes
function updateOriginalDataDisplaySpecificno_2(app, target_axes)
    % update the raw data display on the specified axes
    if isempty(app.EventCurrentRawData) || isempty(app.EventCurrentTime)
        cla(target_axes);
        title(target_axes, 'Raw Current and Processed Data Plot');
        return;
    end
    
    % clear the old display
    cla(target_axes);
    hold(target_axes, 'on');
    
    % plot the original unprocessed current data
    plot(target_axes, app.EventCurrentTime, app.EventCurrentRawData, ...
        'Color', app.EventCOLOR_CURRENT, 'LineWidth', 1.2, 'DisplayName', 'Current');
    
    
    xlabel(target_axes, 'Time (s)');
    ylabel(target_axes, 'Current (nA)');
    title(target_axes, 'Current');
    grid(target_axes, 'on');
    legend(target_axes, 'show', 'Location', 'best');
    hold(target_axes, 'off');
end

% update the effect preview display on the specified axes
function updateEffectPreviewDisplayno_2(app, target_axes)
    % update the effect preview display on the specified axes
    if isempty(app.EventCurrentFilteredData)
        cla(target_axes);
        title(target_axes, 'Effect Preview');
        return;
    end
    
    % clear the old display
    cla(target_axes);
    hold(target_axes, 'on');
    
    % plot the filtered current
    plot(target_axes, app.EventCurrentTime, app.EventCurrentFilteredData, ...
        'Color', app.EventCOLOR_CURRENT, 'LineWidth', 1.2, 'DisplayName', 'filtered current');
    
    % plot the baseline
    if ~isempty(app.EventCurrentBaseline)
        plot(target_axes, app.EventCurrentTime, app.EventCurrentBaseline, ...
            '--', 'Color', app.EventCOLOR_BASELINE, 'LineWidth', 1.5, 'DisplayName', 'baseline');
    end
    
    % plot the threshold line
    if ~isempty(app.EventThresholdSequence)
        plot(target_axes, app.EventCurrentTime, app.EventThresholdSequence, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5, 'DisplayName', 'preview threshold line');
    end
    
    xlabel(target_axes, 'Time (s)');
    ylabel(target_axes, 'Current (nA)');
    title(target_axes, 'Effect Preview');
    grid(target_axes, 'on');
    legend(target_axes, 'show', 'Location', 'best');
    hold(target_axes, 'off');
end

% update the event detection display on the specified axes
function updateEventDetectionDisplaySpecificno_2(app, target_axes)
    % update the event detection display on the specified axes
    
    % check whether event data is valid
    if isempty(app.EventCurrentEvents) || ~isstruct(app.EventCurrentEvents) || ...
       ~isfield(app.EventCurrentEvents, 'amplitude') || isempty(app.EventCurrentEvents.amplitude)
        cla(target_axes);
        title(target_axes, 'event detection results');
        return;
    end
    
    % clear the old display
    cla(target_axes);
    hold(target_axes, 'on');
    
    % plot the filtered current - add length checks
    if ~isempty(app.EventCurrentFilteredData) && ~isempty(app.EventCurrentTime) && ...
       length(app.EventCurrentFilteredData) == length(app.EventCurrentTime)
        plot(target_axes, app.EventCurrentTime, app.EventCurrentFilteredData, ...
            'Color', app.EventCOLOR_CURRENT, 'LineWidth', 1);
    end
    
   % plot the baseline - add length checks
    if ~isempty(app.EventCurrentBaseline) && ~isempty(app.EventCurrentTime) && ...
       length(app.EventCurrentBaseline) == length(app.EventCurrentTime)
        plot(target_axes, app.EventCurrentTime, app.EventCurrentBaseline, ...
            '--', 'Color', app.EventCOLOR_BASELINE, 'LineWidth', 1.5);
    end
    
   % plot the threshold line - add length checks
    if ~isempty(app.EventThresholdSequence) && ~isempty(app.EventCurrentTime) && ...
       length(app.EventThresholdSequence) == length(app.EventCurrentTime)
        % draw when the threshold sequence matches the time-axis length
        plot(target_axes, app.EventCurrentTime, app.EventThresholdSequence, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5);
    elseif isfield(app.EventCurrentEvents, 'final_threshold') && ~isnan(app.EventCurrentEvents.final_threshold) && ...
           ~isempty(app.EventCurrentTime)
        % use a single threshold(automatically match the time-axis length, no additional checks required)
        plot(target_axes, app.EventCurrentTime, ...
            ones(size(app.EventCurrentTime)) * app.EventCurrentEvents.final_threshold, ...
            '--', 'Color', app.EventCOLOR_THRESHOLD, 'LineWidth', 1.5);
    elseif isfield(app.EventCurrentEvents, 'thresholds') && ~isempty(app.EventCurrentEvents.thresholds) && ...
           isfield(app.EventCurrentEvents, 'regions') && ~isempty(app.EventCurrentEvents.regions)
        % multi-region threshold plotting(each segment has only two points, no length check required)
        for i = 1:size(app.EventCurrentEvents.regions, 1)
            plot(target_axes, [app.EventCurrentEvents.regions(i, 1), app.EventCurrentEvents.regions(i, 2)], ...
                 [app.EventCurrentEvents.thresholds(i), app.EventCurrentEvents.thresholds(i)], ...
                 'r--', 'LineWidth', 1.5);
        end
    end
    
    % plot event extrema
    if isfield(app.EventCurrentEvents, 'extremum_indices') && ...
       ~isempty(app.EventCurrentEvents.extremum_indices) && ...
       ~isempty(app.EventCurrentTime) && ~isempty(app.EventCurrentFilteredData)
        
        % ensure indices are within the valid range
        valid_indices = app.EventCurrentEvents.extremum_indices;
        valid_indices = valid_indices(valid_indices > 0 & valid_indices <= length(app.EventCurrentFilteredData));
        
        if ~isempty(valid_indices)
            plot(target_axes, ...
                app.EventCurrentTime(valid_indices), ...
                app.EventCurrentFilteredData(valid_indices), ...
                'o', 'Color', app.EventCOLOR_EVENTS, 'MarkerSize', 6, 'MarkerFaceColor', app.EventCOLOR_EVENTS);
        end
    end
    
    xlabel(target_axes, 'Time (s)');
    ylabel(target_axes, 'Current (nA)');
    title(target_axes, sprintf('Event detection result (detected %d events)', length(app.EventCurrentEvents.amplitude)));
    grid(target_axes, 'on');
    hold(target_axes, 'off');
end
%%----------------------
function updatePreviewDisplaySafeno_2(app)
    % safe preview display update function, avoid jumping toMATLABinterface - fixed version
    
    try
        % ensure operation within theApp Designerenvironment
        if ~isvalid(app.Preview_of_effectUIAxes_2)
            fprintf('preview axes are invalid\n');
            return;
        end
        
        % clear the current axes
        cla(app.Preview_of_effectUIAxes_2);
        
        % check whether data exists
        if isempty(app.EventCurrentFilteredData) || isempty(app.EventCurrentTime)
            title(app.Preview_of_effectUIAxes_2, 'Effect Preview - no data');
            fprintf('preview data is empty\n');
            return;
        end
        
        % check data length consistency
        if length(app.EventCurrentFilteredData) ~= length(app.EventCurrentTime)
            title(app.Preview_of_effectUIAxes_2, 'Effect Preview - data length mismatch');
            fprintf('data length mismatch: current=%d, time=%d\n', ...
                length(app.EventCurrentFilteredData), length(app.EventCurrentTime));
            return;
        end
        
        fprintf('start updating the preview display, number of data points: %d\n', length(app.EventCurrentFilteredData));
        
        % plot the filtered data
        plot(app.Preview_of_effectUIAxes_2, app.EventCurrentTime, app.EventCurrentFilteredData, ...
            'b-', 'LineWidth', 1.2, 'DisplayName', 'filtered data');
        hold(app.Preview_of_effectUIAxes_2, 'on');
        
        legend_items = {'filtered data'};
        
        % plot the baseline(if present)
        if ~isempty(app.EventCurrentBaseline) && length(app.EventCurrentBaseline) == length(app.EventCurrentTime)
            plot(app.Preview_of_effectUIAxes_2, app.EventCurrentTime, app.EventCurrentBaseline, ...
                'k--', 'LineWidth', 1.5, 'DisplayName', 'baseline');
            legend_items{end+1} = 'baseline';
        elseif ~isempty(app.EventCurrentBaseline)
            fprintf('baseline data length mismatch: baseline=%d, time=%d\n', ...
                length(app.EventCurrentBaseline), length(app.EventCurrentTime));
        end
        
        % plot the threshold line
        if ~isempty(app.EventThresholdSequence) && length(app.EventThresholdSequence) == length(app.EventCurrentTime)
            plot(app.Preview_of_effectUIAxes_2, app.EventCurrentTime, app.EventThresholdSequence, ...
                'r-', 'LineWidth', 2, 'DisplayName', 'preview threshold');
            legend_items{end+1} = 'preview threshold';
        elseif ~isempty(app.EventThresholdSequence)
            fprintf('threshold data length mismatch: threshold=%d, time=%d\n', ...
                length(app.EventThresholdSequence), length(app.EventCurrentTime));
        end
        
        % set axes properties
        xlabel(app.Preview_of_effectUIAxes_2, 'Time (s)', 'FontSize', 10);
        ylabel(app.Preview_of_effectUIAxes_2, 'Current (nA)', 'FontSize', 10);
        title(app.Preview_of_effectUIAxes_2, 'Effect Preview', 'FontSize', 12);
        grid(app.Preview_of_effectUIAxes_2, 'on');
        
        % add a legend
        if length(legend_items) > 1
            legend(app.Preview_of_effectUIAxes_2, legend_items, 'Location', 'best', 'FontSize', 9);
        end
        
        hold(app.Preview_of_effectUIAxes_2, 'off');
        
        % force a display refresh
        drawnow limitrate;
        
        fprintf('preview display updated successfully\n');
        
    catch ME
        fprintf('error while updating the preview display: %s\n', ME.message);
        fprintf('error location: %s, line number: %d\n', ME.stack(1).name, ME.stack(1).line);
        
        % display the error message on the axes
        try
            cla(app.Preview_of_effectUIAxes_2);
            text(app.Preview_of_effectUIAxes_2, 0.5, 0.5, sprintf('preview display error\n%s', ME.message), ...
                'Units', 'normalized', 'HorizontalAlignment', 'center', ...
                'VerticalAlignment', 'middle', 'FontSize', 10);
            title(app.Preview_of_effectUIAxes_2, 'preview display error');
        catch
            % if even displaying the error fails, output to the Command Window only
            fprintf('unable to display the error message on the axes\n');
        end
    end
end

%% XIX, Per-File Processing Functions

% process the current file and preview the next file
function processCurrentFileAndShowNextno_2(app)
    % process the current file and preview the next file
    try
        % process the current file
        processSingleFileno_2(app);
        
        % display processing results
        if ~isempty(app.EventCurrentEvents)
            updateEventDetectionDisplaySpecificno_2(app, app.Overall_Inspection_ChartUIAxe);
        end
        
        % get information about the file currently being processed
        [~, current_filename, ~] = fileparts(app.EventCurrentFile);
        num_events = 0;
        if ~isempty(app.EventCurrentEvents) && isfield(app.EventCurrentEvents, 'amplitude')
            num_events = length(app.EventCurrentEvents.amplitude);
        end
        
        fprintf('file %s processing completed, detected %d events\n', current_filename, num_events);
        
        % find the next file that needs processing
        next_file = findNextFileToProcessno_2(app);
        
        if ~isempty(next_file)
            % there is a next file, automatic preview
            showNextFilePreviewno_2(app, next_file);
        else
            % no more files, processing completed
            finishSequentialProcessingno_2(app);
        end
        
    catch ME
        uialert(app.UIFigure, sprintf('error while processing the file: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
end

% find the next file that needs processing
function next_file = findNextFileToProcessno_2(app)
    % find the next file that needs processing
    next_file = '';
    
    try
        % get all selected files
        selected_files = app.EventABFFiles(app.EventFileSelection);
        
        if isempty(selected_files)
            return;
        end
        
        % find the current file's position in the selected list
        current_index = 0;
        for i = 1:length(selected_files)
            if strcmp(selected_files{i}, app.EventCurrentFile)
                current_index = i;
                break;
            end
        end
        
        % check whether there is a next file
        if current_index > 0 && current_index < length(selected_files)
            next_file = selected_files{current_index + 1};
        end
        
    catch ME
        fprintf('error while finding the next file: %s\n', ME.message);
    end
end

% display the preview of the next file
function showNextFilePreviewno_2(app, next_file)
    % display the preview of the next file
    try
        [~, filename, ~] = fileparts(next_file);
        
        fprintf('automatically preview the next file: %s\n', filename);
        
        % temporarily save the current settings
        old_current_file = app.EventCurrentFile;
        old_voltage = app.EventCurrentVoltage;
        
        try
            % set as the next file
            app.EventCurrentFile = next_file;
            
            % load file data
            [success, current_raw, dt_ms] = loadCurrentFileno_2(app, next_file);
            if ~success
                uialert(app.UIFigure, sprintf('unable to load the file: %s\n\nthis file will be skipped', filename), 'Warning');
                % recursively find the next file after the next one
                next_next_file = findNextFileToProcessno_2(app);
                if ~isempty(next_next_file)
                    showNextFilePreviewno_2(app, next_next_file);
                else
                    finishSequentialProcessingno_2(app);
                end
                return;
            end
            
            % preprocess using the current parameters
            success = preprocessCurrentDatano_2(app);
            if ~success
                uialert(app.UIFigure, sprintf('file %s data preprocessing failed\n\nthis file will be skipped', filename), 'Warning');
                % recursively find the next file after the next one
                next_next_file = findNextFileToProcessno_2(app);
                if ~isempty(next_next_file)
                    showNextFilePreviewno_2(app, next_next_file);
                else
                    finishSequentialProcessingno_2(app);
                end
                return;
            end
            
            % calculate preview thresholds
            calculatePreviewThresholdno_2(app);
            
            updatePreviewDisplaySafeno_2(app);
            
            % set the preview mode flag
            app.EventIsPreviewMode = true;
            
            % get the mode name
            mode_name = getDetectionModeNameno_2(app);
            
            % calculate processing progress
            selected_files = app.EventABFFiles(app.EventFileSelection);
            current_index = 0;
            for i = 1:length(selected_files)
                if strcmp(selected_files{i}, next_file)
                    current_index = i;
                    break;
                end
            end
            
            % prompt the user about the next file
            uialert(app.UIFigure, sprintf('automatically preview the next file! \n\nprogress: %d/%d\nfile: %s\nmode: %s\nvoltage: %d mV\n\npreview results are displayed in the Effect Preview area\n\nyou can: \n1. click directly"Confirm Parameters"use the current settings\n2. after adjusting the parameters, click"Effect Preview"preview again\n3. then click"Confirm Parameters"process this file', ...
                current_index, length(selected_files), filename, mode_name, app.EventCurrentVoltage), ...
                'automatically preview the next file', 'Icon', 'info');
            
        catch preview_ME
            % restore the original settings
            app.EventCurrentFile = old_current_file;
            app.EventCurrentVoltage = old_voltage;
            rethrow(preview_ME);
        end
        
    catch ME
        uialert(app.UIFigure, sprintf('error while displaying the next file preview: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
end

% finish per-file processing
function finishSequentialProcessingno_2(app)
    % finish per-file processing
    app.EventIsPreviewMode = false;
    
    % clear the Effect Preview display
    cla(app.Preview_of_effectUIAxes_2);
    title(app.Preview_of_effectUIAxes_2, 'Effect Preview');
    
    % statistics of processing results
    processed_count = 0;
    if ~isempty(app.EventResultsMap)
        processed_count = app.EventResultsMap.Count;
    end
    
    uialert(app.UIFigure, sprintf('per-file processing completed! \n\nprocessed in total: %d files\n\nall processing results have been saved\navailable in"Event Visualization"view the results in the module', ...
        processed_count), 'processing completed', 'Icon', 'success');
    
    fprintf('per-file processing mode completed: processed a total of %d files\n', processed_count);
end


%% XX, Detection Mode Management Functions

% calculate preview thresholds

function calculatePreviewThresholdno_2(app)
    % calculate preview thresholds - fixed version
    
    try
        app.EventThresholdSequence = [];
        
        % check required data
        if isempty(app.EventCurrentFilteredData) || isempty(app.EventCurrentBaseline) || isempty(app.EventCurrentTime)
            fprintf('preview threshold calculation failed: missing required data\n');
            return;
        end
        
        fprintf('calculate preview thresholds, mode: %s\n', app.EventParams.process_mode);
        
        switch app.EventParams.process_mode
            case {app.EventMODE_LINEAR, app.EventMODE_GAUSSIAN}
                % calculate the adaptive threshold sequence for preview
                try
                    residual = app.EventCurrentFilteredData - app.EventCurrentBaseline;
                    win_sec = app.EventADAPTIVE_WINDOW_SEC;  % 0.5-second window
                    win_pts = round(win_sec * app.EventCurrentFS);
                    
                    % ensure the window size is reasonable
                    win_pts = max(5, min(win_pts, floor(length(residual)/4)));
                    
                    sigma_seq = movstd(residual, win_pts, 'omitnan');
                    mu_seq = movmean(app.EventCurrentBaseline, win_pts, 'omitnan');
                    
                    if app.EventParams.event_polarity == app.EventEVENT_POLARITY_DOWN
                        app.EventThresholdSequence = mu_seq - app.EventParams.sigma * sigma_seq;
                    else
                        app.EventThresholdSequence = mu_seq + app.EventParams.sigma * sigma_seq;
                    end
                    
                    fprintf('adaptive threshold calculation completed, number of data points: %d\n', length(app.EventThresholdSequence));
                    
                catch calc_ME
                    fprintf('adaptive threshold calculation failed: %s\n', calc_ME.message);
                    app.EventThresholdSequence = [];
                end
                
            case app.EventMODE_WINDOW
                % fixed-threshold preview
                try
                    pd = fitdist(app.EventCurrentFilteredData, 'Normal');
                    if app.EventParams.event_polarity == app.EventEVENT_POLARITY_DOWN
                        threshold_val = pd.mu - app.EventParams.sigma * pd.sigma;
                    else
                        threshold_val = pd.mu + app.EventParams.sigma * pd.sigma;
                    end
                    app.EventThresholdSequence = ones(size(app.EventCurrentFilteredData)) * threshold_val;
                    
                    fprintf('window mode preview: fixed threshold = %.3f (μ=%.3f, σ=%.3f)\n', ...
                            threshold_val, pd.mu, pd.sigma);
                            
                catch fit_ME
                    fprintf('fixed-threshold calculation failed: %s\n', fit_ME.message);
                    app.EventThresholdSequence = [];
                end
                
            case app.EventMODE_MANUAL
                % manual mode: simple global-threshold preview
                try
                    if all(app.EventCurrentBaseline == 0)
                        mu = 0;
                    else
                        mu = mean(app.EventCurrentBaseline);
                    end
                    sigma = std(app.EventCurrentFilteredData);
                    
                    if app.EventParams.event_polarity == app.EventEVENT_POLARITY_DOWN
                        threshold_val = mu - app.EventParams.sigma * sigma;
                    else
                        threshold_val = mu + app.EventParams.sigma * sigma;
                    end
                    app.EventThresholdSequence = ones(size(app.EventCurrentFilteredData)) * threshold_val;
                    
                    fprintf('manual mode preview: global threshold = %.3f (μ=%.3f, σ=%.3f)\n', ...
                            threshold_val, mu, sigma);
                            
                catch manual_ME
                    fprintf('manual-mode threshold calculation failed: %s\n', manual_ME.message);
                    app.EventThresholdSequence = [];
                end
                
            otherwise
                fprintf('unknown detection mode: %s\n', app.EventParams.process_mode);
                app.EventThresholdSequence = [];
        end
        
        % validate the threshold sequence
        if ~isempty(app.EventThresholdSequence)
            if length(app.EventThresholdSequence) ~= length(app.EventCurrentFilteredData)
                fprintf('Warning: threshold sequence length mismatch, reset to empty\n');
                app.EventThresholdSequence = [];
            elseif any(~isfinite(app.EventThresholdSequence))
                fprintf('Warning: threshold sequence contains invalid values, correct it\n');
                app.EventThresholdSequence(~isfinite(app.EventThresholdSequence)) = mean(app.EventCurrentFilteredData);
            end
        end
        
    catch ME
        fprintf('error while calculating preview thresholds: %s\n', ME.message);
        app.EventThresholdSequence = [];
    end
end

% get the detection mode name
function mode_name = getDetectionModeNameno_2(app)
    % get the detection mode name
    switch app.EventParams.process_mode
        case app.EventMODE_MANUAL
            mode_name = 'Manual';
        case app.EventMODE_LINEAR
            mode_name = 'Linear baseline + adaptive threshold';
        case app.EventMODE_GAUSSIAN
            mode_name = 'Gaussian line + adaptive threshold';
        case app.EventMODE_WINDOW
            mode_name = 'Dynamic baseline + Fixed threshold';
        otherwise
            mode_name = 'Unknown mode';
    end
end

% handle mutual-exclusion logic for detection mode selection
function updateDetectionModeSelectionno_2(app)
    % handle mutual-exclusion logic for detection mode selection
    try
        if app.EventModeSelectionLocked
            return; % avoid recursive calls
        end
        
        selected_nodes = app.Detection_mode.CheckedNodes;
        if isempty(selected_nodes)
            app.EventLastSelectedModes = {};
            return;
        end
        
        % get the text of the currently selected mode
        current_modes = {selected_nodes.Text};
        
        % check whether a new mode has been selected
        if isequal(sort(current_modes), sort(app.EventLastSelectedModes))
            return; % no changes, return directly
        end
        
        % identify newly added modes
        new_modes = setdiff(current_modes, app.EventLastSelectedModes);
        
        if isempty(new_modes)
            app.EventLastSelectedModes = current_modes;
            return;
        end
        
        % get the most recently selected mode
        latest_mode = new_modes{1};
        
        % lock the selection to avoid recursion
        app.EventModeSelectionLocked = true;
        
        try
            % implement mutual-exclusion logic
            if contains(latest_mode, 'Manual')
                % manual mode selected, allow combination with either linear or Gaussian mode
                processManualModeSelectionno_2(app, current_modes);
            elseif contains(latest_mode, 'Linear baseline + adaptive threshold')
                % linear mode selected
                processLinearModeSelectionno_2(app, current_modes);
            elseif contains(latest_mode, 'Gaussian line + adaptive threshold')
                % Gaussian mode selected
                processGaussianModeSelectionno_2(app, current_modes);
            elseif contains(latest_mode, 'Dynamic baseline + Fixed threshold')
                % window mode selected, cancel all other selections
                processWindowModeSelectionno_2(app);
            end
            
            % update the record
            selected_nodes_after = app.Detection_mode.CheckedNodes;
            app.EventLastSelectedModes = {selected_nodes_after.Text};
            
        catch ME
            app.EventModeSelectionLocked = false;
            rethrow(ME);
        end
        app.EventModeSelectionLocked = false;
        
    catch ME
        app.EventModeSelectionLocked = false;
        fprintf('error while updating detection mode selection: %s\n', ME.message);
    end
end

% handle manual mode selection logic
function processManualModeSelectionno_2(app, current_modes)
    % handle manual mode selection logic
    
    % manual mode can be combined with either linear or Gaussian mode, but cannot be combined with both at the same time
    has_linear = any(contains(current_modes, 'Linear baseline + adaptive threshold'));
    has_gaussian = any(contains(current_modes, 'Gaussian line + adaptive threshold'));
    has_window = any(contains(current_modes, 'Dynamic baseline + Fixed threshold'));
    
    if has_window
        % if window mode is selected, keep manual mode only
        clearAllDetectionModesno_2(app);
        setDetectionModeCheckedno_2(app, 'Manual');
        return;
    end
    
    if has_linear && has_gaussian
        % linear and Gaussian modes cannot be selected simultaneously, keep manual mode and whichever of the two was selected last
        last_selected = app.EventLastSelectedModes;
        if any(contains(last_selected, 'Linear baseline + adaptive threshold'))
            % linear mode was previously selected, Gaussian mode is now selected, cancel linear mode
            clearAllDetectionModesno_2(app);
            setDetectionModeCheckedno_2(app, 'Manual');
            setDetectionModeCheckedno_2(app, 'Gaussian line + adaptive threshold');
        else
            % Gaussian mode was previously selected, linear mode is now selected, cancel Gaussian mode
            clearAllDetectionModesno_2(app);
            setDetectionModeCheckedno_2(app, 'Manual');
            setDetectionModeCheckedno_2(app, 'Linear baseline + adaptive threshold');
        end
    end
    
    % ensure a baseline-method sub-option is selected for manual mode
    ensureManualModeSuboptionno_2(app);
end

% handle linear mode selection logic
function processLinearModeSelectionno_2(app, current_modes)
    % handle linear mode selection logic
    
    has_manual = any(contains(current_modes, 'Manual'));
    
    if has_manual
        % linear mode combined with manual mode, cancel other modes
        clearAllDetectionModesno_2(app);
        setDetectionModeCheckedno_2(app, 'Manual');
        setDetectionModeCheckedno_2(app, 'Linear baseline + adaptive threshold');
        ensureManualModeSuboptionno_2(app);
    else
        % select linear mode only, cancel all other modes
        clearAllDetectionModesno_2(app);
        setDetectionModeCheckedno_2(app, 'Linear baseline + adaptive threshold');
    end
end

% handle Gaussian mode selection logic
function processGaussianModeSelectionno_2(app, current_modes)
    % handle Gaussian mode selection logic
    
    has_manual = any(contains(current_modes, 'Manual'));
    
    if has_manual
        % Gaussian mode combined with manual mode, cancel other modes
        clearAllDetectionModesno_2(app);
        setDetectionModeCheckedno_2(app, 'Manual');
        setDetectionModeCheckedno_2(app, 'Gaussian line + adaptive threshold');
        ensureManualModeSuboptionno_2(app);
    else
        % select Gaussian mode only, cancel all other modes
        clearAllDetectionModesno_2(app);
        setDetectionModeCheckedno_2(app, 'Gaussian line + adaptive threshold');
    end
end

% handle window mode selection logic
function processWindowModeSelectionno_2(app)
    % handle window mode selection logic
    
    % window mode is mutually exclusive with other modes
    clearAllDetectionModesno_2(app);
    setDetectionModeCheckedno_2(app, 'Dynamic baseline + Fixed threshold');
end

% clear all detection mode selections
function clearAllDetectionModesno_2(app)
    % clear all detection mode selections
    app.Detection_mode.CheckedNodes = [];
end

% set the specified detection mode to the selected state
function setDetectionModeCheckedno_2(app, mode_text)
    % set the specified detection mode to the selected state
    try
        all_nodes = getAllTreeNodesno_2(app.Detection_mode);
        for i = 1:length(all_nodes)
            if contains(all_nodes(i).Text, mode_text)
                current_checked = app.Detection_mode.CheckedNodes;
                app.Detection_mode.CheckedNodes = [current_checked; all_nodes(i)];
                break;
            end
        end
    catch ME
        fprintf('error while setting the detection mode selection state: %s\n', ME.message);
    end
end

% ensure that a baseline-method sub-option is selected for manual mode
function ensureManualModeSuboptionno_2(app)
    % ensure that a baseline-method sub-option is selected for manual mode
    try
        all_nodes = getAllTreeNodesno_2(app.Detection_mode);
        
        % check whether a baseline method has already been selected
        current_checked = app.Detection_mode.CheckedNodes;
        has_baseline_option = false;
        
        for i = 1:length(current_checked)
            if contains(current_checked(i).Text, 'Linear fitting') || contains(current_checked(i).Text, 'Gaussian fitting')
                has_baseline_option = true;
                break;
            end
        end
        
        % if no baseline method has been selected, select the Gaussian baseline by default
        if ~has_baseline_option
            for i = 1:length(all_nodes)
                if contains(all_nodes(i).Text, 'Gaussian fitting')
                    app.Detection_mode.CheckedNodes = [current_checked; all_nodes(i)];
                    break;
                end
            end
        end
    catch ME
        fprintf('error while ensuring the manual mode sub-option: %s\n', ME.message);
    end
end


% get all nodes in the tree control
function all_nodes = getAllTreeNodesno_2(tree)
    % get all nodes in the tree control
    all_nodes = [];
    try
        if ~isempty(tree.Children)
            all_nodes = tree.Children;
            for i = 1:length(tree.Children)
                child_nodes = getAllChildNodesno_2(tree.Children(i));
                all_nodes = [all_nodes; child_nodes];
            end
        end
    catch ME
        fprintf('error while getting tree control nodes: %s\n', ME.message);
    end
end

% recursively get all children of a parent node
function child_nodes = getAllChildNodesno_2(parent_node)
    % recursively get all children of a parent node
    child_nodes = [];
    try
        if ~isempty(parent_node.Children)
            child_nodes = parent_node.Children;
            for i = 1:length(parent_node.Children)
                grandchild_nodes = getAllChildNodesno_2(parent_node.Children(i));
                child_nodes = [child_nodes; grandchild_nodes];
            end
        end
    catch ME
        fprintf('error while getting child nodes: %s\n', ME.message);
    end
end



%% XXII, Result Saving Functions(with a progress bar)

function saveTargetFormatEventMATno_2(app, all_events, save_folder, folder_name)
    % export event data in your specified format toMATfile
    
    fprintf('\n=== start exporting event data in the target formatMATfile ===\n');
    
    try
        % create the main data structure
        event_data = struct();
        
        % === event_data.info (Basic Information) ===
        event_data.info = struct();
        event_data.info.total_events = length(all_events.amplitude);
        event_data.info.export_time = datestr(now);
        event_data.info.source_folder = folder_name;
        event_data.info.matlab_version = version;
        event_data.info.app_version = 'Event Detection Tool v2.0';
        event_data.info.description = 'Nanopore Event Detection Data';
        
        fprintf('basic information created - total number of events: %d\n', event_data.info.total_events);
        
        % === event_data.events (Event Summary) ===
        event_data.events = struct();
        event_data.events.amplitude_nA = all_events.amplitude(:);
        event_data.events.Dwell_Time_ms = all_events.dwell_time(:);
        event_data.events.voltage_mV = all_events.voltage(:);
        event_data.events.event_count = length(all_events.amplitude);
        
        fprintf('event summary created - event count: %d\n', event_data.events.event_count);
        
        % === event_data.waveforms{i} (Waveform Data) ===
        fprintf('start extracting waveform data...\n');
        
        % initialize waveformcellarray
        event_data.waveforms = cell(event_data.info.total_events, 1);
        successful_extractions = 0;
        
        % check whether detailed waveform data is available
        if isfield(app.EventCurrentDisplayData, 'all_files_data') && ...
           isfield(app.EventCurrentDisplayData, 'event_file_mapping')
            
            all_files_data = app.EventCurrentDisplayData.all_files_data;
            event_file_mapping = app.EventCurrentDisplayData.event_file_mapping;
            file_list = app.EventCurrentDisplayData.file_list;
            
            % extract waveform data for each event
            for event_idx = 1:event_data.info.total_events
                if mod(event_idx, 50) == 0
                    fprintf('  progress: %d/%d\n', event_idx, event_data.info.total_events);
                end
                
                try
                    % determine which file this event belongs to
                    file_index = event_file_mapping(event_idx);
                    filename = file_list{file_index};
                    file_data = all_files_data(filename);
                    
                    % calculate the event index within this file
                    file_events_mask = event_file_mapping == file_index;
                    file_event_indices = find(file_events_mask);
                    event_position_in_file = find(file_event_indices == event_idx);
                    event_in_file_idx = event_position_in_file(1);
                    
                    % get the event data for this file
                    events = file_data.events;
                    current_data = file_data.current_data;
                    time_data = file_data.time_data;
                    baseline_data = file_data.baseline_data;
                    
                    % calculate the display window - keep consistent with the waveform display logic
                    event_duration = events.end_indices(event_in_file_idx) - events.start_indices(event_in_file_idx);
                    pre_points = round(0.6 * event_duration);
                    post_points = round(0.6 * event_duration);
                    
                    win_start = max(1, events.start_indices(event_in_file_idx) - pre_points);
                    win_end = min(length(current_data), events.end_indices(event_in_file_idx) + post_points);
                    
                    % === create the waveform data structure in your specified format ===
                    waveform = struct();
                    
                    % time series
                    waveform.time_s = time_data(win_start:win_end);
                    
                    % current series
                    waveform.current_nA = current_data(win_start:win_end);
                    
                    % baseline series
                    waveform.baseline_nA = baseline_data(win_start:win_end);
                    
                    % baseline-corrected current (current - baseline)
                    waveform.corrected_current_nA = waveform.current_nA - waveform.baseline_nA;
                    
                    % event key positions(positions relative to the start of the window)
                    waveform.event_start_pos = events.start_indices(event_in_file_idx) - win_start + 1;
                    waveform.event_end_pos = events.end_indices(event_in_file_idx) - win_start + 1;
                    waveform.peak_pos = events.extremum_indices(event_in_file_idx) - win_start + 1;
                    
                    % data quality check
                    if length(waveform.time_s) ~= length(waveform.current_nA) || ...
                       length(waveform.time_s) ~= length(waveform.baseline_nA) || ...
                       length(waveform.time_s) ~= length(waveform.corrected_current_nA)
                        error('waveform data lengths do not match');
                    end
                    
                    if waveform.event_start_pos < 1 || waveform.event_start_pos > length(waveform.time_s) || ...
                       waveform.event_end_pos < 1 || waveform.event_end_pos > length(waveform.time_s) || ...
                       waveform.peak_pos < 1 || waveform.peak_pos > length(waveform.time_s)
                        error('event key positions are out of range');
                    end
                    
                    % store waveform data
                    event_data.waveforms{event_idx} = waveform;
                    successful_extractions = successful_extractions + 1;
                    
                catch ME
                    % for failed events, create an empty structure
                    empty_waveform = struct();
                    empty_waveform.time_s = [];
                    empty_waveform.current_nA = [];
                    empty_waveform.baseline_nA = [];
                    empty_waveform.corrected_current_nA = [];
                    empty_waveform.event_start_pos = NaN;
                    empty_waveform.event_end_pos = NaN;
                    empty_waveform.peak_pos = NaN;
                    empty_waveform.error = sprintf('data extraction failed: %s', ME.message);
                    
                    event_data.waveforms{event_idx} = empty_waveform;
                    
                    if mod(event_idx, 10) == 0
                        fprintf('    event %d extraction failed: %s\n', event_idx, ME.message);
                    end
                end
            end
            
        else
            % if detailed waveform data is unavailable, create an empty structure
            fprintf('Warning: no waveform data available, create an empty structure\n');
            for i = 1:event_data.info.total_events
                empty_waveform = struct();
                empty_waveform.time_s = [];
                empty_waveform.current_nA = [];
                empty_waveform.baseline_nA = [];
                empty_waveform.corrected_current_nA = [];
                empty_waveform.event_start_pos = NaN;
                empty_waveform.event_end_pos = NaN;
                empty_waveform.peak_pos = NaN;
                
                event_data.waveforms{i} = empty_waveform;
            end
        end
        
        fprintf('waveform data extraction completed: success rate %.1f%% (%d/%d)\n', ...
            successful_extractions/event_data.info.total_events*100, successful_extractions, event_data.info.total_events);
        
        % saveMATfile
        mat_filename = sprintf('%s_events.mat', folder_name);
        mat_filepath = fullfile(save_folder, mat_filename);
        
        fprintf('saveMATfile: %s\n', mat_filename);
        save(mat_filepath, 'event_data', '-v7.3');
        
        % validate the file
        if exist(mat_filepath, 'file')
            file_info = dir(mat_filepath);
            fprintf('✓ MATfile saved successfully: %.1f MB\n', file_info.bytes / (1024^2));
            
            % simple data integrity check
            test_load = load(mat_filepath, 'event_data');
            if isfield(test_load, 'event_data') && ...
               isfield(test_load.event_data, 'info') && ...
               isfield(test_load.event_data, 'events') && ...
               isfield(test_load.event_data, 'waveforms')
                
                fprintf('✓ data integrity validation passed\n');
                fprintf('  - total number of events: %d\n', test_load.event_data.info.total_events);
                fprintf('  - Event Summary: %d events\n', test_load.event_data.events.event_count);
                fprintf('  - Waveform Data: %d itemscell\n', length(test_load.event_data.waveforms));
                
                % check the first valid waveform
                for i = 1:min(5, length(test_load.event_data.waveforms))
                    wf = test_load.event_data.waveforms{i};
                    if ~isfield(wf, 'error') && ~isempty(wf.time_s)
                        fprintf('  - No.%devent waveforms: %d data points\n', i, length(wf.time_s));
                        break;
                    end
                end
            end
        else
            error('file save failed');
        end
        
    catch ME
        fprintf('exportMATerror with the file: %s\n', ME.message);
        rethrow(ME);
    end
    
    fprintf('=== target formatMATfile export completed ===\n\n');
end

function saveVisualizationResultsWithProgressno_2(app, all_events, save_folder, save_waveforms)
    % save visualization results - fixed version: add the dwell-time distribution fit plot, Excelexport and marginal histograms
    
    if save_waveforms
        h_wait = waitbar(0, 'saving all charts, data file, Exceltable, marginal histograms and waveform plots...', 'Name', 'saving progress');
        total_steps = 10; % from9change to10
    else
        h_wait = waitbar(0, 'saving charts, data file, Exceltable and marginal histograms(skip waveform plots)...', 'Name', 'saving progress');
        total_steps = 9;  % from8change to9
    end
    
    try
        current_step = 0;
        [~, folder_name] = fileparts(app.EventCurrentDisplayFolder);
        
        fprintf('start saving event visualization results to: %s\n', save_folder);
        
        % 1. scatter plot
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate a scatter plot...');
        generateScatterPlotno_2(app, all_events, save_folder);
        
        % 2. amplitude histogram(simplified version)
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate the amplitude histogram...');
        generateSimpleHistogramno_2(app, all_events.amplitude, 'amplitude', 'nA', [0.8, 0.2, 0.2], save_folder, 'amplitude_histogram.png');
        
        % 3. dwell-time histogram(simplified version)
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate the dwell-time histogram...');
        generateSimpleHistogramno_2(app, all_events.dwell_time, 'dwell time', 'ms', [0.2, 0.6, 0.8], save_folder, 'dwell_time_histogram.png');
        
        % 4. amplitude distribution fit plot(with a normal distribution fit)
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate the amplitude distribution fit plot...');
        generateDistributionWithFitno_2(app, all_events.amplitude, 'amplitude', 'nA', [0.8, 0.2, 0.2], save_folder, 'amplitude_distribution_with_fit.png');
        
        % 5. dwell-time distribution fit plot(with a normal distribution fit)
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate the dwell-time distribution fit plot...');
        generateDistributionWithFitno_2(app, all_events.dwell_time, 'dwell time', 'ms', [0.2, 0.6, 0.8], save_folder, 'dwell_time_distribution_with_fit.png');
        
        % 6. summary statistics plot
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate summary statistics plots...');
        generateSummaryPlotno_2(app, all_events, save_folder, folder_name);
        
        % 7. saveMATfile
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'export event dataMATfile...');
        saveTargetFormatEventMATno_2(app, all_events, save_folder, folder_name);
        
        % 8. exportExceltable
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'exportExcelevent data table...');
        saveEventDataToExcelno_2(app, all_events, save_folder, folder_name);
        
        % 9. [additional step]save marginal histograms
        current_step = current_step + 1;
        waitbar(current_step/total_steps, h_wait, 'generate marginal histograms...');
        saveMarginalHistogramno_2(app, all_events, save_folder);
        
        % 10. conditional save: waveform plot
        if save_waveforms
            current_step = current_step + 1;
            waitbar(current_step/total_steps, h_wait, 'generate and save all waveform plot pages...');
            generateAndSaveAllWaveformPagesno_2(app, all_events, save_folder);
        end
        
        % completed
        waitbar(1.0, h_wait, 'completed! ');
        pause(0.5);
        close(h_wait);
        
        % display success information
        showSaveSuccessMessageWithExcelno_2(app, save_folder, folder_name, all_events, save_waveforms);
        
    catch save_ME
        if ishandle(h_wait)
            close(h_wait);
        end
        rethrow(save_ME);
    end
end

function showSaveSuccessMessageno_2(app, save_folder, folder_name, all_events, save_waveforms)
    % display save-success information
    
    total_events = length(all_events.amplitude);
    unique_voltages = unique(all_events.voltage);
    voltage_list = sprintf('%dmV ', unique_voltages);
    
    if save_waveforms
        success_msg = sprintf(['saving completed! \n\n', ...
                              'save location: %s\n', ...
                              'data source: %s\n', ...
                              'total number of events: %d\n', ...
                              'voltage range: %s\n\n', ...
                              'saved files: \n', ...
                              '• statistical charts: 5items (.png)\n', ...
                              '• event data: %s_events.mat\n', ...
                              '• waveform plot pages: saved\n\n', ...
                              'MATfiles used: \n', ...
                              'load(''%s_events.mat'')\n', ...
                              'event_data.waveforms{1} % No.1waveforms for events'], ...
                            save_folder, folder_name, total_events, voltage_list, ...
                            folder_name, folder_name);
    else
        success_msg = sprintf(['saving completed! \n\n', ...
                              'save location: %s\n', ...
                              'data source: %s\n', ...
                              'total number of events: %d\n', ...
                              'voltage range: %s\n\n', ...
                              'saved files: \n', ...
                              '• statistical charts: 5items (.png)\n', ...
                              '• event data: %s_events.mat\n', ...
                              '(waveform plot saving was skipped)\n\n', ...
                              'MATfiles used: \n', ...
                              'load(''%s_events.mat'')\n', ...
                              'event_data.waveforms{1} % No.1waveforms for events'], ...
                            save_folder, folder_name, total_events, voltage_list, ...
                            folder_name, folder_name);
    end
    
    uialert(app.UIFigure, success_msg, 'Save complete', 'Icon', 'success');
end



%% redundant function
function copyAllWaveformPagesno_2(app, save_folder)
    % copy all generated waveform plot pages to the save folder
    
    try
        if ~isfield(app.EventCurrentDisplayData, 'file_events') || ...
           isempty(app.EventCurrentDisplayData.file_events) || ...
           ~isfield(app.EventCurrentDisplayData.file_events, 'filename')
            fprintf('no detailed waveform data, skip copying waveform plots\n');
            return;
        end
        
        filename = app.EventCurrentDisplayData.file_events.filename;
        source_folder = app.EventCurrentDisplayFolder;
        
        % calculate the total number of pages
        total_events = length(app.EventCurrentDisplayData.amplitude);
        total_pages = ceil(total_events / 20);
        
        fprintf('copy waveform plot pages: of %d page\n', total_pages);
        
        if total_pages == 1
            % only one page
            source_file = fullfile(source_folder, [filename '_waveforms.png']);
            target_file = fullfile(save_folder, 'waveforms.png');
            
            if exist(source_file, 'file')
                copyfile(source_file, target_file);
                fprintf('waveform plot copied: waveforms.png\n');
            end
        else
            % multiple waveform plot pages
            for page = 1:total_pages
                source_file = fullfile(source_folder, [filename sprintf('_waveforms_page_%d.png', page)]);
                target_file = fullfile(save_folder, sprintf('waveforms_page_%d.png', page));
                
                if exist(source_file, 'file')
                    copyfile(source_file, target_file);
                    fprintf('waveform plot page%dpages copied: waveforms_page_%d.png\n', page, page);
                end
            end
        end
        
    catch ME
        fprintf('error while copying waveform plots: %s\n', ME.message);
    end
end

%% XXIII, ExcelExport Functions

function saveEventDataToExcelno_2(app, all_events, save_folder, folder_name)
    % export event data toExceltable - fixtablemerge error
    
    fprintf('\n=== start exportingExcelevent data table ===\n');
    
    try
        % create a data table
        event_count = length(all_events.amplitude);
        
        if event_count == 0
            fprintf('Warning: no event data available for export\n');
            return;
        end
        
        % prepare the data - use standardized column names
        event_ids = (1:event_count)';
        amplitudes = all_events.amplitude(:);
        dwell_times = all_events.dwell_time(:);
        voltages = all_events.voltage(:);
        
        % create the main data table - preserve the original data types
        data_table = table(event_ids, amplitudes, dwell_times, voltages, ...
            'VariableNames', {'Event_ID', 'Amplitude_nA', 'Dwell_Time_ms', 'Voltage_mV'});
        
        % generateExcelfilename
        excel_filename = sprintf('%s_events_data.xlsx', folder_name);
        excel_filepath = fullfile(save_folder, excel_filename);
        
        % first worksheet: raw event data
        fprintf('saveExcelfile: %s\n', excel_filename);
        writetable(data_table, excel_filepath, 'Sheet', 'Event_Data', 'WriteMode', 'overwrite');
        
        % second worksheet: statistical information
        try
            stat_data = {
                'Statistic', 'Amplitude_nA', 'Dwell_Time_ms', 'Voltage_mV';
                'Mean', sprintf('%.6f', mean(amplitudes)), sprintf('%.6f', mean(dwell_times)), sprintf('%.6f', mean(voltages));
                'Std_Dev', sprintf('%.6f', std(amplitudes)), sprintf('%.6f', std(dwell_times)), sprintf('%.6f', std(voltages));
                'Min_Value', sprintf('%.6f', min(amplitudes)), sprintf('%.6f', min(dwell_times)), sprintf('%.6f', min(voltages));
                'Max_Value', sprintf('%.6f', max(amplitudes)), sprintf('%.6f', max(dwell_times)), sprintf('%.6f', max(voltages));
                'Median', sprintf('%.6f', median(amplitudes)), sprintf('%.6f', median(dwell_times)), sprintf('%.6f', median(voltages));
                'Range', sprintf('%.6f', range(amplitudes)), sprintf('%.6f', range(dwell_times)), sprintf('%.6f', range(voltages));
                'Q25', sprintf('%.6f', quantile(amplitudes, 0.25)), sprintf('%.6f', quantile(dwell_times, 0.25)), sprintf('%.6f', quantile(voltages, 0.25));
                'Q75', sprintf('%.6f', quantile(amplitudes, 0.75)), sprintf('%.6f', quantile(dwell_times, 0.75)), sprintf('%.6f', quantile(voltages, 0.75))
            };
            
            stats_table = cell2table(stat_data(2:end, :), 'VariableNames', stat_data(1, :));
            writetable(stats_table, excel_filepath, 'Sheet', 'Statistics', 'WriteMode', 'append');
            fprintf('  - statistics added toStatisticsworksheet\n');
        catch stats_ME
            fprintf('error while adding statistics: %s\n', stats_ME.message);
        end
        
        % third worksheet: statistics grouped by voltage
        try
            unique_voltages = unique(voltages);
            if length(unique_voltages) > 1
                voltage_stats_data = {
                    'Voltage_mV', 'Event_Count', 'Mean_Amplitude_nA', 'Mean_Dwell_Time_ms', ...
                    'Std_Amplitude_nA', 'Std_Dwell_Time_ms', 'Min_Amplitude_nA', 'Max_Amplitude_nA', ...
                    'Min_Dwell_Time_ms', 'Max_Dwell_Time_ms'
                };
                
                for v = 1:length(unique_voltages)
                    voltage = unique_voltages(v);
                    mask = voltages == voltage;
                    
                    voltage_stats_data{v+1, 1} = sprintf('%.1f', voltage);
                    voltage_stats_data{v+1, 2} = sprintf('%d', sum(mask));
                    voltage_stats_data{v+1, 3} = sprintf('%.6f', mean(amplitudes(mask)));
                    voltage_stats_data{v+1, 4} = sprintf('%.6f', mean(dwell_times(mask)));
                    voltage_stats_data{v+1, 5} = sprintf('%.6f', std(amplitudes(mask)));
                    voltage_stats_data{v+1, 6} = sprintf('%.6f', std(dwell_times(mask)));
                    voltage_stats_data{v+1, 7} = sprintf('%.6f', min(amplitudes(mask)));
                    voltage_stats_data{v+1, 8} = sprintf('%.6f', max(amplitudes(mask)));
                    voltage_stats_data{v+1, 9} = sprintf('%.6f', min(dwell_times(mask)));
                    voltage_stats_data{v+1, 10} = sprintf('%.6f', max(dwell_times(mask)));
                end
                
                voltage_stats_table = cell2table(voltage_stats_data(2:end, :), ...
                    'VariableNames', voltage_stats_data(1, :));
                
                writetable(voltage_stats_table, excel_filepath, 'Sheet', 'Voltage_Statistics', 'WriteMode', 'append');
                fprintf('  - voltage-grouped statistics added toVoltage_Statisticsworksheet\n');
            end
        catch group_ME
            fprintf('error while adding grouped statistics: %s\n', group_ME.message);
        end
        
        % fourth worksheet: metadata information
        try
            metadata_data = {
                'Parameter', 'Value';
                'Total_Events', sprintf('%d', event_count);
                'Export_Date', datestr(now);
                'Source_Folder', folder_name;
                'Column_Names', strjoin(data_table.Properties.VariableNames, ';');
                'Data_Description', 'Nanopore translocation events analysis results';
                'MATLAB_Version', version;
                'App_Version', 'Event Detection Tool v2.0';
                'File_Format', 'Excel (.xlsx)';
                'Sheets_Included', 'Event_Data, Statistics, Voltage_Statistics, Metadata'
            };
            
            metadata_table = cell2table(metadata_data(2:end, :), ...
                'VariableNames', metadata_data(1, :));
            
            writetable(metadata_table, excel_filepath, 'Sheet', 'Metadata', 'WriteMode', 'append');
            fprintf('  - metadata information added toMetadataworksheet\n');
        catch meta_ME
            fprintf('error while adding metadata: %s\n', meta_ME.message);
        end
        
        % validate the file
        if exist(excel_filepath, 'file')
            file_info = dir(excel_filepath);
            fprintf('✓ Excelfile saved successfully: %.1f KB\n', file_info.bytes / 1024);
            fprintf('  - primary data: %d row event data\n', event_count);
            fprintf('  - column names: %s\n', strjoin(data_table.Properties.VariableNames, ', '));
            fprintf('  - worksheet: Event_Data, Statistics, Voltage_Statistics, Metadata\n');
            
            % display data preview
            fprintf('  - data preview:\n');
            fprintf('    amplitude range: %.3f - %.3f nA\n', min(amplitudes), max(amplitudes));
            fprintf('    time range: %.1f - %.1f ms\n', min(dwell_times), max(dwell_times));
            fprintf('    voltage range: %.1f - %.1f mV\n', min(voltages), max(voltages));
        else
            error('Excelfile save failed');
        end
        
    catch ME
        fprintf('exportExcelerror with the file: %s\n', ME.message);
        rethrow(ME);
    end
    
    fprintf('=== Excelevent data table export completed ===\n\n');
end

function showSaveSuccessMessageWithExcelno_2(app, save_folder, folder_name, all_events, save_waveforms)
    % display save-success information(includingExcelfile and marginal histograms)
    
    total_events = length(all_events.amplitude);
    unique_voltages = unique(all_events.voltage);
    voltage_list = sprintf('%dmV ', unique_voltages);
    
    if save_waveforms
        success_msg = sprintf(['saving completed! \n\n', ...
                              'save location: %s\n', ...
                              'data source: %s\n', ...
                              'total number of events: %d\n', ...
                              'voltage range: %s\n\n', ...
                              'saved files: \n', ...
                              '• statistical charts: 6items (.png)\n', ...
                              '• marginal histograms: 1items (.png)\n', ...
                              '• event data: %s_events.mat\n', ...
                              '• Exceltable: %s_events_data.xlsx\n', ...
                              '• waveform plot pages: saved\n\n', ...
                              'files used: \n', ...
                              'Excel: open directly to view event data\n', ...
                              'MAT: load(''%s_events.mat'')'], ...
                            save_folder, folder_name, total_events, voltage_list, ...
                            folder_name, folder_name, folder_name);
    else
        success_msg = sprintf(['saving completed! \n\n', ...
                              'save location: %s\n', ...
                              'data source: %s\n', ...
                              'total number of events: %d\n', ...
                              'voltage range: %s\n\n', ...
                              'saved files: \n', ...
                              '• statistical charts: 6items (.png)\n', ...
                              '• marginal histograms: 1items (.png)\n', ...
                              '• event data: %s_events.mat\n', ...
                              '• Exceltable: %s_events_data.xlsx\n', ...
                              '(waveform plot saving was skipped)\n\n', ...
                              'files used: \n', ...
                              'Excel: open directly to view event data\n', ...
                              'MAT: load(''%s_events.mat'')'], ...
                            save_folder, folder_name, total_events, voltage_list, ...
                            folder_name, folder_name, folder_name);
    end
    
    uialert(app.UIFigure, success_msg, 'Save complete', 'Icon', 'success');
end

%% XXIV, ExcelRead and Validation Functions

function [success, event_data] = loadEventDataFromExcelno_2(app, excel_filepath)
    % fromExcelload event data from a file - use intelligent header recognition
    
    fprintf('\n=== start loading fromExcelevent data ===\n');
    success = false;
    event_data = struct();
    
    try
        % check whether the file exists
        if ~exist(excel_filepath, 'file')
            error('Excelfile does not exist: %s', excel_filepath);
        end
        
        % readExcelfile
        fprintf('readExcelfile: %s\n', excel_filepath);
        raw_data = readtable(excel_filepath, 'Sheet', 'Event_Data');
        
        % filter out statistics rows(find rows containing"=== STATISTICS ==="rows)
        stats_start = find(contains(string(raw_data{:, 1}), '=== STATISTICS ===', 'IgnoreCase', true));
        if ~isempty(stats_start)
            event_data_only = raw_data(1:stats_start-1, :);
            fprintf('filter statistics, retain %d row event data\n', height(event_data_only));
        else
            event_data_only = raw_data;
        end
        
        % ---------- intelligent header recognition ----------
        column_names = event_data_only.Properties.VariableNames;
        fprintf('detected column names: %s\n', strjoin(column_names, ', '));
        
        % define the pattern array
        ampPat = {'Amplitude_nA','Amplitude_pA','Current_nA','Current_pA', ...
                  'Blockade_nA','Blockade_pA','DeltaI_nA','DeltaI_pA', ...
                  'Amplitude','Current','I','Blockade','DeltaI'};
        timPat = {'Dwell_Time_ms','Dwell_Time_ms','BlockingTime_ms','BlockingTime_ms', ...
                  'Time_ms','Time_ms','Duration_ms','Duration_ms','Tau_ms','Tau_ms', ...
                  'DwellTime','BlockingTime','Time','Duration','Tau_ms'};
        volPat = {'Voltage_mV','Voltage_V','Bias_mV','Bias_V', ...
                  'Voltage','Bias','V','mV'};
        
        % find matching columns
        amplitude_col = intersect(column_names, ampPat, 'stable');
        time_col = intersect(column_names, timPat, 'stable');
        voltage_col = intersect(column_names, volPat, 'stable');
        
        % validate required columns
        if isempty(amplitude_col) || isempty(time_col)
            error('amplitude column not found(%s)or time column(%s), please checkExcelheader', ...
                  strjoin(ampPat, ','), strjoin(timPat, ','));
        end
        
        % select the first matching column
        amplitude_col = amplitude_col{1};
        time_col = time_col{1};
        if ~isempty(voltage_col)
            voltage_col = voltage_col{1};
        else
            voltage_col = '';
        end
        
        fprintf('recognized column mapping:\n');
        fprintf('  - amplitude column: %s\n', amplitude_col);
        fprintf('  - time column: %s\n', time_col);
        if ~isempty(voltage_col)
            fprintf('  - voltage column: %s\n', voltage_col);
        else
            fprintf('  - voltage column: not found, will use the default value\n');
        end
        
        % extract data
        amplitudes = event_data_only.(amplitude_col);
        dwell_times = event_data_only.(time_col);
        
        if ~isempty(voltage_col)
            voltages = event_data_only.(voltage_col);
        else
            voltages = zeros(size(amplitudes)); % default voltage
        end
        
        % data validation and cleanup
        valid_mask = ~isnan(amplitudes) & ~isnan(dwell_times) & ...
                     isfinite(amplitudes) & isfinite(dwell_times) & ...
                     amplitudes > 0 & dwell_times > 0;
        
        fprintf('data validation: %d/%d row data is valid\n', sum(valid_mask), length(valid_mask));
        
        if sum(valid_mask) == 0
            error('no valid event data');
        end
        
        % assemble the final data structure
        event_data.amplitude = amplitudes(valid_mask);
        event_data.dwell_time = dwell_times(valid_mask);
        event_data.voltage = voltages(valid_mask);
        event_data.total_events = sum(valid_mask);
        event_data.source_file = excel_filepath;
        event_data.column_mapping = struct('amplitude', amplitude_col, ...
                                          'time', time_col, ...
                                          'voltage', voltage_col);
        
        % calculate basic statistics
        event_data.statistics = struct();
        event_data.statistics.mean_amplitude = mean(event_data.amplitude);
        event_data.statistics.mean_dwell_time = mean(event_data.dwell_time);
        event_data.statistics.std_amplitude = std(event_data.amplitude);
        event_data.statistics.std_dwell_time = std(event_data.dwell_time);
        event_data.statistics.min_amplitude = min(event_data.amplitude);
        event_data.statistics.max_amplitude = max(event_data.amplitude);
        event_data.statistics.min_dwell_time = min(event_data.dwell_time);
        event_data.statistics.max_dwell_time = max(event_data.dwell_time);
        
        success = true;
        
        fprintf('✓ Exceldata loaded successfully:\n');
        fprintf('  - number of valid events: %d\n', event_data.total_events);
        fprintf('  - amplitude range: %.3f - %.3f nA\n', event_data.statistics.min_amplitude, event_data.statistics.max_amplitude);
        fprintf('  - time range: %.1f - %.1f ms\n', event_data.statistics.min_dwell_time, event_data.statistics.max_dwell_time);
        
    catch ME
        fprintf('fromExcelerror while loading data: %s\n', ME.message);
        success = false;
        event_data = struct();
    end
    
    fprintf('=== Exceldata loading completed ===\n\n');
end

function validateExcelColumnsno_2(app, excel_filepath)
    % validationExcelfile column structure
    
    try
        % read the first row to check column names
        opts = detectImportOptions(excel_filepath);
        fprintf('Excelfile column information:\n');
        for i = 1:length(opts.VariableNames)
            fprintf('  column %d: %s (%s)\n', i, opts.VariableNames{i}, string(opts.VariableTypes{i}));
        end
        
        % check whether it matches the standard pattern
        ampPat = {'Amplitude_nA','Amplitude_pA','Current_nA','Current_pA', ...
                  'Blockade_nA','Blockade_pA','DeltaI_nA','DeltaI_pA', ...
                  'Amplitude','Current','I','Blockade','DeltaI'};
        timPat = {'Dwell_Time_ms','Dwell_Time_ms','BlockingTime_ms','BlockingTime_ms', ...
                  'Time_ms','Time_ms','Duration_ms','Duration_ms','Tau_ms','Tau_ms', ...
                  'DwellTime','BlockingTime','Time','Duration','Tau'};
        
        found_amp = intersect(opts.VariableNames, ampPat);
        found_tim = intersect(opts.VariableNames, timPat);
        
        fprintf('pattern matching result:\n');
        fprintf('  - amplitude column match: %s\n', strjoin(found_amp, ', '));
        fprintf('  - time column match: %s\n', strjoin(found_tim, ', '));
        
        if isempty(found_amp)
            fprintf('  ⚠ Warning: standard amplitude column name not found\n');
        end
        if isempty(found_tim)
            fprintf('  ⚠ Warning: standard time column name not found\n');
        end
        
    catch ME
        fprintf('validationExcelerror with the column structure: %s\n', ME.message);
    end
end

%% XXV, Marginal Histogram Generation Function

function plotMarginalHistogramno_2(app, targetFig, all_events)
    % draw marginal histograms(scatter plot+top histogram+right-side histogram), additionalR²calculate (all normal distributions)
    try
        amps = all_events.amplitude;
        dTimes = all_events.dwell_time;
        
        % get the system-configured bin count, calculate edges required bin count + 1
        n_bins = app.EventHistogramBin; 
        
        figure(targetFig);
        clf(targetFig);
        
        mainAx = axes('Parent', targetFig, 'Position', [0.15 0.15 0.60 0.65]);
        topAx = axes('Parent', targetFig, 'Position', [0.15 0.82 0.60 0.15]);
        rightAx = axes('Parent', targetFig, 'Position', [0.77 0.15 0.20 0.65]);
        
        % 1. central scatter plot
        scatter(mainAx, dTimes, amps, 30, [0.2, 0.6, 0.8], 'filled', 'MarkerFaceAlpha', 0.6);
        xlabel(mainAx, 'Dwell Time (ms)', 'FontSize', 12, 'FontWeight', 'bold');
        ylabel(mainAx, 'Amplitude (nA)', 'FontSize', 12, 'FontWeight', 'bold');
        grid(mainAx, 'on');
        set(mainAx, 'FontSize', 11);
        
        xlm = xlim(mainAx);
        ylm = ylim(mainAx);
        
        % 2. top histogram(dwell time - normal distribution Normal)
        hold(topAx, 'on');
        % [modified points]: use app.EventHistogramBin generate dynamically bin margins
        xEdges = linspace(xlm(1), xlm(2), n_bins + 1); 
        [cnt_x, edges_x] = histcounts(dTimes, xEdges);
        bin_width_x = edges_x(2) - edges_x(1);
        binCnt_x = (xEdges(1:end-1) + xEdges(2:end)) / 2;
        bar(topAx, binCnt_x, cnt_x, 'FaceColor', [0.2, 0.6, 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.7);
        
        r2_dwell = 0;
        try
            pd = fitdist(dTimes, 'Normal');
            xfit = linspace(xlm(1), xlm(2), 100);
            yfit = pdf(pd, xfit) * length(dTimes) * bin_width_x;
            plot(topAx, xfit, yfit, 'k-', 'LineWidth', 2);
            
            pdf_obs = cnt_x / (sum(cnt_x) * bin_width_x);
            pdf_exp = pdf(pd, binCnt_x);
            valid_idx = pdf_obs > 0;
            if sum(valid_idx) > 1
                ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                if ss_tot > 0
                    r2_dwell = max(0, 1 - sum((pdf_obs(valid_idx) - pdf_exp(valid_idx)).^2)/ss_tot);
                end
            end
        catch
        end
        set(topAx, 'XTickLabel', [], 'XLim', xlm);
        ylabel(topAx, 'Count', 'FontSize', 10);
        grid(topAx, 'on');
        hold(topAx, 'off');
        
        % 3. right-side histogram(amplitude - normal distribution)
        hold(rightAx, 'on');
        % [modified points]: use app.EventHistogramBin generate dynamically bin margins
        yEdges = linspace(ylm(1), ylm(2), n_bins + 1);
        [cnt_y, edges_y] = histcounts(amps, yEdges);
        bin_width_y = edges_y(2) - edges_y(1);
        binCnt_y = (yEdges(1:end-1) + yEdges(2:end)) / 2;
        barh(rightAx, binCnt_y, cnt_y, 'FaceColor', [0.2, 0.6, 0.8], 'EdgeColor', 'none', 'FaceAlpha', 0.7);
        
        r2_amp = 0;
        try
            pd = fitdist(amps, 'Normal');
            yfit = linspace(ylm(1), ylm(2), 100);
            xfit = pdf(pd, yfit) * length(amps) * bin_width_y;
            plot(rightAx, xfit, yfit, 'k-', 'LineWidth', 2);
            
            pdf_obs = cnt_y / (sum(cnt_y) * bin_width_y);
            pdf_exp = pdf(pd, binCnt_y);
            valid_idx = pdf_obs > 0;
            if sum(valid_idx) > 1
                ss_tot = sum((pdf_obs(valid_idx) - mean(pdf_obs(valid_idx))).^2);
                if ss_tot > 0
                    r2_amp = max(0, 1 - sum((pdf_obs(valid_idx) - pdf_exp(valid_idx)).^2)/ss_tot);
                end
            end
        catch
        end
        set(rightAx, 'YTickLabel', [], 'YLim', ylm);
        xlabel(rightAx, 'Count', 'FontSize', 10);
        grid(rightAx, 'on');
        hold(rightAx, 'off');

        % add a statistics text box - position adjustment
        stats_str = sprintf(['Statistics:\n', ...
                            'Total Events: %d\n', ...
                            'Amplitude: %.3f ± %.3f nA\n', ...
                            'Dwell Time: %.1f ± %.1f ms'], ...
                           length(amps), mean(amps), std(amps), ...
                           mean(dTimes), std(dTimes));
        
        annotation(targetFig, 'textbox', [0.78, 0.82, 0.18, 0.15], ...
                   'String', stats_str, 'FontSize', 9, ...
                   'BackgroundColor', 'white', 'EdgeColor', 'black', ...
                   'FitBoxToText', 'on', 'VerticalAlignment', 'top');
        
                   
    catch ME
        fprintf('error while drawing marginal histograms:%s\n', ME.message);
    end
end

function saveMarginalHistogramno_2(app, all_events, save_folder)
    % save marginal histograms(300 dpi PNG)
    % Input: 
    %   app         - Appobject
    %   all_events  - event data structure
    %   save_folder - save path
    
    try
        % create a hidden figure
        fig = figure('Visible', 'off', 'Units', 'inches', 'Position', [0, 0, 10, 8], 'Color', 'w');
        
        % draw marginal histograms
        plotMarginalHistogramno_2(app, fig, all_events);
        
        % save the image
        fileName = fullfile(save_folder, 'marginal_histogram.png');
        print(fig, fileName, '-dpng', '-r300');
        close(fig);
        
        fprintf('marginal histograms saved successfully: %s\n', fileName);
        
    catch ME
        fprintf('error while saving marginal histograms: %s\n', ME.message);
    end
end

function snr_value = calculateSNRno_2(app, current_filt, baseline, events)
    % ===== calculate SNR =====
    % signal = |ΔI| mean of
    % noise = baseline current standard deviation σ_n
    % SNR = |ΔI| / σ_n

    snr_value = NaN;

    try
        if isempty(events) || ~isfield(events, 'amplitude') || isempty(events.amplitude)
            return;
        end

        % signal: mean event amplitude
        signal_amp = mean(abs(events.amplitude), 'omitnan');

        % noise: standard deviation of baseline residuals
        residual = current_filt - baseline;
        noise_std = std(residual, 'omitnan');

        if noise_std > 0
            snr_value = signal_amp / noise_std;
        end
    catch
        snr_value = NaN;
    end
end

%% XXV, Select All/Deselect All function

function checkall2ValueChanged(app, event)
    % check_all_2 checkbox callback function - Select All/Deselect All function
    % input arguments: 
    %   app - application object
    %   event - event data(optional)
    
    try
        % check whether file data exists
        if isempty(app.EventABFFiles) || isempty(app.Folder_List2.Data)
            fprintf('no file data available to select all\n');
            return;
        end
        
        % get the current checkbox state
        isChecked = app.check_all_2.Value;
        
        % get the table data
        tableData = app.Folder_List2.Data;
        if isempty(tableData)
            return;
        end
        
        % update the selection state of all rows
        for i = 1:size(tableData, 1)
            tableData{i, 1} = isChecked;
        end
        
        % update the table data
        app.Folder_List2.Data = tableData;
        
        % update the internal selection-state array
        if ~isempty(app.EventFileSelection)
            app.EventFileSelection(:) = isChecked;
        end
        
        % display the operation result
        if isChecked
            fprintf('✓ all selected %d files\n', size(tableData, 1));
        else
            fprintf('✓ all files deselected\n');
        end
        
        % refresh the table display
        drawnow;
        
    catch ME
        fprintf('error in the Select All function: %s\n', ME.message);
        fprintf('error location: %s, line number: %d\n', ME.stack(1).name, ME.stack(1).line);
    end
end
%% XXVI, HistogramBinAdjustment Functions

function Adjustthebin2ButtonPushed(app, event)
    % Adjust_the_bin2 button callback function - open histogrambinadjustment interface
    % input arguments: 
    %   app - application object
    %   event - event data(optional)
    
    try
        fprintf('open histogramBinadjustment interface\n');
        
        % check whether event data exists
        if isempty(app.EventCurrentDisplayData) || ...
           isempty(app.EventCurrentDisplayData.amplitude)
            uialert(app.UIFigure, ...
                'no event data available for adjustment! \n\nplease complete the following steps first: \n1. load a folder\n2. perform event detection\n3. select a folder in Event Visualization', ...
                'no data', 'Icon', 'warning');
            return;
        end
        
        % get the current event data
        all_events = app.EventCurrentDisplayData;
        if isempty(all_events.amplitude)
            uialert(app.UIFigure, 'there is currently no event data', 'No data', 'Icon', 'warning');
            return;
        end
        
        fprintf('prepare to adjust the histograms, currentBincount: %d, number of events: %d\n', ...
            app.EventHistogramBin, length(all_events.amplitude));
        
        % create the adjustment window
        createBinAdjustmentWindow(app, all_events);
        
    catch ME
        fprintf('openBinerror while adjusting the interface: %s\n', ME.message);
        fprintf('detailed error: \n%s\n', getReport(ME));
        uialert(app.UIFigure, sprintf('failed to open the adjustment interface: \n%s', ME.message), 'Error');
    end
end

function createBinAdjustmentWindow(app, all_events)
    % create a histogrambinadjustment window - use App Designer in a compatible manner
    
    % window size and position
    screenSize = get(0, 'ScreenSize');
    figWidth = 1200;
    figHeight = 700;
    figX = (screenSize(3) - figWidth) / 2;
    figY = (screenSize(4) - figHeight) / 2;
    
    % create App Designer compatible uifigure window
    fig = uifigure('Name', 'HistogramBinadjust', ...
                  'NumberTitle', 'off', ...
                  'Position', [figX, figY, figWidth, figHeight], ...
                  'Resize', 'on', ...
                  'Color', 'white', ...
                  'CloseRequestFcn', @(src, event) closeBinAdjustWindow(app, src));
    
    % create the main grid layout - now available uigridlayout
    mainGrid = uigridlayout(fig, [2, 2]);
    mainGrid.RowHeight = {'1x', 150};
    mainGrid.ColumnWidth = {'1x', '1x'};
    mainGrid.Padding = [10, 10, 10, 10];
    mainGrid.RowSpacing = 10;
    mainGrid.ColumnSpacing = 10;
    
    % 1. amplitude histogram panel
    ampPanel = uipanel(mainGrid, 'Title', 'amplitude distribution (Amplitude)', ...
                      'FontSize', 12, 'FontWeight', 'bold');
    ampPanel.Layout.Row = 1;
    ampPanel.Layout.Column = 1;
    
    ampGrid = uigridlayout(ampPanel, [1, 1]);
    ampGrid.Padding = [10, 10, 10, 10];
    ampAxes = uiaxes(ampGrid);
    
    % 2. dwell-time histogram panel
    dwellPanel = uipanel(mainGrid, 'Title', 'dwell-time distribution (Dwell Time)', ...
                        'FontSize', 12, 'FontWeight', 'bold');
    dwellPanel.Layout.Row = 1;
    dwellPanel.Layout.Column = 2;
    
    dwellGrid = uigridlayout(dwellPanel, [1, 1]);
    dwellGrid.Padding = [10, 10, 10, 10];
    dwellAxes = uiaxes(dwellGrid);
    
    % 3. Control Panel
    controlPanel = uipanel(mainGrid, 'Title', 'control settings', ...
                          'FontSize', 12, 'FontWeight', 'bold');
    controlPanel.Layout.Row = 2;
    controlPanel.Layout.Column = [1, 2];
    
    % control panel grid
    controlGrid = uigridlayout(controlPanel, [3, 5]);
    controlGrid.RowHeight = {'fit', 'fit', 'fit'};
    controlGrid.ColumnWidth = {100, 120, 'fit', 120, '1x'};
    controlGrid.Padding = [15, 15, 15, 15];
    controlGrid.RowSpacing = 10;
    controlGrid.ColumnSpacing = 10;
    
    % Bincount settings
    uilabel(controlGrid, 'Text', 'Bincount:', ...
           'FontSize', 11, 'FontWeight', 'bold', ...
           'HorizontalAlignment', 'right');
    binEdit = uieditfield(controlGrid, 'numeric', ...
                         'Value', app.EventHistogramBin, ...
                         'Limits', [5, 200], ...
                         'RoundFractionalValues', 'on', ...
                         'FontSize', 11, ...
                         'ValueDisplayFormat', '%.0f');
    binEdit.Layout.Row = 1;
    binEdit.Layout.Column = 2;
    
    uilabel(controlGrid, 'Text', sprintf('Range: 5 - 200'), ...
           'FontSize', 10, 'FontColor', [0.5, 0.5, 0.5]);
    
    % button area
    buttonGrid = uigridlayout(controlGrid, [1, 3]);
    buttonGrid.Layout.Row = 2;
    buttonGrid.Layout.Column = [3, 5];
    buttonGrid.RowHeight = {'fit'};
    buttonGrid.ColumnWidth = {'fit', 10, 'fit', 10, 'fit'};
    
    % Preview button
    previewBtn = uibutton(buttonGrid, 'push', ...
                         'Text', 'Preview Effect', ...
                         'FontSize', 11, ...
                         'FontWeight', 'bold', ...
                         'BackgroundColor', [0.2, 0.6, 0.8], ...
                         'FontColor', 'white', ...
                         'ButtonPushedFcn', @(src, event) previewBinAdjustment(app, fig));
    previewBtn.Layout.Row = 1;
    previewBtn.Layout.Column = 1;
    
    % Apply button
    confirmBtn = uibutton(buttonGrid, 'push', ...
                         'Text', 'confirm and apply', ...
                         'FontSize', 11, ...
                         'FontWeight', 'bold', ...
                         'BackgroundColor', [0.2, 0.8, 0.3], ...
                         'FontColor', 'white', ...
                         'ButtonPushedFcn', @(src, event) confirmBinAdjustment(app, fig));
    confirmBtn.Layout.Row = 1;
    confirmBtn.Layout.Column = 3;
    
    % Cancel button
    cancelBtn = uibutton(buttonGrid, 'push', ...
                        'Text', 'Cancel', ...
                        'FontSize', 11, ...
                        'FontWeight', 'bold', ...
                        'BackgroundColor', [0.9, 0.3, 0.3], ...
                        'FontColor', 'white', ...
                        'ButtonPushedFcn', @(src, event) cancelBinAdjustment(app, fig));
    cancelBtn.Layout.Row = 1;
    cancelBtn.Layout.Column = 5;
    
    % status display area
    statusLabel = uilabel(controlGrid, ...
                         'Text', sprintf('currentBincount: %d', app.EventHistogramBin), ...
                         'FontSize', 10, ...
                         'FontColor', [0.3, 0.3, 0.3]);
    statusLabel.Layout.Row = 3;
    statusLabel.Layout.Column = [1, 5];
    
    % storeGUIdata
    guiData = struct();
    guiData.fig = fig;
    guiData.ampAxes = ampAxes;
    guiData.dwellAxes = dwellAxes;
    guiData.binEdit = binEdit;
    guiData.statusLabel = statusLabel;
    guiData.all_events = all_events;
    guiData.originalBin = app.EventHistogramBin;
    guiData.currentBin = app.EventHistogramBin;
    setappdata(fig, 'BinAdjustData', guiData);
    
    % initial display
    updateBinPreview(app, fig);
    
    fprintf('HistogramBinadjustment interface created\n');
end

function previewBinAdjustment(app, fig)
    % Previewbinadjustment effect
    try
        guiData = getappdata(fig, 'BinAdjustData');
        newBin = guiData.binEdit.Value;
        
        % validationbinvalue
        if newBin < 5 || newBin > 200
            uialert(fig, 'Binvalue must be between5to200and! ', 'Invalid input', 'Icon', 'warning');
            guiData.binEdit.Value = guiData.currentBin;
            return;
        end
        
        % update the currentbinvalue
        guiData.currentBin = newBin;
        setappdata(fig, 'BinAdjustData', guiData);
        
        % update the preview
        updateBinPreview(app, fig);
        
        % update the status label
        guiData.statusLabel.Text = sprintf('PreviewBincount: %d (originalBincount: %d)', ...
            newBin, guiData.originalBin);
        
        fprintf('PreviewBinadjust: %d -> %d\n', guiData.originalBin, newBin);
        
    catch ME
        fprintf('PreviewBinerror during adjustment: %s\n', ME.message);
        uialert(fig, sprintf('preview failed: %s', ME.message), 'Error');
    end
end

function updateBinPreview(app, fig)
    % updatebinpreview display
    try
        guiData = getappdata(fig, 'BinAdjustData');
        all_events = guiData.all_events;
        currentBin = guiData.currentBin;
        
        % 1. update the amplitude histogram
        cla(guiData.ampAxes);
        histogram(guiData.ampAxes, all_events.amplitude, currentBin, ...
                 'FaceColor', [0.8, 0.2, 0.2], ...
                 'EdgeColor', 'none', ...
                 'FaceAlpha', 0.8);
        xlabel(guiData.ampAxes, 'Amplitude (nA)', 'FontSize', 11);
        ylabel(guiData.ampAxes, 'Count', 'FontSize', 11);
        title(guiData.ampAxes, sprintf('Amplitude Distribution (Bin=%d)', currentBin), ...
              'FontSize', 12, 'FontWeight', 'bold');
        grid(guiData.ampAxes, 'on');
        guiData.ampAxes.FontSize = 10;
        
        % 2. update the dwell-time histogram
        cla(guiData.dwellAxes);
        histogram(guiData.dwellAxes, all_events.dwell_time, currentBin, ...
                 'FaceColor', [0.2, 0.6, 0.8], ...
                 'EdgeColor', 'none', ...
                 'FaceAlpha', 0.8);
        xlabel(guiData.dwellAxes, 'Dwell Time (ms)', 'FontSize', 11);
        ylabel(guiData.dwellAxes, 'Count', 'FontSize', 11);
        title(guiData.dwellAxes, sprintf('Dwell Time Distribution (Bin=%d)', currentBin), ...
              'FontSize', 12, 'FontWeight', 'bold');
        grid(guiData.dwellAxes, 'on');
        guiData.dwellAxes.FontSize = 10;
        
        % force a display refresh
        drawnow;
        
    catch ME
        fprintf('updateBinerror during preview: %s\n', ME.message);
    end
end

function confirmBinAdjustment(app, fig)
    % confirm and applybinadjust
    try
        guiData = getappdata(fig, 'BinAdjustData');
        newBin = guiData.currentBin;
        
        % validationbinvalue
        if newBin < 5 || newBin > 200
            uialert(fig, 'Binvalue must be between5to200and! ', 'Invalid input', 'Icon', 'warning');
            return;
        end
        
        % updateappinbinvalue
        app.EventHistogramBin = newBin;
        
        % close the window
        delete(fig);
        
        % update the main interface display
        updateMainDisplayWithNewBin(app);
        
        fprintf('✓ new value has been appliedBinvalue: %d\n', newBin);
        
    catch ME
        fprintf('ConfirmBinerror during adjustment: %s\n', ME.message);
        uialert(app.UIFigure, sprintf('failed to apply settings: %s', ME.message), 'Error');
    end
end

function cancelBinAdjustment(app, fig)
    % Cancelbinadjust
    try
        % close the window
        delete(fig);
        fprintf('HistogramBinadjustment canceled\n');
    catch ME
        fprintf('CancelBinerror during adjustment: %s\n', ME.message);
    end
end

function closeBinAdjustWindow(app, fig)
    % close the adjustment window
    try
        % ask the user whether to save
        guiData = getappdata(fig, 'BinAdjustData');
        if ~isempty(guiData) && guiData.currentBin ~= guiData.originalBin
            choice = questdlg('You have unsaved bin settings. Save changes?', ...
                             'Confirm close', ...
                             'Save and close', 'Discard changes', 'Cancel', 'Save and close');
            switch choice
                case 'Save and close'
                    % Save and Close
                    app.EventHistogramBin = guiData.currentBin;
                    updateMainDisplayWithNewBin(app);
                    delete(fig);
                    fprintf('savedBinsettings: %d\n', guiData.currentBin);
                case 'Discard changes'
                    % Do Not Save, close directly
                    delete(fig);
                    fprintf('discardBinadjustment changes\n');
                case 'Cancel'
                    % do not close the window
                    return;
            end
        else
            % no changes, close directly
            delete(fig);
        end
    catch ME
        fprintf('closeBinerror while closing the adjustment window: %s\n', ME.message);
        delete(fig);
    end
end

function updateMainDisplayWithNewBin(app)
    % use the newbinvalue to update the main interface display
    try
        % check whether data is currently displayed
        if ~isempty(app.EventCurrentDisplayData) && ...
           ~isempty(app.EventCurrentDisplayData.amplitude)
            
            % update the visualization display
            updateVisualizationDisplayno_2(app, app.EventCurrentDisplayData);
            
            % display a success message
            uialert(app.UIFigure, ...
                sprintf('new value successfully appliedBinsettings: %d\n\nall histograms have been updated. ', app.EventHistogramBin), ...
                'settings applied successfully', 'Icon', 'success');
        else
            % display a warning message
            uialert(app.UIFigure, ...
                sprintf('Binsettings saved as: %d\n\nthis setting will be used the next time histograms are generated. ', app.EventHistogramBin), ...
                'settings saved', 'Icon', 'info');
        end
    catch ME
        fprintf('error while updating the main interface display: %s\n', ME.message);
    end
end

end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: Select_folder2
        function Select_folder2ButtonPushed(app, event)
    try
        folder_path = uigetdir(pwd, 'please select a folder containing data files(supportABF/XLS/XLSX/CSV)');
        if folder_path == 0
            return;
        end

        app.EventSelectedFolder = folder_path;

        % use the new multi-format loading function
        success = loadMultiFormatFilesno_2(app, folder_path);
        if success
            uialert(app.UIFigure, sprintf('loaded successfully %d files', length(app.EventABFFiles)), ...
                'successfully', 'Icon', 'success');
            initializeDefaultParamsno_2(app);
            app.EventCurrentFile = '';
            app.EventSelectedFileIndex = 0;
        end

    catch ME
        uialert(app.UIFigure, sprintf('error while selecting the folder: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Cell selection callback: Folder_List2
        function Folder_List2CellSelection(app, event)
         try
            if isempty(event.Indices) || size(event.Indices, 1) == 0
                return;
            end
            
            row = event.Indices(1, 1);
            col = event.Indices(1, 2);
            
            if col == 1  % select column(checkbox)
                % update file selection state
                if row <= length(app.EventFileSelection)
                    % toggle selection state
                    app.EventFileSelection(row) = ~app.EventFileSelection(row);
                    
                    % synchronously update the table data(update directly, avoid a full refresh)
                    tableData = app.Folder_List2.Data;
                    tableData{row, 1} = app.EventFileSelection(row);
                    app.Folder_List2.Data = tableData;
                    
                    % update select-all checkbox state
                    allSelected = all(app.EventFileSelection);
                    app.check_all_2.Value = allSelected;
                    
                    fprintf('file %d selection state: %s\n', row, mat2str(app.EventFileSelection(row)));
                end

            elseif col == 2  % filename column
                % select the current file for import
                if row <= length(app.EventABFFiles)
                    app.EventCurrentFile = app.EventABFFiles{row};
                    app.EventSelectedFileIndex = row;
                    [~, filename, ~] = fileparts(app.EventCurrentFile);
                    fprintf('select a file for import: %s\n', filename);
                    
                    % highlight the selected row(optional)
                    % code for highlighting table rows can be added here
                end
            end
            
        catch ME
            uialert(app.UIFigure, sprintf('error while selecting a file: %s', ME.message), 'Error');
        end
        end

        % Button pushed function: Original_current_input2
        function Original_current_input2ButtonPushed(app, event)
          try
        if isempty(app.EventCurrentFile)
            uialert(app.UIFigure, 'please select a file in the file list first! \n\nInstructions: \n1. click the filename column to select a file\n2. Click"Import Raw Current"Button', 'Warning', 'Icon', 'warning');
            return;
        end
        
        % check whether the file exists
        if ~exist(app.EventCurrentFile, 'file')
            uialert(app.UIFigure, 'the selected file does not exist! ', 'Error');
            return;
        end
        
        % load the current file data
        [success, current_raw, dt_ms] = loadCurrentFileno_2(app, app.EventCurrentFile);
        if ~success
            return;
        end
        
        % preprocess using the default parameters(no user settings are required)
        if isempty(app.EventParams)
            initializeDefaultParamsno_2(app);
        end
        
        % preprocess the data
        success = preprocessCurrentDatano_2(app);
        if ~success
            return;
        end
        
        % update the display on the specified axes
        updateOriginalDataDisplaySpecificno_2(app, app.Display_the_original_dataUIAxes);
        
        [~, filename, ~] = fileparts(app.EventCurrentFile);
        uialert(app.UIFigure, sprintf('file imported successfully: %s\nvoltage: %d mV\nsampling rate: %.0f Hz\ndata length: %.2f seconds\n\ndata preprocessing completed, ready for event detection', ...
            filename, app.EventCurrentVoltage, app.EventCurrentFS, length(current_raw)*dt_ms*1e-6), 'import successful', 'Icon', 'success');
        
    catch ME
        uialert(app.UIFigure, sprintf('error while importing raw current data: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: EffectPreview
        function EffectPreviewButtonPushed(app, event)
   % Effect Preview Function - fixed version
    try
        % check whether a file list exists
        if isempty(app.EventABFFiles)
            uialert(app.UIFigure, 'please select a folder first! \n\nOperation Order: \n1. select a folder\n2. set parameters\n3. Click"Effect Preview"', 'Warning', 'Icon', 'warning');
            return;
        end
        
        % if there is no current file, automatically select the first file
        if isempty(app.EventCurrentFile)
            app.EventCurrentFile = app.EventABFFiles{1};
        end
        
        [~, filename, ~] = fileparts(app.EventCurrentFile);
        fprintf('Effect Preview: file %s\n', filename);
        
        try
            % load the current file data
            [success, current_raw, dt_ms] = loadCurrentFileno_2(app, app.EventCurrentFile);
            if ~success
                uialert(app.UIFigure, sprintf('unable to load the preview file: %s', filename), 'Error');
                return;
            end
            
            % update parameters from the interface controls
            updateParamsFromControlsno_2(app);
            
            % preprocess the data
            success = preprocessCurrentDatano_2(app);
            if ~success
                uialert(app.UIFigure, 'data preprocessing failed', 'Error');
                return;
            end
            
            % calculate preview thresholds
            calculatePreviewThresholdno_2(app);
            
            % update the display on the Effect Preview axes - fix the navigation issue
            updatePreviewDisplaySafeno_2(app);
            
            % set the preview mode flag
            app.EventIsPreviewMode = true;
            
            % get the mode name
            mode_name = getDetectionModeNameno_2(app);
            
            uialert(app.UIFigure, sprintf('Effect Preview completed! \n\npreview file: %s\nmode: %s\nvoltage: %d mV\n\nif the effect is satisfactory, please click"Confirm Parameters"to process', ...
                filename, mode_name, app.EventCurrentVoltage), 'preview completed', 'Icon', 'success');
            
        catch preview_ME
            fprintf('preview processing error: %s\n', preview_ME.message);
            uialert(app.UIFigure, sprintf('error during Effect Preview: %s', preview_ME.message), 'Error');
        end
        
    catch ME
        uialert(app.UIFigure, sprintf('error during Effect Preview: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: Confirmparameters
        function ConfirmparametersButtonPushed(app, event)
        try
        % check whether Effect Preview has been performed
        if ~app.EventIsPreviewMode
            uialert(app.UIFigure, 'please perform Effect Preview first! \n\nOperation Order: \n1. set parameters\n2. Click"Effect Preview"\n3. after confirming that the effect is satisfactory, click"Confirm Parameters"', 'Warning', 'Icon', 'warning');
            return;
        end
        
        % check whether preprocessed data exists
        if isempty(app.EventCurrentFilteredData)
            uialert(app.UIFigure, 'data preprocessing failed, please perform Effect Preview again', 'Error', 'Icon', 'error');
            return;
        end
        
        % update parameters from the interface controls
        updateParamsFromControlsno_2(app);
        
        % check automatic processing mode
        if app.Auto.Value && ~isempty(app.EventABFFiles)
            % automatic processing mode: process all selected files using the current parameters
            processAllSelectedFilesno_2(app);
        else
            % manual processing mode: process files one by one
            processCurrentFileAndShowNextno_2(app);
        end
        
    catch ME
        app.EventIsProcessing = false;
        uialert(app.UIFigure, sprintf('error while confirming parameters: %s\n\ndetailed error information: \n%s', ME.message, getReport(ME)), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: Importing_Event_Detection
        function Importing_Event_DetectionButtonPushed(app, event)
           try
        if isempty(app.EventCurrentFile)
            uialert(app.UIFigure, 'please select a file in the file list first! \n\nInstructions: \n1. click the filename column to select a file\n2. Click"Import Event Detection"Button', 'Warning', 'Icon', 'warning');
            return;
        end
        
        % check whether this file has already been processed
        [~, filename, ~] = fileparts(app.EventCurrentFile);
        
        if isKey(app.EventResultsMap, filename)
            % get the results from the mapping table
            result = app.EventResultsMap(filename);
            app.EventCurrentEvents = result.events;
            app.EventCurrentVoltage = result.voltage;
            
            % ensure the event structure is complete
            if ~isfield(app.EventCurrentEvents, 'extremum_indices')
                app.EventCurrentEvents.extremum_indices = [];
            end
            if ~isfield(app.EventCurrentEvents, 'amplitude')
                app.EventCurrentEvents.amplitude = [];
            end
            
            % reload the file data for display
            [success, ~, ~] = loadCurrentFileno_2(app, app.EventCurrentFile);
            if success
                % reprocess using the stored parameters
                app.EventParams = result.params;
                success = preprocessCurrentDatano_2(app);
                if success
                    % update the event detection display on the specified axes
                    updateEventDetectionDisplaySpecificno_2(app, app.Overall_Inspection_ChartUIAxe);
                    
                    num_events = length(app.EventCurrentEvents.amplitude);
                    mode_name = '';
                    if isfield(app.EventCurrentEvents, 'detection_mode')
                        switch app.EventCurrentEvents.detection_mode
                            case 'manual'
                                mode_name = 'Manual';
                            case 'linear'
                                mode_name = 'Linear baseline + adaptive threshold';
                            case 'gaussian'
                                mode_name = 'Gaussian line + adaptive threshold';
                            case 'window'
                                mode_name = 'Dynamic baseline + Fixed threshold';
                                if isfield(app.EventCurrentEvents, 'iterations')
                                    mode_name = sprintf('%s(%diterations)', mode_name, app.EventCurrentEvents.iterations);
                                end
                        end
                    end
                    
                    uialert(app.UIFigure, sprintf('file detection results imported successfully! \n\nfile: %s\nmode: %s\nnumber of detected events: %d\n\ndetection results are displayed in"Event Detection section"', ...
                        filename, mode_name, num_events), 'import successful', 'Icon', 'success');
                end
            end
        else
            uialert(app.UIFigure, sprintf('file %s not yet processed! \n\nplease perform the following operations first: \n1. click the filename to select a file\n2. Click"Import Raw Current"\n3. set parameters\n4. Click"Confirm Parameters"perform detection', filename), 'Warning', 'Icon', 'warning');
            return;
        end
        
    catch ME
        uialert(app.UIFigure, sprintf('error while importing detected events: %s\n\ndetailed error information: \n%s', ME.message, getReport(ME)), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: Stop2
        function Stop2ButtonPushed(app, event)
          try
            app.EventIsProcessing = false;
            uialert(app.UIFigure, 'processing stopped', 'Information', 'Icon', 'info');
        catch ME
            uialert(app.UIFigure, sprintf('error while stopping processing: %s', ME.message), 'Error');
        end
        end

        % Button pushed function: save_the_image_5
        function save_the_image_5ButtonPushed(app, event)
try
        if isempty(app.EventResultsMap) || app.EventResultsMap.Count == 0
            uialert(app.UIFigure, ...
                'no detection results available to save! \n\nplease perform event detection first: \n1. select a folder\n2. import file\n3. confirm parameters and perform detection', ...
                'Warning', 'Icon', 'warning');
            return;
        end
        
        % select a folder to save to
        save_folder = uigetdir(pwd, 'please select a folder for saving images');
        if save_folder == 0
            return; % user canceled
        end
        
        app.EventSavePath = save_folder;
        
        % get all detection results
        filenames = keys(app.EventResultsMap);
        saved_count = 0;
        
        % ===== save detection images for each file =====
        for i = 1:length(filenames)
            filename = filenames{i};
            result = app.EventResultsMap(filename);
            
            % generate the detection overview image
            success = generateDetectionSummaryImageWithProgressno_2( ...
                app, result.file_path, result.events, result.voltage, save_folder);
            
            if success
                saved_count = saved_count + 1;
            end
        end
        
        % ===== save at the same time SNR summary Excel =====
        if ~isempty(app.EventFileSNR) && app.EventFileSNR.Count > 0
            
            snr_keys = app.EventFileSNR.keys;
            snr_values = app.EventFileSNR.values;
            
            FileName = string(snr_keys(:));
            SNR = cell2mat(snr_values(:));
            
            % overall SNR(average)
            OverallSNR = mean(SNR, 'omitnan') * ones(size(SNR));
            
            snr_table = table(FileName, SNR, OverallSNR);
            
            excel_path = fullfile(save_folder, 'SNR_summary.xlsx');
            writetable(snr_table, excel_path);
        end
        
        % ===== completion notification =====
        uialert(app.UIFigure, sprintf([ ...
            'image saving completed! \n\nsave location: %s\nsaved successfully: %d detection images for files\n\n' ...
            'generate for each file2images: \n' ...
            '• _detection_simple.png(simplified view)\n' ...
            '• _detection_complete.png(full view)\n\n' ...
            'also saved: SNR_summary.xlsx(each file + overall SNR)'], ...
            save_folder, saved_count), ...
            'Save complete', 'Icon', 'success');
        
    catch ME
        uialert(app.UIFigure, ...
            sprintf('error while saving images: %s', ME.message), ...
            'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: Clear_the_chart_2
        function Clear_the_chart_2ButtonPushed(app, event)
     try
        % === clear all displays in the Event Detection section ===
        
        % 1. clear the displays on all three axes
        cla(app.Display_the_original_dataUIAxes);
        cla(app.Overall_Inspection_ChartUIAxe);
        cla(app.Preview_of_effectUIAxes_2);
        
        % 2. reset the axes titles
        title(app.Display_the_original_dataUIAxes, 'Raw Current and Processed Data Plot');
        title(app.Overall_Inspection_ChartUIAxe, 'Event Detection section');
        title(app.Preview_of_effectUIAxes_2, 'Effect Preview');
        
        % 3. clear the file list table
        app.Folder_List2.Data = {};
        
        % === [added]clear the table in the Event Visualization section ===
        % 4. clear the visualization folder list table
        app.Folder_List2_2.Data = {};
        
        % 5. clear all charts in the visualization display
        cla(app.AmplitudeUIAxes);
        cla(app.blocking_timeUIAxes);
        cla(app.scatter_plot);
        cla(app.Waveform_diagramUIAxes);
        
        % 6. reset the visualization axes titles
        title(app.AmplitudeUIAxes, 'amplitude distribution');
        title(app.blocking_timeUIAxes, 'dwell-time distribution');
        title(app.scatter_plot, 'scatter plot');
        title(app.Waveform_diagramUIAxes, 'waveform plot');
        
        % 7. clear the visualization data display
        app.Amplitude.Value = 0;
        app.TimeDate.Value = 0;
        app.Total_number_of_events.Value = 0;
        
        % 8. reset the page number
        app.EventCurrentWaveformPage = 1;
        app.EventMaxWaveformPage = 1;
        app.Page_number.Value = 1;
        
        % === clear the data cache ===
        
        % 9. clear the current data(but retain the detection results)
        app.EventCurrentEvents = struct();
        app.EventThresholdSequence = [];
        app.EventCurrentFile = '';
        app.EventSelectedFileIndex = 0;
        app.EventCurrentRawData = [];
        app.EventCurrentFilteredData = [];
        app.EventCurrentBaseline = [];
        app.EventCurrentTime = [];
        app.EventCurrentFS = [];
        app.EventCurrentVoltage = 0;
        app.EventCurrentDtUs = [];
        
        % 10. clear file-selection-related data
        app.EventABFFiles = {};
        app.EventFileSelection = [];
        app.EventSelectedFolder = '';
        
        % 11. clear visualization display data
        app.EventCurrentDisplayData = struct();
        app.EventCurrentDisplayFolder = '';
        app.EventSelectedVisualizationFolder = '';
        
        % 12. reset the preview mode flag
        app.EventIsPreviewMode = false;
        app.EventIsProcessing = false;
        
        % 13. reset parameter display controls to their default values
        app.Low_pass_filter_cut_off_frequency.Value = app.EventDEFAULT_CUTOFF;
        app.Threshold_multiplier.Value = app.EventDEFAULT_SIGMA;
        app.Dynamicwindow.Value = app.EventDEFAULT_WINDOW;
        app.MaxTime.Value = app.EventDEFAULT_MAXTIME;
        app.Baselineleveling.Value = true;
        app.Auto.Value = false;
        app.PolarityDropDown.Value = 'Positive current (downward)';
        
        % 14. clear detection mode selections
        app.Detection_mode.CheckedNodes = [];
        
        % 15. clear temporary data
        app.EventTempFilteredData = [];
        app.EventTempBaseline = [];
        app.EventTempTime = [];
        
        % 16. clear manual-mode-related data
        if ~isempty(app.EventManualFigure) && ishandle(app.EventManualFigure)
            close(app.EventManualFigure);
        end
        app.EventManualFigure = [];
        app.EventManualAxes = [];
        app.EventRegionBounds = [];
        app.EventRegionLines = [];
        app.EventThresholdLines = [];
        app.EventThresholdLabels = [];
        app.EventRegions = [];
        app.EventThresholds = [];
        app.EventIsLocked = false;
        
        % === [optional]completely clear all detection results ===
        % if you want to clear all data completely, uncomment the following lines: 
        app.EventResultsMap = containers.Map();
        app.EventDetectionResults = {};
        app.EventProcessedFolders = {};
        
        % display a success message
        uialert(app.UIFigure, ['complete clearing succeeded! \n\n', ...
                              'content cleared: \n', ...
                              '• Event Detection: all chart displays\n', ...
                              '• Event Detection: file list and selection\n', ...
                              '• Event Detection: current data cache\n', ...
                              '• Event Detection: parameter settings(reset to default values)\n', ...
                              '• Event Detection: detection mode selection\n\n', ...
                              '• Event Visualization: all chart displays\n', ...
                              '• Event Visualization: folder list table\n', ...
                              '• Event Visualization: data display and page number\n', ...
                              '• Event Visualization: currently displayed data\n\n', ...
                              'retained content: \n', ...
                              '• saved detection results(for reanalysis)\n', ...
                              '• processed folder list(for reloading)'], ...
                              'complete clearing finished', 'Icon', 'success');
        
        fprintf('Event Detection and Visualization modules have been completely cleared, interface reset completed\n');
        
    catch ME
        uialert(app.UIFigure, sprintf('error while clearing charts: %s', ME.message), 'Error');
        app.EventLastError = ME.message;
    end
        end

        % Button pushed function: Show_the_picture
        function Show_the_pictureButtonPushed2(app, event)
       try
        % === automatically select the first folder ===
        if isempty(app.EventProcessedFolders)
            uialert(app.UIFigure, 'there are no processed folders! \n\nplease first: \n1. at"Event Detection"select a folder in the module\n2. process the files and complete detection\n3. then return here to view the visualization', 'Notice', 'Icon', 'info');
            return;
        end
        
        % automatically use the first processed folder
        app.EventSelectedVisualizationFolder = app.EventProcessedFolders{1};
        [~, folder_name] = fileparts(app.EventSelectedVisualizationFolder);
        fprintf('use folder: %s\n', folder_name);
        % === automatic selection completed ===
        
        % create a progress bar
        h_wait = waitbar(0, 'collecting and processing event data...', 'Name', 'data processing progress');
        
        try
            % collect all event data from this folder
            all_events = struct('amplitude', [], 'dwell_time', [], 'voltage', [], 'files', {{}});
            total_events = 0;
            
            % added: store detailed data for all files
            all_files_data = containers.Map(); % used to store detailed waveform data for each file
            event_file_mapping = []; % record which file each event belongs to
            
            % ===== fix: new variable, used to correctly count files that contain events =====
            files_with_events_count = 0; % count only files that contain events
            % ===== fix completed =====
            
            fprintf('start collecting the folder %s event data for...\n', app.EventSelectedVisualizationFolder);
            
            % collect data from the results mapping table
            filenames = keys(app.EventResultsMap);
            processed_files = 0;
            total_steps = 6; % total6main steps
            
            % Step1: collect data (accounts for40%progress)
            waitbar(0.1, h_wait, 'collect event data...');
            
            for i = 1:length(filenames)
                filename = filenames{i};
                result = app.EventResultsMap(filename);
                
                % check whether the file belongs to the selected folder
                [result_folder, ~, ~] = fileparts(result.file_path);
                if strcmp(result_folder, app.EventSelectedVisualizationFolder) || ...
                   contains(result.file_path, app.EventSelectedVisualizationFolder)
                    
                    fprintf('  process file: %s\n', filename);
                    processed_files = processed_files + 1;
                    
                    if ~isempty(result.events.amplitude)
                        % ===== core fix: increment the count of files containing events first, then use it for mapping =====
                        files_with_events_count = files_with_events_count + 1;
                        % ===== fix completed =====
                        
                        % record event data
                        file_event_count = length(result.events.amplitude);
                        all_events.amplitude = [all_events.amplitude; result.events.amplitude(:)];
                        all_events.dwell_time = [all_events.dwell_time; result.events.dwell_time(:)];
                        all_events.voltage = [all_events.voltage; repmat(result.voltage, file_event_count, 1)];
                        all_events.files{end+1} = filename;
                        
                        % ===== core fix: use files_with_events_count rather than processed_files =====
                        file_indices = repmat(files_with_events_count, file_event_count, 1);
                        event_file_mapping = [event_file_mapping; file_indices];
                        % ===== fix completed =====
                        
                        total_events = total_events + file_event_count;
                        
                        fprintf('    - number of events: %d, file index: %d\n', file_event_count, files_with_events_count);
                        
                        % load detailed waveform data for each file
                        try
                            fprintf('    - load detailed waveform data...\n');
                            [success, current_raw, dt_ms] = loadCurrentFileno_2(app, result.file_path);
                            if success
                                % reprocess using the stored parameters
                                old_params = app.EventParams;
                                old_file = app.EventCurrentFile;
                                old_voltage = app.EventCurrentVoltage;
                                
                                app.EventParams = result.params;
                                app.EventCurrentFile = result.file_path;
                                app.EventCurrentVoltage = result.voltage;
                                
                                preprocess_success = preprocessCurrentDatano_2(app);
                                if preprocess_success
                                    % store the detailed data for this file
                                    file_data = struct();
                                    file_data.current_data = app.EventCurrentFilteredData;
                                    file_data.time_data = app.EventCurrentTime;
                                    file_data.events = result.events;
                                    file_data.baseline_data = app.EventCurrentBaseline;
                                    file_data.filename = filename;
                                    file_data.file_path = result.file_path;
                                    file_data.voltage = result.voltage;
                                    
                                    all_files_data(filename) = file_data;
                                    
                                    fprintf('    - detailed data loaded successfully\n');
                                end
                                
                                % restore the original parameters
                                app.EventParams = old_params;
                                app.EventCurrentFile = old_file;
                                app.EventCurrentVoltage = old_voltage;
                            end
                        catch ME
                            fprintf('    - failed to load detailed data: %s\n', ME.message);
                        end
                    else
                        fprintf('    - no event data\n');
                    end
                end
                
                % update progress (0.1 to 0.4)
                progress = 0.1 + (i / length(filenames)) * 0.3;
                waitbar(progress, h_wait, sprintf('collect event data... (%d/%d)', i, length(filenames)));
            end
            
            fprintf('folder scan completed, processed %d files, of which %d contain events\n', processed_files, files_with_events_count);
            
            if isempty(all_events.amplitude)
                close(h_wait);
                uialert(app.UIFigure, sprintf('no events were detected in this folder! \n\ndetailed information: \n- selected folder: %s\n- number of files scanned: %d\n- number of files processed: %d\n\nplease ensure that: \n1. files in the folder have already been processed\n2. events were detected', ...
                    app.EventSelectedVisualizationFolder, length(filenames), processed_files), 'Warning', 'Icon', 'warning');
                return;
            end
            
            % ===== fix addition: consistency validation =====
            fprintf('\n=== data consistency validation ===\n');
            fprintf('total number of events: %d\n', total_events);
            fprintf('amplitudelength: %d\n', length(all_events.amplitude));
            fprintf('dwell_timelength: %d\n', length(all_events.dwell_time));
            fprintf('event_file_mappinglength: %d\n', length(event_file_mapping));
            fprintf('file_listlength: %d\n', length(all_events.files));
            fprintf('all_files_datakey count: %d\n', all_files_data.Count);
            
            if length(event_file_mapping) ~= total_events
                fprintf('Critical Warning: event_file_mappinglength does not match the total number of events! \n');
            end
            
            if max(event_file_mapping) > length(all_events.files)
                fprintf('Critical Warning: event_file_mappingmaximum value(%d) > file_listlength(%d)! \n', ...
                    max(event_file_mapping), length(all_events.files));
            end
            
            % check whether the event count for each file matches
            for f = 1:length(all_events.files)
                fname = all_events.files{f};
                mapped_count = sum(event_file_mapping == f);
                if isKey(all_files_data, fname)
                    fdata = all_files_data(fname);
                    actual_count = length(fdata.events.start_indices);
                    if mapped_count ~= actual_count
                        fprintf('Warning: file %s number of mapped events(%d) != number of events within the file(%d)\n', ...
                            fname, mapped_count, actual_count);
                    else
                        fprintf('file %s: number of mapped events=%d, number of events within the file=%d ✓\n', ...
                            fname, mapped_count, actual_count);
                    end
                end
            end
            fprintf('=== validation completed ===\n\n');
            % ===== end of fix addition =====
            
            % Step2: store display data (accounts for10%progress)
            waitbar(0.4, h_wait, 'prepare display data...');
            
            % store the currently displayed data - revised version
            app.EventCurrentDisplayData = all_events;
            app.EventCurrentDisplayData.all_files_data = all_files_data; % store detailed data for all files
            app.EventCurrentDisplayData.event_file_mapping = event_file_mapping; % store the mapping from events to files
            app.EventCurrentDisplayData.file_list = all_events.files; % File List
            app.EventCurrentDisplayFolder = app.EventSelectedVisualizationFolder;
            
            % calculate pagination information
            app.EventMaxWaveformPage = max(1, ceil(total_events / app.EventWaveformsPerPage));
            app.EventCurrentWaveformPage = 1;
            app.Page_number.Value = 1;
            
            % Step3: update the visualization display (accounts for30%progress)
            waitbar(0.5, h_wait, 'generate visualization charts...');
            updateVisualizationDisplayno_2(app, all_events);
            
            % Step4: update the data display (accounts for10%progress)
            waitbar(0.8, h_wait, 'update the data display...');
            if ~isempty(all_events.amplitude)
                app.Amplitude.Value = mean(all_events.amplitude);
                app.TimeDate.Value = mean(all_events.dwell_time);
                app.Total_number_of_events.Value = total_events;
                
                fprintf('data statistics:\n');
                fprintf('  - average amplitude: %.3f nA\n', app.Amplitude.Value);
                fprintf('  - average dwell time: %.1f ms\n', app.TimeDate.Value);
                fprintf('  - total number of events: %d\n', app.Total_number_of_events.Value);
            end
            
            % Step5: waveform plot display (accounts for10%progress)
            waitbar(0.9, h_wait, 'prepare the waveform plot display...');
            updateWaveformDisplayno_2(app);
            
            % Step6: completed
            waitbar(1.0, h_wait, 'completed! ');
            pause(0.5);
            close(h_wait);
            
            [~, folder_name] = fileparts(app.EventSelectedVisualizationFolder);
            
            success_msg = sprintf('folder visualization results displayed successfully! \n\nfolder: %s\nnumber of files processed: %d\ntotal number of events: %d\naverage amplitude: %.3f nA\naverage dwell time: %.1f ms\n\nwaveform plot display: support switching waveforms across multiple files\ntotal pages: %dpage, maximum per page%devents', ...
                folder_name, length(all_events.files), total_events, mean(all_events.amplitude), mean(all_events.dwell_time), ...
                app.EventMaxWaveformPage, app.EventWaveformsPerPage);
            
            uialert(app.UIFigure, success_msg, 'Display complete', 'Icon', 'success');
            
        catch ME
            if ishandle(h_wait)
                close(h_wait);
            end
            rethrow(ME);
        end
        
    catch ME
        if exist('h_wait', 'var') && ishandle(h_wait)
            close(h_wait);
        end
        
        error_msg = sprintf('error while displaying the image: %s\n\nerror location: %s\nline number: %d', ME.message, ME.stack(1).name, ME.stack(1).line);
        uialert(app.UIFigure, error_msg, 'Error');
        app.EventLastError = ME.message;
        fprintf('detailed error information: \n%s\n', getReport(ME));
    end
        end

        % Button pushed function: save_the_image_3
        function save_the_image_3ButtonPushed(app, event)
            % save event data and charts
    fprintf('===== enter the image saving function =====\n'); % add debugging information
            
            % save event data and charts
    try
        if isempty(app.EventCurrentDisplayData) || isempty(app.EventCurrentDisplayData.amplitude)
            uialert(app.UIFigure, ['no visualization results available to save! \n\n', ...
                                  'please perform the following operations first: \n', ...
                                  '1. at"Event Detection"module processes the file\n', ...
                                  '2. select a folder and click"Show Image"\n'], ...
                                  'Warning', 'Icon', 'warning');
            return;
        end
        
        % ask whether to save waveform plots
        choice = uiconfirm(app.UIFigure, ...
            ['Choose what to save:\n\n', ...
             'The following will be saved:\n', ...
             'Statistics charts (scatter plots, histograms, etc.)\n', ...
             'MAT files (event parameters and waveform data)\n\n', ...
             'Also save waveform pages?'], ...
            'Save options', ...
            'Options', {'Save all', 'Skip waveforms', 'Cancel'}, ...
            'DefaultOption', 1, ...
            'Icon', 'question');
        
        if strcmp(choice, 'Cancel')
            return;
        end
        
        save_waveforms = strcmp(choice, 'Save all');
        
        % select a folder to save to
        save_folder = uigetdir(pwd, 'Select destination folder');
        if save_folder == 0
            return;
        end
        
        % perform the save
        saveVisualizationResultsWithProgressno_2(app, app.EventCurrentDisplayData, save_folder, save_waveforms);
        
    catch ME
        error_msg = sprintf(['an error occurred during saving! \n\n', ...
                            'error information: %s\n\n', ...
                            'possible solutions: \n', ...
                            '1. check write permissions for the save folder\n', ...
                            '2. ensure sufficient disk space is available\n', ...
                            '3. try saving again'], ME.message);
        
        uialert(app.UIFigure, error_msg, 'Save error');
        fprintf('save error details: \n%s\n', getReport(ME));
    end
        end

        % Button pushed function: Previous_page
        function Previous_pageButtonPushed2(app, event)
            % Previous Page button callback
    if app.EventCurrentWaveformPage > 1
        app.EventCurrentWaveformPage = app.EventCurrentWaveformPage - 1;
        app.Page_number.Value = app.EventCurrentWaveformPage;
        updateWaveformDisplayno_2(app);
        fprintf('switch toPage %d of %d\n', app.EventCurrentWaveformPage, app.EventMaxWaveformPage);
    else
        fprintf('already on the first page\n');
    end
        end

        % Button pushed function: Next_page
        function Next_pageButtonPushed2(app, event)
                       % Next Page button callback
    if app.EventCurrentWaveformPage < app.EventMaxWaveformPage
        app.EventCurrentWaveformPage = app.EventCurrentWaveformPage + 1;
        app.Page_number.Value = app.EventCurrentWaveformPage;
        updateWaveformDisplayno_2(app);
        fprintf('switch toPage %d of %d\n', app.EventCurrentWaveformPage, app.EventMaxWaveformPage);
    else
        fprintf('already on the last page\n');
    end
        end

        % Value changed function: Page_number
        function Page_numberValueChanged2(app, event)
            % page number input value-change callback
    target_page = round(app.Page_number.Value);
    
    % limit the page number range
    if target_page < 1
        target_page = 1;
    elseif target_page > app.EventMaxWaveformPage
        target_page = app.EventMaxWaveformPage;
    end
    
    % update the page number
    app.EventCurrentWaveformPage = target_page;
    app.Page_number.Value = target_page;
    
    % refresh the display
    updateWaveformDisplayno_2(app);
    fprintf('jump toPage %d of %d\n', app.EventCurrentWaveformPage, app.EventMaxWaveformPage);
        end

        % Value changed function: check_all_2
        function check_all_2ValueChanged2(app, event)
                     try
        % check whether file data exists
        if isempty(app.EventABFFiles)
            fprintf('no file data available to select all\n');
            return;
        end
        
        % get the table data
        tableData = app.Folder_List2.Data;
        if isempty(tableData)
            fprintf('table data is empty\n');
            return;
        end
        
        % get the current checkbox state
        isChecked = app.check_all_2.Value;
        
        % get the number of files
        numFiles = size(tableData, 1);
        
        % update the selection state of all rows(first column of the table)
        for i = 1:numFiles
            tableData{i, 1} = isChecked;
        end
        
        % update the table display
        app.Folder_List2.Data = tableData;
        
        % synchronously update the internal selection-state array
        if isempty(app.EventFileSelection) || length(app.EventFileSelection) ~= numFiles
            % if the internal array length does not match, reinitialize
            app.EventFileSelection = false(numFiles, 1);
        end
        app.EventFileSelection(:) = isChecked;
        
        % display the operation result
        if isChecked
            fprintf('✓ all selected %d files\n', numFiles);
        else
            fprintf('✓ all files deselected\n');
        end
        
        % refresh the table display
        drawnow;
        
    catch ME
        fprintf('error in the Select All function: %s\n', ME.message);
        fprintf('error location: %s, line number: %d\n', ME.stack(1).name, ME.stack(1).line);
    end
        end

        % Button pushed function: Adjust_the_bin2
        function Adjust_the_bin2ButtonPushed(app, event)
% HistogramBinAdjustment Functions
    Adjustthebin2ButtonPushed(app, event);
        end

        % Button pushed function: Clear_the_chart_3
        function Clear_the_chart_3ButtonPushed(app, event)
               try
            % clear all visualization displays
            cla(app.AmplitudeUIAxes);
            cla(app.blocking_timeUIAxes);
            cla(app.scatter_plot);
            cla(app.Waveform_diagramUIAxes);
            
            % reset the title
            title(app.AmplitudeUIAxes, 'amplitude distribution');
            title(app.blocking_timeUIAxes, 'dwell-time distribution');
            title(app.scatter_plot, 'scatter plot');
            title(app.Waveform_diagramUIAxes, 'waveform plot');
            
            % clear the data display
            app.Amplitude.Value = 0;
            app.TimeDate.Value = 0;
            app.Total_number_of_events.Value = 0;
            
            % reset the page number
            app.EventCurrentWaveformPage = 1;
            app.EventMaxWaveformPage = 1;
            app.Page_number.Value = 1;
            
            % clear the displayed data(but retain the processing results)
            app.EventCurrentDisplayData = struct();
            app.EventCurrentDisplayFolder = '';
            app.EventSelectedVisualizationFolder = '';
            
            uialert(app.UIFigure, 'visualization charts cleared\n\nNote: saved detection results are still retained', 'Information', 'Icon', 'info');
            
        catch ME
            uialert(app.UIFigure, sprintf('error while clearing charts: %s', ME.message), 'Error');
        end
        end

        % Value changed function: check_all_3
        function check_all_3ValueChanged(app, event)
    if app.check_all_3.Value == true
        app.check_all_4.Value = false; % when a solid-state pore is selected, deselect the biological pore
    end
        end

        % Value changed function: check_all_4
        function check_all_4ValueChanged(app, event)
             if app.check_all_4.Value == true
        app.check_all_3.Value = false; % when a biological pore is selected, deselect the solid-state pore
    end
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 1024 711];
            app.UIFigure.Name = 'MATLAB App';
            app.UIFigure.Scrollable = 'on';

            % Create TabGroup
            app.TabGroup = uitabgroup(app.UIFigure);
            app.TabGroup.AutoResizeChildren = 'off';
            app.TabGroup.Interruptible = 'off';
            app.TabGroup.Position = [1 1 1026 707];

            % Create NanoporeEventDetection
            app.NanoporeEventDetection = uitab(app.TabGroup);
            app.NanoporeEventDetection.AutoResizeChildren = 'off';
            app.NanoporeEventDetection.Title = 'Event Recognition';
            app.NanoporeEventDetection.BackgroundColor = [1 1 1];

            % Create GridLayout23
            app.GridLayout23 = uigridlayout(app.NanoporeEventDetection);
            app.GridLayout23.ColumnWidth = {72, 66, 93, 228, '1x'};
            app.GridLayout23.RowHeight = {30, 30, 31, 22, '1x', 25, '1.09x'};
            app.GridLayout23.ColumnSpacing = 2.66666666666667;
            app.GridLayout23.RowSpacing = 2.125;
            app.GridLayout23.Padding = [2.66666666666667 2.125 2.66666666666667 2.125];

            % Create setting
            app.setting = uipanel(app.GridLayout23);
            app.setting.Title = 'Settings';
            app.setting.Layout.Row = 7;
            app.setting.Layout.Column = [1 4];

            % Create GridLayout19
            app.GridLayout19 = uigridlayout(app.setting);
            app.GridLayout19.ColumnWidth = {113, 57, 44, 103, 126};
            app.GridLayout19.RowHeight = {30, 30, 30, 30, 33, 23, 30, '1x'};
            app.GridLayout19.ColumnSpacing = 3.03333282470703;
            app.GridLayout19.RowSpacing = 4.99980163574219;
            app.GridLayout19.Padding = [3.03333282470703 4.99980163574219 3.03333282470703 4.99980163574219];

            % Create EffectPreview
            app.EffectPreview = uibutton(app.GridLayout19, 'push');
            app.EffectPreview.ButtonPushedFcn = createCallbackFcn(app, @EffectPreviewButtonPushed, true);
            app.EffectPreview.Layout.Row = [7 8];
            app.EffectPreview.Layout.Column = 4;
            app.EffectPreview.Text = 'Effect Preview';

            % Create Confirmparameters
            app.Confirmparameters = uibutton(app.GridLayout19, 'push');
            app.Confirmparameters.ButtonPushedFcn = createCallbackFcn(app, @ConfirmparametersButtonPushed, true);
            app.Confirmparameters.Layout.Row = [7 8];
            app.Confirmparameters.Layout.Column = 5;
            app.Confirmparameters.Text = 'Confirm parameters';

            % Create Detectionmode
            app.Detectionmode = uipanel(app.GridLayout19);
            app.Detectionmode.Title = 'Event recognition mode';
            app.Detectionmode.Layout.Row = [1 6];
            app.Detectionmode.Layout.Column = [4 5];

            % Create Detection_mode
            app.Detection_mode = uitree(app.Detectionmode, 'checkbox');
            app.Detection_mode.Position = [5 23 228 144];

            % Create Manualmode
            app.Manualmode = uitreenode(app.Detection_mode);
            app.Manualmode.Text = 'Manual';

            % Create Linearbaseline
            app.Linearbaseline = uitreenode(app.Manualmode);
            app.Linearbaseline.Text = 'Linear fitting';

            % Create Gaussianbaseline
            app.Gaussianbaseline = uitreenode(app.Manualmode);
            app.Gaussianbaseline.Text = 'Gaussian fitting';

            % Create Linearmode
            app.Linearmode = uitreenode(app.Detection_mode);
            app.Linearmode.Text = 'Linear baseline + adaptive threshold';

            % Create Gaussianmode
            app.Gaussianmode = uitreenode(app.Detection_mode);
            app.Gaussianmode.Text = 'Gaussian line + adaptive threshold';

            % Create Windowmode
            app.Windowmode = uitreenode(app.Detection_mode);
            app.Windowmode.Text = 'Dynamic baseline + Fixed threshold';

            % Assign Checked Nodes
            app.Detection_mode.CheckedNodes = [app.Gaussianmode];

            % Create LowpassfilteringHzLabel
            app.LowpassfilteringHzLabel = uilabel(app.GridLayout19);
            app.LowpassfilteringHzLabel.Layout.Row = 1;
            app.LowpassfilteringHzLabel.Layout.Column = [1 2];
            app.LowpassfilteringHzLabel.Text = 'Low-pass filtering(Hz):';

            % Create Low_pass_filter_cut_off_frequency
            app.Low_pass_filter_cut_off_frequency = uieditfield(app.GridLayout19, 'numeric');
            app.Low_pass_filter_cut_off_frequency.Layout.Row = 1;
            app.Low_pass_filter_cut_off_frequency.Layout.Column = 3;
            app.Low_pass_filter_cut_off_frequency.Value = 3000;

            % Create Baselineleveling
            app.Baselineleveling = uicheckbox(app.GridLayout19);
            app.Baselineleveling.Text = 'Yes';
            app.Baselineleveling.Layout.Row = 5;
            app.Baselineleveling.Layout.Column = 3;

            % Create Label_6
            app.Label_6 = uilabel(app.GridLayout19);
            app.Label_6.Layout.Row = 5;
            app.Label_6.Layout.Column = [1 2];
            app.Label_6.Text = 'Baseline leveling：';

            % Create Label2
            app.Label2 = uilabel(app.GridLayout19);
            app.Label2.Layout.Row = 6;
            app.Label2.Layout.Column = [1 2];
            app.Label2.Text = 'Automatically：';

            % Create Auto
            app.Auto = uicheckbox(app.GridLayout19);
            app.Auto.Text = 'Yes';
            app.Auto.Layout.Row = 6;
            app.Auto.Layout.Column = 3;
            app.Auto.Value = true;

            % Create Label_7
            app.Label_7 = uilabel(app.GridLayout19);
            app.Label_7.Layout.Row = 2;
            app.Label_7.Layout.Column = [1 2];
            app.Label_7.Text = 'Threshold multiplier(σ):';

            % Create Threshold_multiplier
            app.Threshold_multiplier = uieditfield(app.GridLayout19, 'numeric');
            app.Threshold_multiplier.Layout.Row = 2;
            app.Threshold_multiplier.Layout.Column = 3;
            app.Threshold_multiplier.Value = 6;

            % Create DynamicwindowsLabel
            app.DynamicwindowsLabel = uilabel(app.GridLayout19);
            app.DynamicwindowsLabel.Layout.Row = 3;
            app.DynamicwindowsLabel.Layout.Column = [1 2];
            app.DynamicwindowsLabel.Text = 'Dynamic window(s):';

            % Create Dynamicwindow
            app.Dynamicwindow = uieditfield(app.GridLayout19, 'numeric');
            app.Dynamicwindow.Layout.Row = 3;
            app.Dynamicwindow.Layout.Column = 3;
            app.Dynamicwindow.Value = 0.1;

            % Create msLabel
            app.msLabel = uilabel(app.GridLayout19);
            app.msLabel.Layout.Row = 4;
            app.msLabel.Layout.Column = [1 2];
            app.msLabel.Text = 'Maximum event time(ms):';

            % Create MaxTime
            app.MaxTime = uieditfield(app.GridLayout19, 'numeric');
            app.MaxTime.Layout.Row = 4;
            app.MaxTime.Layout.Column = 3;
            app.MaxTime.Value = 100;

            % Create Label_8
            app.Label_8 = uilabel(app.GridLayout19);
            app.Label_8.Layout.Row = 7;
            app.Label_8.Layout.Column = 1;
            app.Label_8.Text = 'Polarity';

            % Create PolarityDropDown
            app.PolarityDropDown = uidropdown(app.GridLayout19);
            app.PolarityDropDown.Items = {'Positive current (downward)', 'Negative current (upward)'};
            app.PolarityDropDown.Layout.Row = 7;
            app.PolarityDropDown.Layout.Column = [2 3];
            app.PolarityDropDown.Value = 'Positive current (downward)';

            % Create Select_folder2
            app.Select_folder2 = uibutton(app.GridLayout23, 'push');
            app.Select_folder2.ButtonPushedFcn = createCallbackFcn(app, @Select_folder2ButtonPushed, true);
            app.Select_folder2.Layout.Row = 1;
            app.Select_folder2.Layout.Column = [1 3];
            app.Select_folder2.Text = 'Select folder (one folder)';

            % Create Display_the_original_data
            app.Display_the_original_data = uipanel(app.GridLayout23);
            app.Display_the_original_data.Title = 'Preview interface';
            app.Display_the_original_data.Layout.Row = 7;
            app.Display_the_original_data.Layout.Column = 5;

            % Create Display_the_original_dataUIAxes
            app.Display_the_original_dataUIAxes = uiaxes(app.Display_the_original_data);
            title(app.Display_the_original_dataUIAxes, 'Title')
            xlabel(app.Display_the_original_dataUIAxes, 'X')
            ylabel(app.Display_the_original_dataUIAxes, 'Y')
            zlabel(app.Display_the_original_dataUIAxes, 'Z')
            app.Display_the_original_dataUIAxes.Position = [9 38 519 200];

            % Create Overall_Inspection_Chart
            app.Overall_Inspection_Chart = uipanel(app.GridLayout23);
            app.Overall_Inspection_Chart.Title = 'Effect preview and event recognition';
            app.Overall_Inspection_Chart.Layout.Row = [1 6];
            app.Overall_Inspection_Chart.Layout.Column = [4 5];

            % Create GridLayout22
            app.GridLayout22 = uigridlayout(app.Overall_Inspection_Chart);
            app.GridLayout22.ColumnWidth = {'1x'};
            app.GridLayout22.RowHeight = {'1.43x', '1x'};
            app.GridLayout22.RowSpacing = 16.0395812988281;
            app.GridLayout22.Padding = [9.27813720703125 16.0395812988281 9.27813720703125 16.0395812988281];

            % Create Overall_Inspection_ChartUIAxe
            app.Overall_Inspection_ChartUIAxe = uiaxes(app.GridLayout22);
            title(app.Overall_Inspection_ChartUIAxe, 'Title')
            xlabel(app.Overall_Inspection_ChartUIAxe, 'X')
            ylabel(app.Overall_Inspection_ChartUIAxe, 'Y')
            zlabel(app.Overall_Inspection_ChartUIAxe, 'Z')
            app.Overall_Inspection_ChartUIAxe.Layout.Row = 1;
            app.Overall_Inspection_ChartUIAxe.Layout.Column = 1;

            % Create Preview_of_effectUIAxes_2
            app.Preview_of_effectUIAxes_2 = uiaxes(app.GridLayout22);
            title(app.Preview_of_effectUIAxes_2, 'Title')
            xlabel(app.Preview_of_effectUIAxes_2, 'X')
            ylabel(app.Preview_of_effectUIAxes_2, 'Y')
            zlabel(app.Preview_of_effectUIAxes_2, 'Z')
            app.Preview_of_effectUIAxes_2.Layout.Row = 2;
            app.Preview_of_effectUIAxes_2.Layout.Column = 1;

            % Create save_the_image_5
            app.save_the_image_5 = uibutton(app.GridLayout23, 'push');
            app.save_the_image_5.ButtonPushedFcn = createCallbackFcn(app, @save_the_image_5ButtonPushed, true);
            app.save_the_image_5.Layout.Row = [2 3];
            app.save_the_image_5.Layout.Column = [1 2];
            app.save_the_image_5.Text = 'Save';

            % Create Clear_the_chart_2
            app.Clear_the_chart_2 = uibutton(app.GridLayout23, 'push');
            app.Clear_the_chart_2.ButtonPushedFcn = createCallbackFcn(app, @Clear_the_chart_2ButtonPushed, true);
            app.Clear_the_chart_2.Layout.Row = 2;
            app.Clear_the_chart_2.Layout.Column = 3;
            app.Clear_the_chart_2.Text = 'Remove';

            % Create Original_current_input2
            app.Original_current_input2 = uibutton(app.GridLayout23, 'push');
            app.Original_current_input2.ButtonPushedFcn = createCallbackFcn(app, @Original_current_input2ButtonPushed, true);
            app.Original_current_input2.Layout.Row = 6;
            app.Original_current_input2.Layout.Column = 1;
            app.Original_current_input2.Text = 'Preview';

            % Create Importing_Event_Detection
            app.Importing_Event_Detection = uibutton(app.GridLayout23, 'push');
            app.Importing_Event_Detection.ButtonPushedFcn = createCallbackFcn(app, @Importing_Event_DetectionButtonPushed, true);
            app.Importing_Event_Detection.Layout.Row = 6;
            app.Importing_Event_Detection.Layout.Column = [2 3];
            app.Importing_Event_Detection.Text = 'Importing Event Detection';

            % Create Stop2
            app.Stop2 = uibutton(app.GridLayout23, 'push');
            app.Stop2.ButtonPushedFcn = createCallbackFcn(app, @Stop2ButtonPushed, true);
            app.Stop2.Layout.Row = 3;
            app.Stop2.Layout.Column = 3;
            app.Stop2.Text = 'Stop';

            % Create check_all_2
            app.check_all_2 = uicheckbox(app.GridLayout23);
            app.check_all_2.ValueChangedFcn = createCallbackFcn(app, @check_all_2ValueChanged2, true);
            app.check_all_2.Text = 'select all';
            app.check_all_2.Layout.Row = 4;
            app.check_all_2.Layout.Column = 1;

            % Create Folder_List2
            app.Folder_List2 = uitable(app.GridLayout23);
            app.Folder_List2.ColumnName = {'Choice'; 'File name'; 'SNR'};
            app.Folder_List2.RowName = {};
            app.Folder_List2.CellSelectionCallback = createCallbackFcn(app, @Folder_List2CellSelection, true);
            app.Folder_List2.Layout.Row = 5;
            app.Folder_List2.Layout.Column = [1 3];

            % Create check_all_3
            app.check_all_3 = uicheckbox(app.GridLayout23);
            app.check_all_3.ValueChangedFcn = createCallbackFcn(app, @check_all_3ValueChanged, true);
            app.check_all_3.Text = 'Solid';
            app.check_all_3.Layout.Row = 4;
            app.check_all_3.Layout.Column = 2;
            app.check_all_3.Value = true;

            % Create check_all_4
            app.check_all_4 = uicheckbox(app.GridLayout23);
            app.check_all_4.ValueChangedFcn = createCallbackFcn(app, @check_all_4ValueChanged, true);
            app.check_all_4.Text = 'biological';
            app.check_all_4.Layout.Row = 4;
            app.check_all_4.Layout.Column = 3;

            % Create Event_Visualization
            app.Event_Visualization = uitab(app.TabGroup);
            app.Event_Visualization.Title = 'Visualization';

            % Create Folder_List2_2
            app.Folder_List2_2 = uitable(app.Event_Visualization);
            app.Folder_List2_2.ColumnName = {'Folder name'};
            app.Folder_List2_2.RowName = {};
            app.Folder_List2_2.Position = [11 364 127 246];

            % Create save_the_image_3
            app.save_the_image_3 = uibutton(app.Event_Visualization, 'push');
            app.save_the_image_3.ButtonPushedFcn = createCallbackFcn(app, @save_the_image_3ButtonPushed, true);
            app.save_the_image_3.Position = [11 649 127 33];
            app.save_the_image_3.Text = 'Save';

            % Create Single_file
            app.Single_file = uipanel(app.Event_Visualization);
            app.Single_file.Title = 'Single folder';
            app.Single_file.Position = [148 10 305 672];

            % Create GridLayout20
            app.GridLayout20 = uigridlayout(app.Single_file);
            app.GridLayout20.ColumnWidth = {'1x'};
            app.GridLayout20.RowHeight = {'1x', '1.03x', '1.06x'};
            app.GridLayout20.RowSpacing = 4.20000457763672;
            app.GridLayout20.Padding = [6 4.20000457763672 6 4.20000457763672];

            % Create AmplitudeUIAxes
            app.AmplitudeUIAxes = uiaxes(app.GridLayout20);
            title(app.AmplitudeUIAxes, 'Title')
            xlabel(app.AmplitudeUIAxes, 'X')
            ylabel(app.AmplitudeUIAxes, 'Y')
            zlabel(app.AmplitudeUIAxes, 'Z')
            app.AmplitudeUIAxes.Layout.Row = 1;
            app.AmplitudeUIAxes.Layout.Column = 1;

            % Create scatter_plot
            app.scatter_plot = uiaxes(app.GridLayout20);
            title(app.scatter_plot, 'Title')
            xlabel(app.scatter_plot, 'X')
            ylabel(app.scatter_plot, 'Y')
            zlabel(app.scatter_plot, 'Z')
            app.scatter_plot.Layout.Row = 3;
            app.scatter_plot.Layout.Column = 1;

            % Create blocking_timeUIAxes
            app.blocking_timeUIAxes = uiaxes(app.GridLayout20);
            title(app.blocking_timeUIAxes, 'Title')
            xlabel(app.blocking_timeUIAxes, 'X')
            ylabel(app.blocking_timeUIAxes, 'Y')
            zlabel(app.blocking_timeUIAxes, 'Z')
            app.blocking_timeUIAxes.Layout.Row = 2;
            app.blocking_timeUIAxes.Layout.Column = 1;

            % Create Data_analysis
            app.Data_analysis = uipanel(app.Event_Visualization);
            app.Data_analysis.Title = 'Data';
            app.Data_analysis.Position = [11 2 127 290];

            % Create GridLayout12
            app.GridLayout12 = uigridlayout(app.Data_analysis);
            app.GridLayout12.ColumnWidth = {68, 26};
            app.GridLayout12.RowHeight = {30, 22, 12, 30, 22, 12, 30, 0, 22};

            % Create Label_9
            app.Label_9 = uilabel(app.GridLayout12);
            app.Label_9.HorizontalAlignment = 'center';
            app.Label_9.Layout.Row = 1;
            app.Label_9.Layout.Column = [1 2];
            app.Label_9.Text = 'Amplitude（nA）';

            % Create Amplitude
            app.Amplitude = uieditfield(app.GridLayout12, 'numeric');
            app.Amplitude.Layout.Row = 2;
            app.Amplitude.Layout.Column = [1 2];

            % Create Label_10
            app.Label_10 = uilabel(app.GridLayout12);
            app.Label_10.HorizontalAlignment = 'center';
            app.Label_10.Layout.Row = 4;
            app.Label_10.Layout.Column = [1 2];
            app.Label_10.Text = 'DwellTime（ms）';

            % Create TimeDate
            app.TimeDate = uieditfield(app.GridLayout12, 'numeric');
            app.TimeDate.Layout.Row = 5;
            app.TimeDate.Layout.Column = [1 2];

            % Create Label_11
            app.Label_11 = uilabel(app.GridLayout12);
            app.Label_11.HorizontalAlignment = 'center';
            app.Label_11.Layout.Row = 7;
            app.Label_11.Layout.Column = [1 2];
            app.Label_11.Text = 'Number of events';

            % Create Total_number_of_events
            app.Total_number_of_events = uieditfield(app.GridLayout12, 'numeric');
            app.Total_number_of_events.Layout.Row = 9;
            app.Total_number_of_events.Layout.Column = [1 2];

            % Create Clear_the_chart_3
            app.Clear_the_chart_3 = uibutton(app.Event_Visualization, 'push');
            app.Clear_the_chart_3.ButtonPushedFcn = createCallbackFcn(app, @Clear_the_chart_3ButtonPushed, true);
            app.Clear_the_chart_3.Position = [11 618 127 30];
            app.Clear_the_chart_3.Text = 'Clear';

            % Create Show_the_picture
            app.Show_the_picture = uibutton(app.Event_Visualization, 'push');
            app.Show_the_picture.ButtonPushedFcn = createCallbackFcn(app, @Show_the_pictureButtonPushed2, true);
            app.Show_the_picture.Position = [12 329 127 27];
            app.Show_the_picture.Text = 'Display';

            % Create Waveform_diagram
            app.Waveform_diagram = uipanel(app.Event_Visualization);
            app.Waveform_diagram.Title = 'Waveform diagram';
            app.Waveform_diagram.Position = [456 11 569 673];

            % Create Waveform_diagramUIAxes
            app.Waveform_diagramUIAxes = uiaxes(app.Waveform_diagram);
            title(app.Waveform_diagramUIAxes, 'Title')
            xlabel(app.Waveform_diagramUIAxes, 'X')
            ylabel(app.Waveform_diagramUIAxes, 'Y')
            zlabel(app.Waveform_diagramUIAxes, 'Z')
            app.Waveform_diagramUIAxes.Position = [18 53 539 578];

            % Create Next_page
            app.Next_page = uibutton(app.Waveform_diagram, 'push');
            app.Next_page.ButtonPushedFcn = createCallbackFcn(app, @Next_pageButtonPushed2, true);
            app.Next_page.Position = [379 17 89 23];
            app.Next_page.Text = 'Next page';

            % Create Previous_page
            app.Previous_page = uibutton(app.Waveform_diagram, 'push');
            app.Previous_page.ButtonPushedFcn = createCallbackFcn(app, @Previous_pageButtonPushed2, true);
            app.Previous_page.Position = [121 17 100 23];
            app.Previous_page.Text = 'Previous page';

            % Create Page_number
            app.Page_number = uieditfield(app.Waveform_diagram, 'numeric');
            app.Page_number.ValueChangedFcn = createCallbackFcn(app, @Page_numberValueChanged2, true);
            app.Page_number.Position = [244 10 100 35];

            % Create Adjust_the_bin2
            app.Adjust_the_bin2 = uibutton(app.Event_Visualization, 'push');
            app.Adjust_the_bin2.ButtonPushedFcn = createCallbackFcn(app, @Adjust_the_bin2ButtonPushed, true);
            app.Adjust_the_bin2.Position = [12 295 127 28];
            app.Adjust_the_bin2.Text = 'Adjust the bin';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = YlabNanopore

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end