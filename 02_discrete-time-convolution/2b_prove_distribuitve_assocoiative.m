clc ;
clear all;
close all;

h_o = 1;
x_o1 = 1;
x_o2 = 3;

h_n =[3, 2, 1, -2, 1, 0, -4, 0, 3];
x_n1 = [0,0,1,0,0];
x_n2 = [4,5,3,2,2];

x_t1 = (1:length(x_n1)) - x_o1;
h_t = (1:length(h_n)) - h_o;
x_t2 = (1:length(x_n2)) - x_o2;


y_t = x_t1(1) + h_t(1) + x_t2(1) : x_t1(end) + h_t(end) + x_t2(end) ;

y_n = conv(conv(x_n1,h_n),x_n2);
y_an = conv(x_n1,conv(x_n2,h_n));
subplot 211
stem(y_t,y_n)
disp(y_n)

subplot 212
stem(y_t,y_an)
