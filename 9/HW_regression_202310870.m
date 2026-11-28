clear all; close all; clc;

DATA = readmatrix('auto-mpg_ex.csv');
% 1열: mpg (연비), 2열: disp (배기량), 3열: hp (마력), 4열: wt (무게), 5열: accler (가속)

idx = find(DATA(:,3) <= 45);
length(idx)

% 종속변수 만들기
y = DATA(idx,1);

% 독립변수 만들기
x = DATA(idx,2:5);

% 그림 여러개 그려보기
figure;
subplot(2,2,1); plot(x(:,1), y, 'ro'); xlabel('배기량'); ylabel('연비');
subplot(2,2,2); plot(x(:,2), y, 'ro'); xlabel('마력');   ylabel('연비');
subplot(2,2,3); plot(x(:,3), y, 'ro'); xlabel('무게');   ylabel('연비');
subplot(2,2,4); plot(x(:,4), y, 'ro'); xlabel('가속');   ylabel('연비');
corrcoef([x, y])

% 단계적 선택법 (stepwise)

mdl = stepwiselm(x, y);
disp(mdl)
tmp = mdl.Coefficients
w = tmp.Variables

% 추정 결과 만들어 보기 & 그려보기
y_est = w(1,1) + w(2,1)*x(:,1) + w(3,1)*x(:,2) + w(4,1)*x(:,3) + w(5,1)*x(:,1).*x(:,3);
a = max(abs(y_est - predict(mdl, x))) %0과 가까울수록 올바른 추정

figure;
plot(y, y_est, 'ro'); xlabel('실제연비'); ylabel('추정연비');  xlim([5 40]); ylim([5 40]);
hold on; plot([5 40], [5 40], 'k--');   % y=x 기준선

% 오차 지표
error_1 = mean(abs(y-y_est)); % MAE / 오차 절댓값의 평균
error_2 = 100*mean(abs(y-y_est)./y); % %error / 오차를 실제값으로 나눈 상대 오차의 평균
error_3 = sqrt(mean((y-y_est).^2)); % RMSE: root mean square error / 오차를 제곱해서 평균 낸 뒤 제곱근을 씌운 값 / 크게 빗나간 점이 있으면 MAE보다 커짐

% 모델 설명력
R2 = mdl.Rsquared.Ordinary % 연비의 변동 중 모델이 설명하는 비율. 쓸모없는거 넣어도 올라감.
R2adj = mdl.Rsquared.Adjusted % 의미 없는 변수 넣으면 오히려 떨어짐