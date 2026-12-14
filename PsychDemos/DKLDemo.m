% DKLDemo
%
% DKL 색공간(color space) 루틴을 사용하는 방법을 시연합니다.
% DKL 등휘도 평면(isoluminant plane) 그림을
% figure 창에 생성합니다. 이 그림은 보정되지 않은 상태입니다.
%
% 이미지 크기와, 이 공간을 정의하는 데 사용할 cone/luminance
% 데이터를 선택할 수 있습니다.
%
% 4/9/05	dhb		Wrote it.
% 5/26/11   dhb     Updated to use PTB3TestCal, SetSensorColorSpace
%           dhb     Remove OS9 option.
% 4/13/17   dhb     Switch default cone type to Stockman-Sharpe.
%                   Demonstrate conversion from cone contrast coords to
%                   DKL, code at end.
% 8/21/21   dhb     Added a few more checks and comments.  Made some of the
%                   numbers less generic, on the view that testing is more
%                   robust in such cases.
% 4/13/22   dhb     Fixed unfinished comment, added numerical check of
%                   agreement at end.

%% 초기화
clear; close all

%% 매개변수 정의. 이미지 크기는 홀수여야 합니다.
imageSize = 513;
whichCones = 'StockmanSharpe';

% 스펙트럼 데이터를 불러오고 보정 파일을 설정합니다
switch (whichCones)
	case 'SmithPokorny'
		load T_cones_sp
		load T_xyzJuddVos
		S_cones = S_cones_sp;
		T_cones = T_cones_sp;
		T_Y = 683*T_xyzJuddVos(2,:);
		S_Y = S_xyzJuddVos;
		T_Y = SplineCmf(S_Y,T_Y,S_cones);
	case 'StockmanSharpe'
		load T_cones_ss2
		load T_ss2000_Y2
		S_cones = S_cones_ss2;
		T_cones = T_cones_ss2;
		T_Y = 683*T_ss2000_Y2;
		S_Y = S_ss2000_Y2;
		T_Y = SplineCmf(S_Y,T_Y,S_cones);
    otherwise
        error('Unknown cone fundamentals specified')
end
cal = LoadCalFile('PTB3TestCal');
calLMS = SetSensorColorSpace(cal,T_cones,S_cones);
calLMS = SetGammaMethod(calLMS,1);
calLum = SetSensorColorSpace(cal,T_Y,S_Y);

%% 배경 정의. 여기서는 모니터의 중간 지점에
% 가까운 값을 사용합니다.
bgLMS = PrimaryToSensor(calLMS,[0.4 0.5 0.3]');

%% 기본 변환 행렬. ComputeDKL_M()이 계산을 담당합니다.
%
% 증분(incremental) cone 좌표와
% DKL 좌표(Lum, RG, S) 사이를 변환하는 행렬을 구합니다.
[M_ConeIncToDKL,LMLumWeights] = ComputeDKL_M(bgLMS,T_cones,T_Y);
M_DKLToConeInc = inv(M_ConeIncToDKL);

%% DKL 방향에 해당하는 증분 cone 방향을 찾습니다.
lumConeInc = M_DKLToConeInc*[1 0 0]';
rgConeInc = M_DKLToConeInc*[0 1 0]';
sConeInc = M_DKLToConeInc*[0 0 1]';

% 이 방향들은 ComputeDKL_M이 행렬 M을 스케일하는 방식대로 단위 pooled
% cone contrast를 가져야 합니다(마지막으로 확인했을 때 실제로도 그랬습니다).
lumPooled = norm(lumConeInc ./ bgLMS);
rgPooled = norm(rgConeInc ./ bgLMS);
sPooled = norm(sConeInc ./ bgLMS);
fprintf('Pooled cone contrast for unit DKL directions with initial scaling: %0.3g %0.3g %0.3g\n', ...
    lumPooled, rgPooled, sPooled);

% ComputeDKL_M이 구현한 pooled cone contrast 스케일링 관례도 괜찮지만,
% 단위 변화(unit step)가 모니터 gamut 안에 딱 들어오도록 하는 등
% 다른 방식으로 스케일하고 싶을 수도 있습니다. 여기서는 rg와 s 방향에
% 대해 이런 스케일 factor를 계산합니다. 이 작업은 MaximizeGamutContrast
% 루틴이 수행합니다.
bgPrimary = SensorToPrimary(calLMS,bgLMS);
rgPrimaryInc = SensorToPrimary(calLMS,rgConeInc+bgLMS)-bgPrimary;
sPrimaryInc = SensorToPrimary(calLMS,sConeInc+bgLMS)-bgPrimary;
rgScale = MaximizeGamutContrast(rgPrimaryInc,bgPrimary);
sScale = MaximizeGamutContrast(sPrimaryInc,bgPrimary);
rgConeInc = 0.95*rgScale*rgConeInc;
sConeInc = 0.95*sScale*sConeInc;

% rg와 s 방향으로 단위 변위(unit excursion)에 해당하는 RGB 값을 구하면
% a) 각 방향의 luminance가 같고 b) 모두 gamut 안에 있음을 확인할 수
% 있어야 합니다. 여기서 gamut 안에 있다는 것은 primary 좌표가 모두
% [0,1] 범위 안에 제한된다는 뜻입니다.
rgPlusLMS = bgLMS+rgConeInc;
rgMinusLMS = bgLMS-rgConeInc;
sPlusLMS = bgLMS+sConeInc;
sMinusLMS = bgLMS-sConeInc;
rgPlusPrimary = SensorToPrimary(calLMS,rgPlusLMS);
rgMinusPrimary = SensorToPrimary(calLMS,rgMinusLMS);
sPlusPrimary = SensorToPrimary(calLMS,sPlusLMS);
sMinusPrimary = SensorToPrimary(calLMS,sMinusLMS);
if (any([rgPlusPrimary(:) ; rgMinusPrimary(:) ; ...
		sPlusPrimary(:) ; sMinusPrimary(:)] < 0))
	fprintf('Something out of gamut low that shouldn''t be.\n');
