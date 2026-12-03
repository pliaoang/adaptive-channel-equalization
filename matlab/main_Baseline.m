%% RLS testing
%%
clear;
load("project_data2024.mat");
% 1. Static Channel Case (ans_static_1)
% Params
tr_seq = trainseq_static_1;
tr_seq_noise_all = data_static_1(1:1000);
data_noise = data_static_1(1001:end);
num_blocks = 1;
L = 19;
lambda = 1;
ans_static_1 = RLS(tr_seq, tr_seq_noise_all, data_noise, num_blocks, L, lambda);
%%
load("project_data2024.mat");
% 1. Static Channel Case (ans_static_2)
% Params
tr_seq = trainseq_static_2;
tr_seq_noise_all = data_static_2(1:1000);
data_noise = data_static_2(1001:end);
num_blocks = 1;
L = 16; 
lambda = 1;
ans_static_2 = RLS(tr_seq, tr_seq_noise_all, data_noise, num_blocks, L, lambda);

save('ans_static.mat', 'ans_static_1', 'ans_static_2');
%%
load("project_data2024.mat");
% 2. Quasi-Static Channel Case (ans_qstatic_1)
% Params
tr_seq = trainseq_qstatic_1;
block_size = 1200;
num_blocks = length(data_qstatic_1) / block_size;
reshaped_data = reshape(data_qstatic_1.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:200);  % (200,200)
data_noise_all = reshaped_data(:, 201:end);  % (200,1000)
L = 9; 
lambda = 1;
ans_qstatic_1 = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda);
%%
load("project_data2024.mat");
% 2. Quasi-Static Channel Case (ans_qstatic_2)
% Params
tr_seq = trainseq_qstatic_2;
block_size = 1200;
num_blocks = length(data_qstatic_2) / block_size;
reshaped_data = reshape(data_qstatic_2.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:200);  % (200,200)
data_noise_all = reshaped_data(:, 201:end);  % (200,1000)
L = 2; 
lambda = 1;
ans_qstatic_2 = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda);

save('ans_qstatic.mat', 'ans_qstatic_1', 'ans_qstatic_2');
%%
load("project_data2024.mat");
% 3. Time-Varying Channel Case (ans_varying_1)
% Params
tr_seq = trainseq_varying_1;
block_size = 450;
num_blocks = length(data_varying_1) / block_size;
reshaped_data = reshape(data_varying_1.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
data_noise_all = reshaped_data(:, 51:end);  % (500,400)
L = 5; 
lambda = 1;
ans_varying_1 = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda);
%%
% 3. Time-Varying Channel Case (ans_varying_2)
% Params
tr_seq = trainseq_varying_2;
block_size = 450;
num_blocks = length(data_varying_2) / block_size;
reshaped_data = reshape(data_varying_2.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
data_noise_all = reshaped_data(:, 51:end);  % (500,450)
L = 3; 
lambda = 1;
ans_varying_2 = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda);

save('ans_varying.mat', 'ans_varying_1', 'ans_varying_2');
%% NLMS testing
%%
clear;
load("project_data2024.mat");
% 1. Static Channel Case (ans_static_1)
% Params
tr_seq = trainseq_static_1;
tr_seq_noise_all = data_static_1(1:1000);
data_noise = data_static_1(1001:end);
num_blocks = 1;
L = 12; 
alpha = 0.1;
ans_static_1 = NLMS(tr_seq, tr_seq_noise_all, data_noise, num_blocks, L, alpha);
%%
% 1. Static Channel Case (ans_static_2)
% Params
tr_seq = trainseq_static_2;
tr_seq_noise_all = data_static_2(1:1000);
data_noise = data_static_2(1001:end);
num_blocks = 1;
L = 16; 
alpha = 0.1;
ans_static_2 = NLMS(tr_seq, tr_seq_noise_all, data_noise, num_blocks, L, alpha);
save('ans_static.mat', 'ans_static_1', 'ans_static_2');

%%
clear;
load("project_data2024.mat");
% 2. Quasi-Static Channel Case (ans_qstatic_1)
% Params
tr_seq = trainseq_qstatic_1;
block_size = 1200;
num_blocks = length(data_qstatic_1) / block_size;
reshaped_data = reshape(data_qstatic_1.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:200);  % (200,200)
data_noise_all = reshaped_data(:, 201:end);  % (200,1000)
L = 4; 
alpha = 0.1;
ans_qstatic_1 = NLMS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, alpha);
%%
% 2. Quasi-Static Channel Case (ans_qstatic_2)
% Params
tr_seq = trainseq_qstatic_2;
block_size = 1200;
num_blocks = length(data_qstatic_2) / block_size;
reshaped_data = reshape(data_qstatic_2.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:200);  % (200,200)
data_noise_all = reshaped_data(:, 201:end);  % (200,1000)
L = 3; 
alpha = 0.1;
ans_qstatic_2 = NLMS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, alpha);

