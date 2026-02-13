clc; clear; close all;

addpath("H:\noise_estimation\noise_type\function");

test_folder = 'H:\noise_estimation\noise_type\test_image\';
img_files = dir(fullfile(test_folder,'*.PNG'));

%% noise level
add_range = 34.1;
mul_range = 2;

fprintf('test noise type：\n');
fprintf('  add_noise sigma_add ∈ [%d, %d]\n', add_range(1), add_range(end));
fprintf('  mul_noise sigma_mul ∈ [%g, %g]\n\n', mul_range(1), mul_range(end));

%% test
model_name = 'RF';
fprintf('============================================\n');
fprintf('test model：%s\n', model_name);

per_image_time = zeros(length(img_files),1);
per_image_acc  = zeros(length(img_files),1);

detail_img  = {}; detail_true = []; detail_pred = [];

for k = 1:length(img_files)

    img_path = fullfile(test_folder, img_files(k).name);
    img = double(imread(img_path));

    img_correct = 0;
    img_total   = 0;

    t_start = tic;  

    for sigma_add = add_range
        for sigma_mul = mul_range

            % noisy image
            noisy = img ...
                + sigma_add * randn(size(img)) ...
                + sigma_mul * randn(size(img)) .* img;

            true_label = double(sigma_mul > 0);

            % extract features and noise type
            [pred_label, label] = data_extract_features(noisy);

            img_correct = img_correct + (pred_label == true_label);
            img_total   = img_total + 1;

            % detail
            detail_img{end+1,1}  = img_files(k).name;
            detail_true(end+1,1) = true_label;
            detail_pred(end+1,1) = pred_label;
        end
    end

    elapsed_time = toc(t_start);

    per_image_time(k) = elapsed_time / img_total;
    per_image_acc(k)  = img_correct / img_total * 100;

    fprintf('  image %-15s | Acc = %5.2f %% | Time = %.4f s/sample\n', ...
        img_files(k).name, per_image_acc(k), per_image_time(k));
end




