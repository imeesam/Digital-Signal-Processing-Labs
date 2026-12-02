clc;
clear all,
close all
num= [1, 5, 1];
den = [1,-2,1];
H = dfilt.df1(num, den);
sys = tf(num, den);


figure
pzmap (sys)
sgrid
figure
bode (sys)
isstable (sys)
isfir (H) 