end
if (any([rgPlusPrimary(:) ; rgMinusPrimary(:) ; ...
		sPlusPrimary(:) ; sMinusPrimary(:)] > 1))
	fprintf('Something out of gamut high that shouldn''t be.\n');
end
bgLum = PrimaryToSensor(calLum,bgPrimary);
rgPlusLum = PrimaryToSensor(calLum,rgPlusPrimary);
rgMinusLum = PrimaryToSensor(calLum,rgMinusPrimary);
sPlusLum = PrimaryToSensor(calLum,sPlusPrimary);
sMinusLum = PrimaryToSensor(calLum,sMinusPrimary);
lums = sort([bgLum rgPlusLum rgMinusLum sPlusLum sMinusLum]);
fprintf('Luminance range in isoluminant plane is %0.2f to %0.2f\n',...
	lums(1), lums(end));

%% 그림 만들기
%
% 이제 원하는 좌표를 확보했으므로 등휘도 평면(isoluminant plane)의
% 그림을 만듭니다.
[X,Y] = meshgrid(0:imageSize-1,0:imageSize-1);
X = X-(imageSize-1)/2; Y = Y-(imageSize-1)/2;
X = X/max(abs(X(:))); Y = Y/max(abs(Y(:)));
XVec = reshape(X,1,imageSize^2); YVec = reshape(Y,1,imageSize^2);
imageLMS = bgLMS*ones(size(XVec))+rgConeInc*XVec+sConeInc*YVec;
[imageRGB,badIndex] = SensorToSettings(calLMS,imageLMS);
bgRGB = SensorToSettings(calLMS,bgLMS);
imageRGB(:,find(badIndex == 1)) = bgRGB(:,ones(size(find(badIndex == 1))));
rPlane = reshape(imageRGB(1,:),imageSize,imageSize);
gPlane = reshape(imageRGB(2,:),imageSize,imageSize);
bPlane = reshape(imageRGB(3,:),imageSize,imageSize);
theImage = zeros(imageSize,imageSize,3);
theImage(:,:,1) = rPlane;
theImage(:,:,2) = gPlane;
theImage(:,:,3) = bPlane;

% 설명을 위해 이미지를 표시합니다
figure; clf; image(theImage);

%% cone contrast 좌표와 DKL 사이를 변환하려면?

% 선택적으로 cone을 스케일해서 합이 luminance가 되게 할 수도 있습니다
SCALE_LMSUMTOLUM = false;
if (SCALE_LMSUMTOLUM)
    T_cones(1,:) = T_cones(1,:)*LMLumWeights(1);
    T_cones(2,:) = T_cones(2,:)*LMLumWeights(2);
