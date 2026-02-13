%% mul noise
clear all;
addpath("H:\noise_estimation\mul_noise\function");

imgfile="H:\noise_estimation\mul_noise\test004.png";

patchsize=7;

sigw0 = 22; % Additive noise level

sigu0 = 0.5;% % Multiplicative noise level

img = double((imread(imgfile)));

tic
[sigw, sigu,noise_img] =NoiseEstimate_own_im_mul(img,sigw0,sigu0,patchsize);
toc

fprintf('True additive noise level is: %5.4f, The estimated additive noise level is %5.7f \n', sigw0, sigw);
fprintf('True multiplicative noise level is: %5.4f, The estimated multiplicative noise level is %5.7f \n', sigu0, sigu);

% imshow(noise_img,[])

