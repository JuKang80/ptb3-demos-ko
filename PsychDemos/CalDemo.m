% CalDemo
%
% PsychCal 보정(calibration) 구조체와 관련 루틴의 기본 사용법을 보여줍니다.
%
% 참고: PsychCal, DKLDemo, RenderDemo, DumpMonCalSpd
%
% 1/15/07   dhb     Wrote it.
% 9/27/08   dhb     Prompt for filename.  Clean up plot labels
%           dhb     Prompt for gamma method.
% 5/08/14   npc     Modifications for accessing calibration data using a @CalStruct object.
% 7/9/14    dhb     Made this work with PTB original or new object oriented
%                   calibration code (available in the BrainardLabToolbox on gitHub).
% 6/30/23   mk      Remove assumption of hardware always having a 256 slots gamma clut.
%                   It doesn't on most modern systems with modern hardware. Instead get
%                   size from gammaTable.

% 초기화
% clear; close all

% 불러오기
% 보정 파일을 불러옵니다. 지원되는 radiometer가 있다면 CalibrateMonSpd로
% 이 파일을 만들 수 있습니다.
defaultFileName = 'PTB3TestCal';
thePrompt = sprintf('Enter calibration filename [%s]: ',defaultFileName);
newFileName = input(thePrompt,'s');
if (isempty(newFileName))
    newFileName = defaultFileName;
end
fprintf(1,'\nLoading from %s.mat\n',newFileName);
cal = LoadCalFile(newFileName);
fprintf('Calibration file %s read\n\n',newFileName);
    
%% PTB와 Brainard Lab 방식 모두에서 이식성 있게 실행하는 데 필요한 값을 꺼냅니다
% (Brainard Lab 스타일 코드가 필요하다면 gitHub의 BrainardLabToolbox를
% 참고하세요).
% 보정 데이터 접근을 모두 처리할 @CalStruct 객체를 지정합니다.
if (exist('ObjectToHandleCalOrCalStruct','file'))
    [calStructOBJ, inputArgIsACalStructOBJ] = ObjectToHandleCalOrCalStruct(cal); clear 'cal';
    S               = calStructOBJ.get('S');
    P_device        = calStructOBJ.get('P_device');
    gammaInput      = calStructOBJ.get('gammaInput');
    rawGammaInput   = calStructOBJ.get('rawGammaInput');
    gammaTable      = calStructOBJ.get('gammaTable');
    rawGammaTable   = calStructOBJ.get('rawGammaTable');
    OBJStyle = true;
else
    S               = cal.S_device;
    P_device        = cal.P_device;
    gammaInput      = cal.gammaInput;
    rawGammaInput   = cal.rawdata.rawGammaInput;
    gammaTable      = cal.gammaTable;
    rawGammaTable   = cal.rawdata.rawGammaTable;
    OBJStyle = false;
    calStructOBJ = cal;
end
DescribeMonCal(calStructOBJ);

% 기기의 세 가지 primary에 대한 기본 스펙트럼 데이터를 그립니다
wls = SToWls(S);
figure; clf; hold on
plot(wls,P_device(:,1),'r');
plot(wls,P_device(:,2),'g');
plot(wls,P_device(:,3),'b');
xlabel('Wavelength (nm)');
ylabel('Power');
title('Device Primary Spectra');

% gamma 함수를 raw gamma 데이터와 함께 그립니다. 매끄러운 피팅은 보정 시점에
% 수행되며, RefitCalGamma로 다시 할 수 있습니다.
figure; clf;
subplot(1,3,1); hold on
plot(gammaInput,gammaTable(:,1),'r');
plot(rawGammaInput,rawGammaTable(:,1),'ro','MarkerFaceColor','r','MarkerSize',3);
axis([0 1 0 1]); axis('square');
xlabel('Input value');
ylabel('Linear output');
title('Device Gamma');
subplot(1,3,2); hold on
plot(gammaInput,gammaTable(:,2),'g');
plot(rawGammaInput,rawGammaTable(:,2),'go','MarkerFaceColor','g','MarkerSize',3);
axis([0 1 0 1]); axis('square');
xlabel('Input value');
ylabel('Linear output');
title('Device Gamma');
subplot(1,3,3); hold on
plot(gammaInput,gammaTable(:,3),'b');
plot(rawGammaInput,rawGammaTable(:,3),'bo','MarkerFaceColor','b','MarkerSize',3);
axis([0 1 0 1]); axis('square');
xlabel('Input value');
ylabel('Linear output');
title('Device Gamma');

