clc;
clear all;
close all;
num = [1, 5, 1];
den = [1, 2, 2];
H = dfilt.df1(num, den); 
sys = tf(num, den)

figure
rlocus(sys)
sgrid
figure
bode(sys) 
figure
impulse(sys)
isstable(sys)
isfir(H) 