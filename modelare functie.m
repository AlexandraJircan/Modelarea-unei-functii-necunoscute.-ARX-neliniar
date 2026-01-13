close all
clear
clc
load("proj_fit_36.mat");

m = 30;
%%
figure;
plot(id.u);
figure
plot(id.y);
%%
title('Datele de identificare');
N1 = length(id.u);
N2 = length(id.y);
N3 = length(val.u);
N4 = length(val.y);
MSEID = zeros(1,m);
MSEVAL = zeros(1,m);
cmmMSE = 100;
cmmMSEm = 0;

for k=1:m
    %pentru id
    r = 1; %rand
    for i = 1:N1
        for j = 1:N2
            c = 1; %coloana
            powerx1 = 0;
            powerx2 = 0;
            maxpowerx2 = k;
            while (powerx1 <= k)
                if(powerx2 > maxpowerx2)
                    powerx2 = 0;
                    powerx1 = powerx1 + 1;
                    maxpowerx2 = maxpowerx2 - 1;
                end
                PhiID(r,c) = id.u(i)^powerx1 * id.y(j)^powerx2;
                powerx2 = powerx2 + 1;
                c = c + 1;
            end
            r = r + 1;
        end
    end
    %pentru val
    r = 1;
    for i = 1:N3
        for j = 1:N4
            c = 1; %coloana
            powerx1 = 0;
            powerx2 = 0;
            maxpowerx2 = k;
            while (powerx1 <= k)
                if(powerx2 > maxpowerx2)
                    powerx2 = 0;
                    powerx1 = powerx1 + 1;
                    maxpowerx2 = maxpowerx2 - 1;
                end
                PhiVAL(r,c) = val.u(i)^powerx1 * val.y(j)^powerx2;
                powerx2 = powerx2 + 1;
                c = c + 1;
            end
            r = r + 1;
        end
    end

    TetaID = PhiID \ id.y;
    YhatID = PhiID * TetaID;
    

    YhatVAL = PhiVAL * TetaID;
    

%     mse_partialID=0;
%     for i=1:N1
%         for j=1:N2
%             mse_partialID=mse_partialID+abs(YhatIDReshaped(i,j)-id.Y(i,j))^2;
%         end
%     end
%     MSEID(k)=(1/(N1*N2))*mse_partialID;
% 
%     mse_partialVAL=0;
%     for i=1:N3
%         for j=1:N4
%             mse_partialVAL=mse_partialVAL+abs(YhatVALReshaped(i,j)-val.Y(i,j))^2;
%         end
%     end
%     MSEVAL(k)=(1/(N3*N4))*mse_partialVAL;
% 
%     if (cmmMSE > MSEVAL(k))
%         cmmMSE = MSEVAL(k);
%         cmmMSEm = k;
%         PhiBackupID = PhiID; %salvam Phi pt cel mai mic MSE pt a nu-l recalcula
%         PhiBackupVAL = PhiVAL;
%     end
% %subantrenare si supraantrenare
%     if (k == 2 || (k == m && cmmMSE < MSEVAL(k)))
%         figure;
%         mesh(val.X{1},val.X{2},val.Y,'EdgeColor','b');
%         hold on
%         mesh(val.X{1},val.X{2},YhatVALReshaped,'EdgeColor','r');
%         if (k == 2)
%             title('Aproximarea pentru m mic (subantrenare), m = 2');
%         else
%             title('Aproximarea pentru m mare (supraantrenare), m = ',num2str(k));
%         end
%         legend('YVAL','YhatVAL');
%         hold off
%     end
% end
% 
% figure;
% plot(1:m,MSEID,1:m,MSEVAL); title('Evolutia MSE in functie de m');
% legend('ID','VAL');
% 
% TetaID = PhiBackupID \ reshape(id.Y,[length(id.Y)^2,1]);
% 
% YhatID = PhiBackupID * TetaID;
% YhatIDReshaped = reshape(YhatID,[length(id.Y),length(id.Y)]);
% figure;
% mesh(id.X{1},id.X{2},id.Y, 'EdgeColor', 'b');
% hold on
% mesh(id.X{1},id.X{2},YhatIDReshaped, 'EdgeColor', 'r');
% title(['Aproximarea pt datele id pt m optim = ', num2str(cmmMSEm)]);
% legend('YID','YhatID');
% hold off;
% 
% YhatVAL = PhiBackupVAL * TetaID;
% YhatVALReshaped = reshape(YhatVAL,[length(val.Y),length(val.Y)]);
% figure;
% mesh(val.X{1},val.X{2},val.Y, 'EdgeColor', 'b');
% hold on
% mesh(val.X{1},val.X{2},YhatVALReshaped, 'EdgeColor', 'r');
% title(['Aproximarea pt datele val pt m optim = ', num2str(cmmMSEm)]);
% legend('YVAL','YhatVAL');
% hold off;