end

% 배경의 LMS 좌표를 지정합니다. 여기서는 LMS excitation이 모두 같지만
% 다른 값을 시도해 볼 수도 있습니다. cone 스케일을 바꾸는 경우, 두 가지
% 다른 cone 스케일링에서 이 벡터를 고정해 두는 것이 실제 배경을 고정하는
% 것은 아니라는 점에 유의하세요.
bgLMS = [0.2 0.3 0.25]';

% DKL로 가는 행렬을 계산합니다
[M_ConeIncToDKL,LMLumWeights] = ComputeDKL_M(bgLMS,T_cones,T_Y);

% 각 DKL 방향을 분리(isolate)해야 하는 modulation을 설정합니다.
% 등색(isochromatic) 방향은 세 cone 유형 모두 같은 contrast이므로 쉽습니다.
theBaseConeContrast = 0.5;
theIsochromaticConeContrast = [theBaseConeContrast theBaseConeContrast theBaseConeContrast]';
M_ConeContrastToConeInc = diag(bgLMS);
M_ConeIncToConeContrast = diag(1./bgLMS);
theIsochromaticDKL = M_ConeIncToDKL*M_ConeContrastToConeInc*theIsochromaticConeContrast;

% 적록(red-green) 방향은 조금 더 까다롭습니다. luminance가 서로 같고
% 반대 부호인 red/green 증분이 필요합니다. 증분은 배경에 따라 달라지므로,
% 증분에서 거꾸로 계산해 적절한 contrast를 구해야 합니다. 일반적으로
% 이 두 contrast는 서로 같지 않습니다.
relMContrast = bgLMS(1)/bgLMS(2)*LMLumWeights(1)/LMLumWeights(2);
meanRedGreenAbsConeContrast = mean([theBaseConeContrast relMContrast*theBaseConeContrast]);
theRedGreenConeContrast = [theBaseConeContrast -relMContrast*theBaseConeContrast 0]';
theRedGreenDKL = M_ConeIncToDKL*M_ConeContrastToConeInc*theRedGreenConeContrast;

% 세 번째 DKL 분리 방향도 간단합니다. S cone contrast일 뿐이기 때문입니다.
theBYConeContrast = [0 0 theBaseConeContrast]';
theBYDKL = M_ConeIncToDKL*M_ConeContrastToConeInc*theBYConeContrast;

% 스케일링 행렬을 선택해 첫 번째 DKL 축 길이가 luminance contrast,
% 두 번째는 등휘도 적록 방향의 LM contrast 평균, 세 번째는 S cone
% contrast가 되게 합니다. 지금쯤이면 이 방향들의 스케일을 정하는 방법이
% 아주 많다는 것을 눈치챘을 것입니다. 
M_scaleDKLForContrastInput = diag(1./[theIsochromaticDKL(1)/theBaseConeContrast theRedGreenDKL(2)/meanRedGreenAbsConeContrast theBYDKL(3)/theBaseConeContrast]);
M_coneContrastToDKL = M_scaleDKLForContrastInput*M_ConeIncToDKL*M_ConeContrastToConeInc;

% 전체 스케일링을 검증합니다. 결과는 대각 행렬이어야 하며, 첫 번째와
% 세 번째 항목은 base contrast, 가운데 항목은 등휘도 적록 cone
% contrast의 평균과 같아야 합니다.
theDKLFromConeContrasts = M_coneContrastToDKL*[theIsochromaticConeContrast theRedGreenConeContrast theBYConeContrast];

% 분리 방향을 구합니다.
M_DKLToConeContrast = inv(M_coneContrastToDKL);

% 분리 방향에 대한 회귀(regression)가 예상대로 동작하는지 확인합니다.
% 여기서 출력은 바로 위에서 변수 theDKLFromConeConrasts에 담은 값과
% 일치해야 하며, 실제로 매우 우수한 tolerance로 일치합니다.
theDKLFromConeContrastsCheck = M_DKLToConeContrast\[theIsochromaticConeContrast theRedGreenConeContrast theBYConeContrast];
if (max(abs(theDKLFromConeContrastsCheck(:)-theDKLFromConeContrasts(:))) > 1e-6)
    error('Unexpected difference in check values');
end

