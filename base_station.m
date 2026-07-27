clc ;
clear;
close all;

%基地台座標
BS1=[0 0];
BS2=[1732 0];
BS3=[866 1500];

%行動台
MS=[1000 1000];

figure ;
hold on;
grid on;
axis equal;
xlim([-100 1900]);
ylim([-100 1700]);

%畫基地台
plot(BS1(1),BS1(2),'rs','MarkerSize',10,'MarkerFaceColor','r');
plot(BS2(1),BS2(2),'bs','MarkerSize',10,'MarkerFaceColor','b');
plot(BS3(1),BS3(2),'gs','MarkerSize',10,'MarkerFaceColor','g');

% 畫行動台
plot(MS(1),MS(2),'ko','MarkerSize',10,'MarkerFaceColor','k');

% 顯示名稱
text(BS1(1),BS1(2)-80,'BS1');
text(BS2(1),BS2(2)-80,'BS2');
text(BS3(1),BS3(2)+80,'BS3');
text(MS(1)+30,MS(2),'MS');


% ===== 計算距離 =====
r1 = norm(MS-BS1);
r2 = norm(MS-BS2);
r3 = norm(MS-BS3);

% ===== 加入100公尺誤差 =====
error = 0;

r1 = r1 + error;
r2 = r2 + error;
r3 = r3 + error;

% ===== 畫三個距離圓 =====
theta = linspace(0,2*pi,300);

plot(BS1(1)+r1*cos(theta),BS1(2)+r1*sin(theta),'r--');
plot(BS2(1)+r2*cos(theta),BS2(2)+r2*sin(theta),'b--');
plot(BS3(1)+r3*cos(theta),BS3(2)+r3*sin(theta),'g--');

xlabel('X (m)');
ylabel('Y (m)');


% ===== AOA 48度 =====
angle = 48;     % AOA角度
L = 2500;       % 線長

x = [BS1(1), BS1(1)+L*cosd(angle)];
y = [BS1(2), BS1(2)+L*sind(angle)];

plot(x, y, 'm', 'LineWidth', 2);

% 圖例
legend('BS1','BS2','BS3','MS','r1','r2','r3','AOA 48°');

title('TOA + AOA 基地台定位');

%=========================
% TOA 三邊定位
%=========================

syms x y

eq1 = (x-BS1(1))^2 + (y-BS1(2))^2 == r1^2;
eq2 = (x-BS2(1))^2 + (y-BS2(2))^2 == r2^2;
eq3 = (x-BS3(1))^2 + (y-BS3(2))^2 == r3^2;

% 求解手機位置
sol = solve([eq1, eq2], [x, y]);

disp('估測手機位置：');
disp(sol.x);
disp(sol.y);




















