clear;
addpath("H:\noise_estimation\add_noise\function")
rand ('seed', 0 );
img = double(imread("H:\noise_estimation\add_noise\test004.png"));
level = 46.25;
patch=7;

noisy_img = img + randn(size(img)) * level;
tic
[elevel] = NoiseEstimate_own_im(noisy_img,patch);
toc
 
fprintf('True noise level is: %5.4f, The estimated noise level is %5.7f \n', level, elevel);
