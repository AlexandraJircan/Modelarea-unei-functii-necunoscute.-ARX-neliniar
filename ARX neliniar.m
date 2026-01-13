close all;
clear;
clc;
load("iddata-04.mat");

function puteri = generare_puteri(na_nb,m,nr_coloane)

% Initializare vector numere
puteri_vector = zeros(1,nr_coloane);
j = 1;

% Calculul numerelor cu o functie recursiva
recursiv(0,0,0);

    function recursiv(numarul,nr_cifre,sum_cifr)
        if sum_cifr > m
            return;
        end
        if nr_cifre == na_nb
            puteri_vector(j) = numarul;
            j = j + 1;
            return;
        end
        for k = 0:m
            recursiv(numarul*10+k,nr_cifre+1,sum_cifr+k);
        end
    end

% Despartirea numerelor in cifre
puteri = zeros(nr_coloane,na_nb);
    for i = 1:nr_coloane
        for j = na_nb:-1:1
            puteri(i,j) = mod(puteri_vector(i),10);
            puteri_vector(i) = int64(puteri_vector(i) / 10);
        end
    end

end

function MSE = calcul_mse(y,y_hat)
sum = 0;
for i = 1:length(y)
    sum = sum + (y(i) - y_hat(i))^2;
end
MSE = 1/length(y)*sum;
end

function C = combinatie(na_nb,m)
a = 1;
b = 1;
c = 1;
for i = 1:na_nb+m
    a = a * i;
end
for i = 1:m
    b = b * i;
end
for i = 1:na_nb
    c = c * i;
end
C = a/b/c;
end

na = 1;
nb = 4;
m = 2;
na_nb = na + nb;
t_id = id_array(:,1);
u_id = id_array(:,2);
y_id = id_array(:,3);
N_id = length(y_id);
t_val = val_array(:,1);
u_val = val_array(:,2);
y_val = val_array(:,3);
N_val = length(y_val);

% Generare regresori/ Predictie
nr_coloane = combinatie(na_nb,m);
puteri = generare_puteri(na_nb,m,nr_coloane);
phi_id = zeros(N_id,nr_coloane);
for k = 2:N_id
    y_u_k = zeros(1,na+nb);
    for i = 1:na+nb
        if i <= na && k - i > 0
            y_u_k(i) = y_id(k-i);
        end
        if i > na && k - i + na > 0
            y_u_k(i) = u_id(k-i+na);
        end
    end
    for i = 1:nr_coloane
        produs = 1;
        for j = 1:na+nb
            produs = produs * y_u_k(j)^puteri(i,j);
        end
        phi_id(k,i) = produs;
    end
end

Teta = phi_id \ y_id;

y_id_pred = phi_id * Teta;
MSE_y_id_pred = calcul_mse(y_id,y_id_pred);

figure;
plot(t_id,y_id);
hold on;
plot(t_id,y_id_pred);
grid on;
title('Y id predictie, MSE = ', num2str(MSE_y_id_pred));
legend('y id','y id pred');

phi_val = zeros(N_val,nr_coloane);
for k = 2:N_val
    y_u_k = zeros(1,na+nb);
    for i = 1:na+nb
        if i <= na && k - i > 0
            y_u_k(i) = y_val(k-i);
        end
        if i > na && k - i + na > 0
            y_u_k(i) = u_val(k-i+na);
        end
    end
    for i = 1:nr_coloane
        produs = 1;
        for j = 1:na+nb
            produs = produs * y_u_k(j)^puteri(i,j);
        end
        phi_val(k,i) = produs;
    end
end

y_val_pred = phi_val * Teta;
MSE_y_val_pred = calcul_mse(y_val,y_val_pred);

figure;
plot(t_val,y_val);
hold on;
plot(t_val,y_val_pred);
grid on;
title('Y val predictie, MSE = ', num2str(MSE_y_val_pred));
legend('y val','y val pred');

% Simulare
y_id_s = zeros(1,N_id);
for k = 2:N_id
    y_u_k = zeros(1,na+nb);
    for i = 1:na+nb
        if i <= na && k - i > 0
            y_u_k(i) = y_id_s(k-i);
        end
        if i > na && k - i + na > 0
            y_u_k(i) = u_id(k-i+na);
        end
    end
    for i = 1:nr_coloane
        produs = 1;
        for j = 1:na+nb
            produs = produs * y_u_k(j)^puteri(i,j);
        end
        y_id_s(k) = y_id_s(k) + Teta(i) * produs;
    end
end

MSE_y_id_s = calcul_mse(y_id,y_id_s);

figure;
plot(t_id,y_id);
hold on;
plot(t_id,y_id_s);
grid on;
title('Y id simulat, MSE = ', num2str(MSE_y_id_s));
legend('y id','y id s');

y_val_s = zeros(1,N_val);
for k = 2:N_val
    y_u_k = zeros(1,na+nb);
    for i = 1:na+nb
        if i <= na && k - i > 0
            y_u_k(i) = y_val_s(k-i);
        end
        if i > na && k - i + na > 0
            y_u_k(i) = u_val(k-i+na);
        end
    end
    for i = 1:nr_coloane
        produs = 1;
        for j = 1:na+nb
            produs = produs * y_u_k(j)^puteri(i,j);
        end
        y_val_s(k) = y_val_s(k) + Teta(i) * produs;
    end
end

MSE_y_val_s = calcul_mse(y_val,y_val_s);

figure;
plot(t_val,y_val);
hold on;
plot(t_val,y_val_s);
grid on;
title('Y val simulat, MSE = ', num2str(MSE_y_val_s));
legend('y val','y val s');