save('ans_qstatic.mat', 'ans_qstatic_1', 'ans_qstatic_2');
%%
clear;
load("project_data2024.mat");
% 3. Time-Varying Channel Case (ans_varying_1)
% Params
tr_seq = trainseq_varying_1;
block_size = 450;
num_blocks = length(data_varying_1) / block_size;
reshaped_data = reshape(data_varying_1.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
data_noise_all = reshaped_data(:, 51:end);  % (500,400)
L = 3; 
alpha = 0.1;
ans_varying_1 = NLMS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, alpha);
%%
% 3. Time-Varying Channel Case (ans_varying_2)
% Params
tr_seq = trainseq_varying_2;
block_size = 450;
num_blocks = length(data_varying_2) / block_size;
reshaped_data = reshape(data_varying_2.', block_size, num_blocks).';
tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
data_noise_all = reshaped_data(:, 51:end);  % (500,450)
L = 5; 
alpha = 0.09;
ans_varying_2 = NLMS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, alpha);

save('ans_varying.mat', 'ans_varying_1', 'ans_varying_2');



% %% RLS param selecting
% clear;
% load("project_data2024.mat");
% % Initialize parameters
% tr_seq = trainseq_varying_2;
% block_size = 450;
% num_blocks = length(data_varying_2) / block_size;
% reshaped_data = reshape(data_varying_2.', block_size, num_blocks).';
% tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
% data_noise_all = reshaped_data(:, 51:end);  % (500,400)
% 
% % set param
% L_values = 1:1:10;
% lambda_values = 0.95:0.01:1;
% 
% BER_results = zeros(length(L_values), length(lambda_values)); % store the BER
% 
% % Grid Search
% for i = 1:length(L_values)
%     L = L_values(i); % current L
%     for j = 1:length(lambda_values)
%         lambda = lambda_values(j); % current parameter
% 
%         % run RLS
%         [output, BER] = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda);
% 
%         % store the BER
%         BER_results(i, j) = BER;
%     end
% end
% 
% 
% % Find the best L and lambda
% [min_BER, idx] = min(BER_results(:)); % index of the minimum BER
% [best_L_idx, best_lambda_idx] = ind2sub(size(BER_results), idx); % linear index to subscripts
% best_L = L_values(best_L_idx);
% best_lambda = lambda_values(best_lambda_idx);
% 
% % Show results
% fprintf('Best filter length L: %d\n', best_L);
% fprintf('Best lambda: %.4f\n', best_lambda);
% fprintf('Best BER: %.4f\n', min_BER);
% 
% figure;
% imagesc(lambda_values, L_values, log10(BER_results)); % log10 for contrast
% colorbar;
% xlabel('Lambda');
% ylabel('Filter Length L');
% title('Grid Search for L and Lambda (Log Scale)');
% set(gca, 'YDir', 'normal');
% 
% 
% %% NLMS param selecting
% clear;
% load("project_data2024.mat");
% 
% % Initialize parameters
% tr_seq = trainseq_varying_2;
% block_size = 450;
% num_blocks = length(data_varying_2) / block_size;
% reshaped_data = reshape(data_varying_2.', block_size, num_blocks).';
% tr_seq_noise_all = reshaped_data(:, 1:50);  % (500,50)
% data_noise_all = reshaped_data(:, 51:end);  % (500,400)
% 
% % Search range
% L_values = 1:1:10; % filter length L
% alpha_values = [0.001, 0.05, 0.1]; % step size alpha
% 
% % Initialize the result matrix
% BER_results = zeros(length(L_values), length(alpha_values)); % store the result
% 
% % Grid search
% for i = 1:length(L_values)
%     L = L_values(i); % current L
%     for j = 1:length(alpha_values)
%         alpha = alpha_values(j); % current parameter
% 
%         % run NLMS
%         [output, BER] = NLMS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, alpha);
% 
%         % store the BER
%         BER_results(i, j) = BER;
%     end
% end
% 
% % Find the best L and alpha
% [min_SER, idx] = min(BER_results(:)); % index of the minimum BER
% [best_L_idx, best_lambda_idx] = ind2sub(size(BER_results), idx); % linear index to subscripts
% best_L = L_values(best_L_idx);
% best_lambda = alpha_values(best_lambda_idx);
% 
% % Show results
% fprintf('Best filter length L: %d\n', best_L);
% fprintf('Best step size alpha: %.2f\n', best_lambda);
% fprintf('Best SER: %.4f\n', min_SER);
% 
% % Visualize the results (heat map)
% figure;
% imagesc(alpha_values, L_values, log10(BER_results));
% colorbar;
% xlabel('Alpha');
% ylabel('Filter Length L');
% title('Grid Search for L and Alpha');
% set(gca, 'YDir', 'normal'); % ascending Y axis

