% FitGammaDemo.
%
% 측정한 감마 데이터에 여러 함수를 피팅할 때 FitGamma 함수를 어떻게 사용하는지 보여줍니다.
% 보통 전체 감마 테이블을 생성하는 보정 스크립트에서 FitGamma를 호출합니다.
%
% NOTE: FitGamma는 MATLAB Optimization Toolbox를 사용합니다.
%
% NOTE: 이제 FitGamma는 다소 구식입니다. 보통은 CalibrateFitGamma 함수를 통해
% 호출합니다. 그 함수는 피팅 옵션이 더 많지만, 우리 보정 구조체(calibration structure)에
% 더 밀접하게 연결되어 있습니다.
%
% 함께 참고: RefitCalGamma, CalibrateFitGamma, FitGamma.
%
% 8/7/00  dhb  Wrote it.
% 3/5/05  dhb  A few more tests.
% 6/5/10  dhb  Made sure this still runs OK.  A few small tweaks.

% 초기화
clear; close all

% 전형적인 감마 함수 데이터입니다.
% 피팅이 더 흥미롭도록 데이터의 일부만 사용합니다.
% FitGamma는 최대 장치 입력(여기서는 255)에 대한 출력을
% 측정했다고 가정합니다. 또한 입력 0에 대한 출력이 정의상 0이 되도록
% 측정값에서 암전(dark) 성분을 뺀 것으로 가정합니다. 주변광(flare)
% 보정은 우리 코드에서 감마 보정과 별도로 처리합니다.
typicalGammaInput = [7	15	22	29	36	44	51	58	66	73	80	87 ...
    95	102	109	117	124	131	138	146	153	160	168	175	...
    182	189	197	204	211	219	226	233	240	248	255]'/255;
typicalGammaData = [0.00185045	0.00487599	0.00887364	0.0139455	0.0198809	...
    0.028367	0.0375484	0.0478407	0.0618163	0.0750891	0.090624	...
    0.106427	0.127097	0.146463	0.167736	0.193906	0.21841	...
    0.245344	0.272638	0.307377	0.338154	0.373123	0.411352	...
    0.449246	0.487839	0.528577	0.576434	0.621044	0.668951	...
    0.722544	0.772606	0.824269	0.880795	0.939194	1]';

% 데이터를 그래프로 표시
figure; clf; hold on
plot(typicalGammaInput,typicalGammaData,'+');

% 단순 감마 거듭제곱 함수 피팅
output = linspace(0,1,100)';
[simpleFit,simpleX] = FitGamma(typicalGammaInput,typicalGammaData,output,1);
plot(output,simpleFit,'r');
fprintf(1,'Found exponent %g\n\n',simpleX(1));

% 확장 감마 거듭제곱 함수 피팅.
% 여기서는 단순 함수와 동일한 피팅이 됩니다.
[extendedFit,extendedX] = FitGamma(typicalGammaInput,typicalGammaData,output,2);
plot(output,extendedFit,'g');
fprintf(1,'Found exponent %g, offset %g\n\n',extendedX(1),extendedX(2));

% FitGamma의 마지막 인자인 fitType에 다른 값을 전달하면 다른 매개변수
% 형태로 피팅하거나 데이터를 스플라인(spline)으로 맞출 수 있습니다.
% 자세한 내용은 "help FitGamma"를 참고하세요. fitType을 0으로 두고
% FitGamma를 호출하면 모든 형태로 피팅해 보고 어떤 형태가 가장
% 작은 피팅 오차를 내는지 알려줍니다.
% 데이터를 그래프로 표시
figure; clf; hold on
plot(typicalGammaInput,typicalGammaData,'+');
for i = 1:7
    theFit(:,i) = FitGamma(typicalGammaInput,typicalGammaData,output,i); %#ok<SAGROW>
end
plot(output,theFit,'.','MarkerSize',2);
fprintf('\n');
theFit0 = FitGamma(typicalGammaInput,typicalGammaData,output,0);
plot(output,theFit0,'r');

% 재미 삼아 확장 피팅의 매개변수로 감마 함수를 역변환(invert)해 볼 수
% 있습니다. 역변환은 완벽하지 않으며, 특히 낮은 입력 쪽에서 그렇습니다.
% 그 부분의 피팅이 완벽하지 않기 때문입니다. 감마 함수가 매우 평평하기
% 때문에 피팅의 작은 오차가 입력 공간에서 역변환 결과를 볼 때
% 증폭됩니다. 반대로 그 평평함 덕분에 역변환 오차로 인해 실제
% 디스플레이에서 생기는 오차는 작습니다.
%
% 다른 매개변수 피팅에 대해서는 현재 해석적 역함수가 구현되어 있지
% 않습니다. 보통 실제 보정 루틴에서는 역테이블 조회(inverse table lookup)로
% 역변환을 수행합니다.
maxInput = max(typicalGammaInput);
invertedInput = InvertGammaExtP(extendedX,maxInput,typicalGammaData);
figure; clf; hold on
plot(typicalGammaInput,invertedInput,'r+');
axis('square');
axis([0 maxInput 0 maxInput]);
plot([0 maxInput],[0 maxInput],'r');

% OS 9에는 행렬을 클립보드로 복사하는 CopyText 함수가 있었습니다.
% OS/X에서는 없어졌지만, 어떤 변수들이 중요한지 기록으로 남기기 위해
% 여기에 코드를 남겨 두었습니다.
% CopyText([typicalGammaInput,typicalGammaData]);
% CopyText([output,extendedFit]);
