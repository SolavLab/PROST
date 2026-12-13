function figure_path = figures_path(figures_folder, sub_folder)
% FIGURE_PATH = FIGURES_PATH(FIGURES_FOLDER, SUB_FOLDER)
% The folder a plot method saves its figures in: <figures_folder>/<sub_folder>,
% or <toolbox root>/figures/ROS Analysis/<sub_folder> when figures_folder is "".
% The toolbox root is that of the PROST package on the MATLAB path, so it is
% never stale, whatever folder a saved PROSTAnalyzer object was created in.
% Input :
%   figures_folder - the figures_folder save option of the plot method.
%   sub_folder - the plot method's sub-folder, e.g. "Stat Plots".
% Output :
%   figure_path - the folder to save the figures in.

    if figures_folder == ""
        % <root>/+PROST/@PROSTAnalyzer/PROSTAnalyzer.m
        toolbox_root = fileparts(fileparts(fileparts(which("PROST.PROSTAnalyzer"))));
        figures_folder = fullfile(toolbox_root, "figures", "ROS Analysis");
    end
    figure_path = fullfile(figures_folder, sub_folder);
end
