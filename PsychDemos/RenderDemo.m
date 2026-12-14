% RenderDemo
%
% 원하는 CIE xyY 좌표의 균일한 색 패치를 만드는 간단한 작업을 위한
% 캘리브레이션(calibration) 인터페이스를 보여 줍니다.
%
% 계산은 현재 PTB 데모 캘리브레이션 파일을 기준으로 수행됩니다.
%
% 이 데모는 이를 구현하는 여러 가지 방법을 순서대로 보여 줍니다. 순수하게
% Matlab에 기반한 방법에서 시작해 점점 더 고급 방법으로 나아갑니다. 마지막
% 데모에서는 이를 자동으로, 그리고 그래픽 하드웨어 가속으로 수행하는 방법을
% 보여 줍니다.
%
% Demo 1:
%
% RGB 값은 감마 보정되어 있으며 [0,1] 범위에 있습니다. 값에 0이나 1이
% 포함되어 있으면 요청한 xyY 좌표가 색역(gamut)을 벗어났을 수 있습니다.
%
% MATLAB figure 창에 균일한 색 패치를 표시합니다. 이 방법은 표시 제어가 잘
% 되지는 않지만, 캘리브레이션 파일이 디스플레이를 합리적으로 잘 설명한다면
% 패치 색감을 어느 정도 가늠할 수 있게 해 줍니다.
%
% 바로 뒤이어 같은 색 패치를 PTB onscreen 창에 표시하며, 캘리브레이션 측정
% 때 사용한 것과 같은 감마 테이블을 로드합니다. 이렇게 하면 정확한 자극을
% 렌더링할 수 있습니다.
%
% Demo 2: Demo 1과 같지만, onscreen 창에 표시하고 그래픽 카드에 로드한
% 적절한 역감마 룩업 테이블(inverse gamma lookup table)을 통해 감마 보정을
% 수행합니다. 즉, SensorToSettings() 루틴으로 비선형화된 디스플레이에 자극을
% 맞추는 대신 선형화된 디스플레이에 표시합니다.
%
% 마지막 두 데모인 Demo 3와 Demo 4는 비교적 최신 그래픽 카드가 필요하며,
% 모든 색 공간 변환과 캘리브레이션된 표시를 그래픽 카드에서 자동으로,
% 하드웨어 가속으로 수행합니다. NVidia GeForce-8000 이상, AMD Radeon
% X-1000 이상, 또는 Intel HD 그래픽 카드라면 이 데모들을 지원할 수 있어야
% 합니다.
%
% Demo 3: 자극을 XYZ 삼자극값(tristimulus) 색 공간으로 정의하면 Screen()이
% 'cal'의 캘리브레이션 데이터를 반영해 자동으로 RGB 출력 형식으로
% 변환합니다.
%
% Demo 4: 자극을 xyY 색도(chromacity) + 휘도(luminance) 형식으로 직접
% 정의하면 모든 변환과 캘리브레이션을 Screen()이 자동으로 수행합니다.
%
% 4/26/97  dhb  Wrote it.
% 7/25/97  dhb  Better initialization.
% 3/12/98  dgp  Use Ask.
% 3/14/02  dhb  Update for OpenWindow.
% 4/03/02  awi  Merged in Windows changes.  On Windows we do not copy the result to the clipboard.
% 4/13/02  awi  Changed "SetColorSpace" to new name "SetSensorColorSpace".
%               Changed "LinearToSettings" to new name "SensorToSettings".
% 12/21/02 dhb  Remove reliance on now obsolete OpenWindow/CloseWindow.
% 11/16/06 dhb  Start getting this to work with PTB-3.
% 11/22/06 dhb  Fixed except that Ask() needs to be fixed.
% 6/16/11  dhb  The PTB display section was out of date and didn't work.  I removed it.
% 1/26/13  mk   Add standard PTB display, but also imaging pipeline based methods.

% 작업 공간을 정리합니다
clear

% 기본 캘리브레이션 파일을 로드합니다:
cal = LoadCalFile('PTB3TestCal');
load T_xyz1931
T_xyz1931 = 683*T_xyz1931;
cal = SetSensorColorSpace(cal,T_xyz1931,S_xyz1931);
cal = SetGammaMethod(cal,0);

% xyY를 입력받고 렌더링한 뒤 보고합니다.
xyY = input('Enter xyY (as a row vector) default [.3 .3 50]: ')';
if isempty(xyY)
    xyY = [.3 .3 50]';
end

% 순수 소프트웨어 변환:
XYZ = xyYToXYZ(xyY);
[RGB, outOfRangePixels] = SensorToSettings(cal, XYZ);
fprintf('Computed RGB: [%g %g %g]\n', RGB(1), RGB(2), RGB(3));

