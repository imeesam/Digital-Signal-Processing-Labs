clc ;
clear all;
close all;

% h_o = 3;
h_o = 1;
x_o = 1;

% h_n = [3,2,1,-2,1,0,-4,0,3];
h_n =[3, 2, 1, -2, 1, 0, -4, 0, 3];
x_n = [1,-2,3,-4,3,2,1];

x_t = (1:length(x_n)) - x_o;
h_t = (1:length(h_n)) - h_o;

y_t = x_t(1) + h_t(1) : x_t(end) + h_t(end);

y_n = conv(x_n,h_n);
subplot 311
stem(y_t,y_n)
disp(y_n)

subplot 312
stem(x_t,x_n)
subplot 313
stem(h_t,h_n)
