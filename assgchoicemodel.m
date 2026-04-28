% STTHK2133 Assignment 01 - Interactive Choice Model
clc; clear;

% 1. Setup Definitions
programmes = {'Pure Sciences', 'Applied Sciences', 'Engineering', 'Accounting', 'Management', 'Arts'};
factors = {'Interest', 'Exam Results', 'Career', 'Location', 'Fees', 'Explore'};
weights = [0.30, 0.20, 0.25, 0.10, 0.10, 0.05]; % Weights from Table 2
scores = zeros(6, 6); % Initialize an empty matrix for your inputs

fprintf('Output:\n');
fprintf('Enter ratings (1-5) for each programme:\n\n');

% 2. Interactive Input Loop
for i = 1:length(programmes)
    fprintf('--- %s ---\n', programmes{i});
    for j = 1:length(factors)
        % This line pauses and waits for your input
        scores(i,j) = input([factors{j} ': ']);
    end
    fprintf('\n');
end

% 3. Calculate Utility (V = scores * weights')
utilities = scores * weights';

% 4. Calculate Probabilities (Multinomial Logit)
exp_u = exp(utilities);
probabilities = exp_u / sum(exp_u);

% 5. Final Formatted Output
fprintf('Utility Values:\n');
disp(utilities);

fprintf('Probabilities:\n');
disp(probabilities);

[max_prob, idx] = max(probabilities);
fprintf('Most likely choice: %s\n\n', programmes{idx});
fprintf('Figure 1: Bar Chart of Probabilities of Programme Choice\n');

% 6. Visualization
figure(1);
bar(probabilities, 'FaceColor', [0.1 0.5 0.7]);
set(gca, 'XTickLabel', programmes, 'XTick', 1:6);
ylabel('Probability of Selection');
title('Predicted Choice Distribution');
grid on;