% 범위를 벗어나 표시할 수 없는 색 값이 있는지 확인합니다:
if any(outOfRangePixels)
    fprintf('WARNING: Out of range RGB values -- not displayable!\n');
end

% 이미지로 만듭니다
nX = 256; nY = 128;
theRGBCalFormat = RGB*ones(1,nX*nY);
theRGBImage = CalFormatToImage(theRGBCalFormat,nX,nY);

% Matlab figure 창에 표시합니다. 캘리브레이션되지는 않지만 대략적인 느낌을
% 알 수 있습니다. 더 정확한 표시가 필요하면 PTB 디스플레이 루틴을
% 사용하세요.
figure; clf;
h = image(theRGBImage);
title('Here is the color');
set(gca,'XTickLabel','')
set(gca,'YTickLabel','')
set(gca,'XTick',[]);
set(gca,'YTick',[])
drawnow;

fprintf('\n\nPress any key to continue. This will do the same thing in a set of Psychtoolbox onscreen windows.\n');
KbStrokeWait(-1);
close all;
drawnow;

try
    % GUI 모드로 창을 엽니다. 왼쪽 위, 300 x 300 픽셀:
    AssertOpenGL;

    % 원하는 배경색을 RGB 원색 공간에 정의합니다:
    % RGB = [0.01, 0.01, 0.01]이면 거의 검은색입니다.
    bgcolor = [0.01; 0.01; 0.01];

    % 이 데모의 출력을 깔끔하게 정리합니다:
    Screen('Preference', 'SuppressAllWarnings', 1);

    % 디스플레이 동기화 테스트를 건너뜁니다:
    oldsync = Screen('Preference', 'SkipSyncTests', 2);

    % 창을 표시할 디스플레이 화면을 선택합니다:
    screenId = max(Screen('Screens'));

    [win0, winRect0] = Screen('OpenWindow', screenId, bgcolor * 255, [0 0 300 300], [], [], [], [], [], kPsychGUIWindow);

    % 캘리브레이션 측정 때 사용한 감마 테이블을 로드합니다:
    % 1024슬롯 테이블이면 MS-Windows에서도 동작하도록 256슬롯으로
    % 다운샘플링합니다. 아니면 호환되는 테이블이기를 바랄 뿐입니다.
    % 여기서 더 잘할 수도 있지만, 이건 그냥 데모입니다...
    if length(cal.gammaInput) == 1024
        gammaInput = cal.gammaInput(1:4:end);
    else
        gammaInput = cal.gammaInput;
    end

    % 세 가지 원색을 위해 3열로 복제합니다:
    gammaInput = repmat(gammaInput, 1, 3);

    % 테이블 업로드 전에 원본 테이블의 백업 사본을 저장해, 세션 끝에
    % 복원할 수 있게 합니다:
    BackupCluts(screenId);
    Screen('LoadNormalizedGammaTable', screenId, gammaInput);

    % 새 theRGBImage를 텍스처로 변환하고 win0에 그립니다:
    tex = Screen('MakeTexture', win0, round(theRGBImage * 255));
    Screen('DrawTexture', win0, tex);
    Screen('Close', tex);

    % 화면에 표시합니다:
    Screen('Flip', win0);
    dstRect0 = CenterRect([0 0 nX nY], winRect0);
    readBack0 = Screen('GetImage', win0, dstRect0);

    fprintf('\n\nPress any key to continue. This will demonstrate another way, using SensorToPrimary() + \n');
    fprintf('a proper inverse gamma table, to linearize your display, instead of SensorToSettings().\n\n');
    KbStrokeWait(-1);

    % 이전 창은 지금 설정할 감마 테이블과 내용이 호환되지 않으므로
    % 닫습니다:
    sca;

    % sca가 감마 테이블을 복원했으므로 clut를 다시 백업합니다:
    BackupCluts(screenId);

    % 300 x 300 픽셀 GUI 창에 같은 것을 표시합니다.
    fprintf('Now we do exactly the same thing, just displaying in a onscreen window.\n');
    fprintf('However, we use gamma correction via the graphics hardware, so we have a linearized\n');
    fprintf('display. This allows to use the simpler SensorToPrimary() instead of SensorToSettings().\n\n');

    % 표준 창을 엽니다:
    [win1, winRect1] = Screen('OpenWindow', screenId, bgcolor * 255, [0 0 300 300], [], [], [], [], [], kPsychGUIWindow);

    % 측정된 디스플레이 감마 테이블 'cal.gammaTable'의 역감마 테이블로
    % 정의된 감마 보정 테이블을 그래픽 카드에 로드합니다. 다만
    % MS-Windows에서도 동작하도록(OSX나 Linux에서만이 아니라) 테이블을
    % 256슬롯으로 서브샘플링합니다:
    iGammaTable = InvertGammaTable(cal.gammaInput, cal.gammaTable, 256);

    % 역감마 테이블을 GPU에 로드합니다:
    Screen('LoadNormalizedGammaTable', screenId, iGammaTable);

    % 좋습니다. 이제 감마 보정 덕분에 디스플레이가 선형화되었습니다. 즉 자극을
    % 삼자극값 XYZ 공간에 정의할 수 있습니다. 그러면 더 복잡한
    % SensorToSettings() 함수 대신 더 간단한 SensorToPrimary() 함수를 사용할
    % 수 있습니다:
    XYZ = xyYToXYZ(xyY);
    RGB = SensorToPrimary(cal, XYZ);
    fprintf('Recomputed linear RGB: [%g %g %g]\n', RGB(1), RGB(2), RGB(3));

    % 범위를 벗어나 표시할 수 없는 색 값이 있는지 확인합니다:
    if any(RGB < 0 | RGB > 1)
        fprintf('WARNING: Out of range RGB values -- not displayable!\n');
    end

    % 이미지로 만듭니다. 이제 255를 곱해 스케일해야 합니다. onscreen 창은
    % 기본적으로 0 - 1이 아니라 0 - 255 범위의 색 값을 원하기 때문입니다:
    nX = 256; nY = 128;
    theRGBCalFormat = RGB * 255 * ones(1,nX*nY);
    theRGBImage = CalFormatToImage(theRGBCalFormat,nX,nY);

    % 새 theRGBImage를 텍스처로 변환하고 win1에 그립니다:
    tex = Screen('MakeTexture', win1, round(theRGBImage));
    Screen('DrawTexture', win1, tex);
    Screen('Close', tex);

    % 화면에 표시합니다:
    Screen('Flip', win1);
    dstRect1 = CenterRect([0 0 nX nY], winRect1);
    readBack1 = Screen('GetImage', win1, dstRect1);

    fprintf('\n\nPress any key to continue. This will demonstrate a simpler way to do it via the imaging pipeline.\n');
    fprintf('Screen() will automatically convert XYZ tristimulus color values to calibrated RGB values before display.\n\n');
    KbStrokeWait(-1);

    % 이 방법이 실제로 동작하는지 확인합니다:
    AssertGLSL;

    % 이제 imaging pipeline을 사용해 두 번째 창을 엽니다:
    PsychImaging('PrepareConfiguration');

    % 32 bpc 부동 소수점 framebuffer를 활성화해 소수 색 값을 정확하게
    % 표현할 수 있게 합니다. framebuffer에는 RGB 값이 아니라 XYZ 삼자극값
    % 색 값을 저장합니다:
    PsychImaging('AddTask', 'General', 'FloatingPoint32Bit');

    % framebuffer에 임의의 색 값을 쓰기 위해 제한 없는 색 범위도
    % 사용합니다:
    PsychImaging('AddTask', 'General', 'NormalizedHighresColorRange');

    % 내장 고속 SensorToPrimary() 플러그인을 사용합니다:
    PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'SensorToPrimary');

    % 0.0 - 1.0 범위의 유효한(표시 가능한) 최종 색 값을 확인합니다.
    % 범위를 벗어난 픽셀을 시각적으로 표시합니다:
    PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'CheckOnly');

    % 엽니다. 우리 창은 XYZ 색 공간에서 동작하므로, 원하는 배경색
    % 'bgcolor'로 이어지는 XYZ 배경 입력 색을 정의해야 합니다:
    background = PrimaryToSensor(cal, bgcolor);
    [win2, winRect2] = PsychImaging('OpenWindow', screenId, background, [310 0 610 300], [], [], [], [], [], kPsychGUIWindow);

    % XYZ -> RGB 변환용 'cal' 구조체를 지정합니다:
    PsychColorCorrection('SetSensorToPrimary', win2, cal);

    % 위와 비교하면 SensorToPrimary 단계를 건너뛸 수 있습니다:
    XYZ = xyYToXYZ(xyY);

    % RGB가 아니라 XYZ 형식으로 framebuffer에 바로 그리기만 합니다.
    % 중간에 텍스처가 필요 없이 FillRect로 패치를 그릴 수 있습니다:
    dstRect2 = CenterRect([0 0 nX nY], winRect2);
    Screen('FillRect', win2, XYZ, dstRect2);

    % framebuffer에서 XYZ 형식으로 이미지를 다시 읽습니다:
    readBack2In = Screen('GetImage', win2, [], 'drawBuffer', 1);

    % 화면에 표시합니다:
    Screen('Flip', win2);

    % 정확성 확인을 위해 framebuffer에서 최종 이미지를 다시 읽습니다:
    readBack2 = Screen('GetImage', win2, dstRect2);

    % 비교를 위해 수동 결과와 자동 결과를 플롯합니다:
    close all;
    imshow(readBack1);
    figure;
    imshow(readBack2);

    fprintf('\n\nPress any key to continue. This will demonstrate the most simple way to do it via the imaging pipeline.\n');
    fprintf('This method allows to draw and define your stimulus completely in the xyY chromacity+luminance color space.\n');
    fprintf('Screen() will automatically convert your xyY color values to proper RGB framebuffer values before display.\n\n');
    KbStrokeWait(-1);

    % 이제 같은 작업을 하지만 색을 (x,y) 색도와 Y 휘도 형식 [x,y,Y]로
    % framebuffer에 직접 그립니다. imaging pipeline이 xyY 공간에서 XYZ
    % 공간으로, 다시 XYZ 공간에서 RGB 공간으로 완전한 변환을 수행한 뒤,
    % 디스플레이 선형화를 위해 그래픽 카드가 감마 보정을 수행합니다:
    % 이제 imaging pipeline을 사용해 두 번째 창을 엽니다:
    PsychImaging('PrepareConfiguration');

    % 32 bpc 부동 소수점 framebuffer를 활성화해 소수 색 값을 정확하게
    % 표현할 수 있게 합니다. framebuffer에는 RGB 값이 아니라 xyY 색도 +
    % 휘도 색 값을 저장합니다:
    PsychImaging('AddTask', 'General', 'FloatingPoint32Bit');

    % framebuffer에 임의의 색 값을 쓰기 위해 제한 없는 색 범위도
    % 사용합니다:
    PsychImaging('AddTask', 'General', 'NormalizedHighresColorRange');

    % xyY -> XYZ 변환을 위해 내장 고속 xyYToXYZ() 플러그인을 사용합니다:
    PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'xyYToXYZ');

    % 내장 고속 SensorToPrimary() 플러그인을 사용합니다:
    PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'SensorToPrimary');

    % 0.0 - 1.0 범위의 유효한(표시 가능한) 최종 색 값을 확인합니다.
    % 범위를 벗어난 픽셀을 시각적으로 표시합니다:
    PsychImaging('AddTask', 'AllViews', 'DisplayColorCorrection', 'CheckOnly');

    % 엽니다. 우리 창은 xyY 색 공간에서 동작하므로, 원하는 배경색
    % 'bgcolor'로 이어지는 xyY 배경 입력 색을 정의해야 합니다:
    background = XYZToxyY(PrimaryToSensor(cal, bgcolor));
    [win3, winRect3] = PsychImaging('OpenWindow', screenId, background, [0 330 300 630], [], [], [], [], [], kPsychGUIWindow);

    % XYZ -> RGB 변환용 'cal' 구조체를 지정합니다:
    PsychColorCorrection('SetSensorToPrimary', win3, cal);

    % xyY 형식으로 framebuffer에 바로 그리기만 합니다:
    dstRect3 = CenterRect([0 0 nX nY], winRect3);
    Screen('FillRect', win3, xyY, dstRect3);

    % framebuffer에서 xyY 형식으로 이미지를 다시 읽습니다:
    readBack3In = Screen('GetImage', win3, dstRect3, 'drawBuffer', 1);

    % 화면에 표시합니다:
    Screen('Flip', win3);

    % 정확성 확인을 위해 framebuffer에서 최종 이미지를 다시 읽습니다:
    readBack3 = Screen('GetImage', win3, dstRect3);

    % 비교를 위해 수동 결과와 자동 결과를 플롯합니다:
    close all;
    imshow(readBack1);
    figure;
    imshow(readBack3);

    fprintf('Press any key to end the demo.\n');
    KbStrokeWait(-1);

    % sca는 모든 onscreen 창을 닫고 원래 감마 테이블을 복원합니다:
    sca;

    Screen('Preference', 'SuppressAllWarnings', 0);
    Screen('Preference', 'SkipSyncTests', oldsync);

catch %#ok<CTCH>
    sca;
    Screen('Preference', 'SuppressAllWarnings', 0);
    Screen('Preference', 'SkipSyncTests', oldsync);
    psychrethrow(psychlasterror);
end
