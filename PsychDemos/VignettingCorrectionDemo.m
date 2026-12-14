function VignettingCorrectionDemo(docolor, precision)
% 디스플레이 비네팅 보정(devignetting), 즉 픽셀별 gain(게인) 보정을
% 수행하는 방법을 보여줍니다.
%
% 사용법: VignettingCorrectionDemo([docolor=0][, precision=max]);
%
% 'docolor'을 0이 아닌 값으로 지정하면 기본 휘도(luminance) gain 대신
% 색상 채널별 gain을 계산해 적용합니다.
%
% 'precision'은 정밀도와 속도 사이의 균형을 선택합니다: 2 = 최대 정밀도,
% 최소 속도, 1 = 균형, 0 = 최대 속도, 최소 정밀도.
%
% gain 보정은 메모리와 연산 부담이 크기 때문에 색상별 보정은 전역 휘도
% 보정보다 느립니다. gainmatrix 정의의 precision이 높을수록 느리고,
% 디스플레이 해상도가 높을수록 느립니다.
%
% 이 데모는 키를 두 번 누를 때까지 실행됩니다.
%
% 최신 그래픽 카드에서는 Psychtoolbox가 표시되는 모든 자극에 휘도 또는
% 색상 gainfield를 자동으로 적용할 수 있습니다. 각 픽셀 위치마다 개별적으로
% gain 보정을 할 수 있습니다. 이 기능은 디스플레이 장치의 공간적 휘도·색상
% 불균일을 보정할 때 유용합니다. 예를 들어 비디오 프로젝터(렌즈 비네팅
% 효과)나 평판 패널(시야각에 따른 명암·색상 의존성)이 그렇습니다.
%
% 이 기능이 동작하고 적절한 속도를 내려면 최신 그래픽 하드웨어가
% 필요합니다.
%
% gain 보정의 수학적 원리와 매개변수, 그 밖에 알아둘 만한 사항은
% "help PsychImaging"의 'ColorCorrection' 항목과
% "help PsychColorCorrection"의 'GainMatrix' 항목을 참고하세요.
%

% History:
% 6.3.2010  mk   Written.
%

% 매개변수를 지정하거나 기본값을 사용합니다:
if nargin < 1 || isempty(docolor)
    docolor = 0;
end

if nargin < 2
    precision = [];
end

% Psychtoolbox가 올바르게 설치되었는지 확인합니다:
AssertOpenGL;

% 화면 번호가 가장 큰 디스플레이에 출력합니다:
screenid = max(Screen('Screens'));

% 시각 처리와 표시에 imaging pipeline을 사용합니다:
PsychImaging('PrepareConfiguration');

% 디스플레이용 픽셀별 2D gain 보정을 요청합니다:
PsychImaging('AddTask', 'FinalFormatting', 'DisplayColorCorrection', 'GainMatrix');

% 회색 배경(128, 즉 50% 회색)으로 창을 열고 핸들 'win'을 반환합니다:
win = PsychImaging('OpenWindow', screenid, 128);

try
    Screen('TextSize', win, 48);

    % 창 크기에 맞는 단순한 휘도 gain 행렬을 만듭니다. 왼쪽에서 오른쪽으로
    % gain 값이 0.0에서 1.5까지 선형으로 증가하는 간단한 그라디언트입니다:
    [width, height] = Screen('WindowSize', win);

    % 디스플레이 gain 보정 지원 여부를 확인합니다:
    
    % 기본 구성 파일에서 읽어 보려고 시도합니다:
    filename = [PsychtoolboxConfigDir('ShadingCalibration') 'VignetCalibration' sprintf('_%i_%i_%i', screenid, width, height) '.mat'];
    if exist(filename, 'file')
        load(filename, 'gainMatrix');
    else
        % gainmatrix는 디스플레이 왼쪽 경계의 0.0에서 오른쪽 경계의 1.5까지
        % 선형으로 증가하는 "gain 그라디언트"입니다:
        gainMatrix = (meshgrid(1:width, 1:height) / width) * 1.5;
    end
    
    % 색상 채널별 보정을 요청한 경우...
    if docolor
        % 선형 gain을 세 가지 색상 gain 채널 모두에 복제합니다...
        gainMatrix = repmat(gainMatrix, [1 1 3]);
        % ... 시각적으로 더 재미있게 보이도록 초록 채널의 그라디언트를
        % 반대로 뒤집습니다:
        gainMatrix(:,:,2) = (1.5 - 1.5 * meshgrid(1:width, 1:height) / width);
    end
    
    % gain 보정 행렬을 디스플레이에 적용합니다. 다음 Screen('Flip')부터
    % 효력이 발생합니다. 정확도와 속도의 균형을 고르는 'precision' 플래그도
    % 함께 전달합니다:
    PsychColorCorrection('SetGainMatrix', win, gainMatrix, [], precision);

    KbReleaseWait;
    fc = 0;
    tstart = GetSecs;
    
    % 키를 누를 때까지 다시 그리기 루프를 반복합니다.
    while ~KbCheck
        fc = fc + 1;
        cl = mod(fc, 170);

        % 밝기가 주기적으로 변하는 노란 타원을 화면에 그립니다:
        Screen('FillOval', win, [cl cl 0]);

        % 참고로 텍스트 그리기는 시간이 꽤 걸립니다...
        DrawFormattedText(win, 'Hit any key twice to finish!', 'center', 'center', [0 0 128]);

        % 다음 리프레시 주기에 갱신된 화면을 표시합니다:
        Screen('Flip', win);
    end

    % 몇 가지 통계...
    fprintf('\n\nAvg redraw rate was %f Hz.\n\n', fc / (GetSecs - tstart));
    
    % 창을 닫기 전에 키 입력을 기다립니다...
    KbStrokeWait;
        
    % 완료. 모든 것을 닫고 종료합니다:
    sca;
    
catch
    % 일반적인 오류 처리...
    sca;
    psychrethrow(psychlasterror);
end

return;
