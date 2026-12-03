function [ans_bitstream, mean_BER] = RLS(tr_seq, tr_seq_noise_all, data_noise_all, num_blocks, L, lambda)
    data_len = size(data_noise_all, 2);
    ans_bitstream = zeros(1, data_len * 2 * num_blocks);
    BER_all = zeros(1, num_blocks);
    e_blocks = zeros(num_blocks, length(tr_seq));
    all_y = zeros(num_blocks, data_len);
    all_y_tr = zeros(num_blocks, length(tr_seq)*0.8);
    for i = 1:num_blocks
        [f_weights, BER, e, y_tr] = RLS_training_mode(tr_seq, tr_seq_noise_all(i, :), L, lambda);
        all_y_tr(i,:) = y_tr;
        e_blocks(i, :) = e'; % e
        BER_all(i) = BER;
        [z, y] = RLS_desicion_mode(data_noise_all(i, :), f_weights);
        all_y(i,:) = y;
        ans_bitstream((i-1)*data_len*2 + 1 : i*data_len*2) = reshape(z', 1, [])';
    end

    visualization(reshape(all_y_tr', 1, [])', reshape(all_y', 1, [])', mean(e_blocks,1))
    mean_BER = mean(BER_all);
    disp(['BER: ', num2str(mean_BER)])
    disp(' ')

end


function [f_weights, BER, e, y_tr] = RLS_training_mode(d, x, L, lambda)
    % RLS training mode
    % Input:
    %   d: Desired signal
    %   x: Noisy signal
    %   L: Filter length
    %   lambda: Forgetting factor
    % Output:
    %   f_weights: filter coefficients
    
    % init param
    N = length(d);
    f_weights = zeros(L, 1);
    R_inverse = 1e3 * eye(L);
    x_buffer = zeros(L, 1);
    y = zeros(1, N);
    e = zeros(1, N);
    
    % RLS training mode
    for n = 1:N
        x_buffer = [x(n); x_buffer(1:end-1)];
        y(n) = f_weights' * x_buffer;
        error = d(n) - y(n);
        alpha = 1 / (lambda + x_buffer' * R_inverse * x_buffer);
        f_weights = f_weights + alpha * error' * R_inverse * x_buffer;
        R_inverse = (R_inverse - alpha * R_inverse * x_buffer * (x_buffer') * R_inverse) / lambda;
        e(n) = error * error';
    end
    % Drop the first 20% of samples so the unconverged part is not counted in the BER
    num_samples = length(y);
    num_remove = floor(num_samples * 0.2);
    [~, BER] = calculate_ser_ber(y(num_remove+1:end), d(num_remove+1:end));

    y_tr = y(num_remove+1:end);
end

function [z, y] = RLS_desicion_mode(x, f_weights)
    % RLS desicion_mode
    % Input:
    %   x: Noisy signal
    % Output:
    %   z: Recovered signal (bits)
    
    % init param
    L = length(f_weights);
    N = length(x);
    x_buffer = zeros(L, 1);
    y = zeros(1, N);
    % RLS desicion_mode
    for n = 1:N
        x_buffer = [x(n); x_buffer(1:end-1)];
        y(n) = f_weights' * x_buffer;
    end
    z = de2bi(pskdemod(y, 4, pi/4, "gray"), log2(4));
end