%% 색상은 신경 쓰지 않고 gamma 보정하기
% gamma 테이블을 선형화하는 방법을 보여줍니다. DAC에 양자화가 없다면 이 값들은
% 완벽하게 선형화될 것입니다. 실제로는 DAC의 정밀도에 따라 선형화 결과가
% 영향을 받습니다.

% 반전(inversion) 방법을 설정합니다. 사용 가능한 방법에 대한 정보는
% SetGammaMethod를 참고하세요.
defaultGammaMethod = 0;
gammaMethod = input(sprintf('Enter gamma method [%d]:',defaultGammaMethod));
if (isempty(gammaMethod))
    gammaMethod = defaultGammaMethod;
end
if (OBJStyle)
    SetGammaMethod(calStructOBJ,gammaMethod);
else
    calStructOBJ = SetGammaMethod(calStructOBJ,gammaMethod);
end
             
% 원하는 선형 출력을 만든 뒤 변환합니다.
linearValues = ones(3,1)*linspace(0,1,size(gammaTable, 1));
clutValues = PrimaryToSettings(calStructOBJ,linearValues);
predValues = SettingsToPrimary(calStructOBJ,clutValues);

% 역방향 lookup table(CLUT)을 그래프로 그립니다.
figure; clf;
subplot(1,3,1); hold on
plot(linearValues,clutValues(1,:)','r');
axis([0 1 0 1]); axis('square');
xlabel('Linear output');
ylabel('Input value');
title('Inverse Gamma');
subplot(1,3,2); hold on
plot(linearValues,clutValues(2,:)','g');
axis([0 1 0 1]); axis('square');
xlabel('Linear output');
ylabel('Input value');
title('Inverse Gamma');
subplot(1,3,3); hold on
plot(linearValues,clutValues(3,:)','b');
axis([0 1 0 1]); axis('square');
xlabel('Linear output');
ylabel('Input value');
title('Inverse Gamma');

% 얻은 선형 값들을 그래프로 그립니다.
figure; clf;
subplot(1,3,1); hold on
plot(linearValues,predValues(1,:)','r');
axis([0 1 0 1]); axis('square');
xlabel('Desired value');
ylabel('Predicted value');
title('Gamma Correction');
subplot(1,3,2); hold on
plot(linearValues,predValues(2,:)','g');
axis([0 1 0 1]); axis('square');
xlabel('Desired value');
ylabel('Predicted value');
title('Gamma Correction');
subplot(1,3,3); hold on
plot(linearValues,predValues(3,:)','b');
axis([0 1 0 1]); axis('square');
xlabel('Desired value');
ylabel('Predicted value');
title('Gamma Correction');

%% 색 공간 변환 - CIE 1931
% 표준적인 색 변환을 어떻게 하는지 살펴봅시다.

% 색 매칭 함수(color matching function)를 고릅니다. 여기서는 CIE 1931을 쓰며,
% 휘도(luminance)가 cd/m2 단위가 되도록 단위 상수를 곱합니다.
load T_xyz1931
T_xyz = 683*T_xyz1931;
if (OBJStyle)
   SetSensorColorSpace(calStructOBJ,T_xyz,S_xyz1931);
else
    calStructOBJ = SetSensorColorSpace(calStructOBJ,T_xyz,S_xyz1931);
end

% 최소, 중간, 최대 XYZ 설정을 출력합니다. 일반적으로 보정 구조체에는 주변광
% (ambient light)이 기록되어 있어서, 최소 출력이 반드시 빛이 전혀 없는 상태는
% 아닙니다.
minXYZ = PrimaryToSensor(calStructOBJ,[0 0 0]'); minxyY = XYZToxyY(minXYZ);
midXYZ = PrimaryToSensor(calStructOBJ,[0.5 0.5 0.5]'); midxyY = XYZToxyY(midXYZ);
maxXYZ = PrimaryToSensor(calStructOBJ,[1 1 1]'); maxxyY = XYZToxyY(maxXYZ);
fprintf('Device properties in XYZ\n');
fprintf('\tMin xyY = %0.3g, %0.3g, %0.2f\n',minxyY(1),minxyY(2),minxyY(3));
fprintf('\tMid xyY = %0.3g, %0.3g, %0.2f\n',midxyY(1),midxyY(2),midxyY(3));
fprintf('\tMax xyY = %0.3g, %0.3g, %0.2f\n',maxxyY(1),maxxyY(2),maxxyY(3));

% 원하는 색도(colorimetric) 반응을 만들 실제 설정값을 찾습니다. 여기에는 두 가지
% 관점이 있다는 점을 기억하세요.
%   a) lookup table로 디스플레이를 선형화했다면, 아래에서 계산한 desiredPrimary
%   삼중값(triplet)을 framebuffer에 넘깁니다. 그러면 CLUT를 거쳐 원하는 효과가
%   만들어집니다.
%   b) CLUT를 직접 조작한다면, 지금 표시하려는 영역에 해당하는 CLUT 항목에
%   무엇이 들어가는지가 중요합니다. 이 경우에는 아래에서 계산한 desiredSettings
%   삼중값을 사용해 CLUT에 넣으면 됩니다.
% framebuffer와 lookup table의 차이가 이해되지 않는다면 다음 문헌을 읽어 보세요:
% Brainard, D. H., Pelli, D.G., and Robson, T. (2002). Display characterization.
% In the Encyclopedia of Imaging Science and Technology. J. Hornak (ed.),
% Wiley. 172-188. PDF는 http://color.psych.upenn.edu/brainard/characterize.pdf 에서
% 내려받을 수 있습니다.
desiredxyY = [0.4 0.3 40]';
desiredXYZ = xyYToXYZ(desiredxyY);
desiredPrimary = SensorToPrimary(calStructOBJ,desiredXYZ);
desiredSettings = SensorToSettings(calStructOBJ,desiredXYZ);
fprintf('To get xyY = %0.3g, %0.3g, %0.2f\n',desiredxyY(1),desiredxyY(2),desiredxyY(3))
fprintf('\tLinear weights on primaries should be %0.2g, %0.2g, %0.2g\n',desiredPrimary(1),desiredPrimary(2),desiredPrimary(3));
fprintf('\tActual settings values passed to driver (via clut) should be %0.2g, %0.2g, %0.2g\n',desiredSettings(1),desiredSettings(2),desiredSettings(3));

%% 색 공간 변환 - Cone 공간과 등휘도(isoluminance)
% 이제 cone 공간에서 몇 가지 예제를 해 봅시다. 색도 관련 내용은 DKLDemo를
% 참고하세요.

% cone 스펙트럼 민감도를 불러옵니다
load T_cones_ss2
T_cones = T_cones_ss2;
if (OBJStyle)
    SetSensorColorSpace(calStructOBJ,T_cones,S_cones_ss2);
else
    calStructOBJ = SetSensorColorSpace(calStructOBJ,T_cones,S_cones_ss2);
end

% 변조(modulation)의 기준이 되는 배경으로 모니터 white point를 선택합니다
bgPrimary = [0.55 0.45 0.5]';
bgLMS = PrimaryToSensor(calStructOBJ, bgPrimary);

% 변조 방향을 고릅니다. [0 1 0]은 M cone만 분리합니다.
directionLMS = [0 1 0]';

% 이 방향으로 gamut 안에서 가능한 최대 변조를 계산합니다. primary 색 공간에서
% 계산하는 것이 가장 좋습니다. 아래 계산은 주변광이 0이 아니거나 배경이 기기
% 공간의 한가운데에 있지 않은 경우에도 동작합니다.
%
% 그 결과로 얻는 변조 +/- gamutScalar*directionLMS는 배경을 중심으로 대칭이며,
% 배경에서 gamut의 경계까지 정확히 도달합니다.
targetLMS       = bgLMS+directionLMS;             
targetPrimary   = SensorToPrimary(calStructOBJ, targetLMS);
directionPrimary= targetPrimary-bgPrimary;
gamutScalar     = MaximizeGamutContrast(directionPrimary,bgPrimary);
minLMS          = bgLMS-gamutScalar*directionLMS;
maxLMS          = bgLMS+gamutScalar*directionLMS;

minPrimary      = SensorToPrimary(calStructOBJ,  minLMS);
maxPrimary      = SensorToPrimary(calStructOBJ,  maxLMS);
minSettings     = SensorToSettings(calStructOBJ, minLMS);
maxSettings     = SensorToSettings(calStructOBJ, maxLMS);

contrastLMS1    = (maxLMS-bgLMS)./bgLMS;
contrastLMS2    = (maxLMS-minLMS)./(maxLMS+minLMS);
fprintf('Primary values at low edge of moduluation: %0.2f %0.2f %0.2f\n',minPrimary(1),minPrimary(2),minPrimary(3));
fprintf('Primary values at high edge of moduluation: %0.2f %0.2f %0.2f\n',maxPrimary(1),maxPrimary(2),maxPrimary(3));
fprintf('Cone contrast of modulation: %0.2f, %0.2f %0.2f\n',contrastLMS1(1),contrastLMS1(2),contrastLMS1(3));
if (max(abs(contrastLMS1-contrastLMS2)) > 1e-12)
    fprintf('Uh-oh, two ways of computing contrast don''t agree.\n');
end




