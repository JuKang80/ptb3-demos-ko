function ProceduralSquareWaveDemo(benchmark)
% ProceduralSquareWaveDemo([benchmark=0])
%
% 이 데모는 절차적(procedural) shader를 사용해 apertured square wave grating을
% 빠르게 그리는 방법을 보여줍니다. GLSL shading language와 vertex/fragment
% shader를 지원하는 하드웨어에서만 동작합니다.

% History:
% 12/12/2017 modified from ProceduralGaborDemo.m (Ian Andolina).


% 기본값은 모드 0으로, 보기 좋은 데모만 실행합니다.
if nargin < 1
    benchmark = 0;
end

% 기본 설정과 단위 색 범위(unit color range)를 설정합니다:
PsychDefaultSetup(2);

% 이 간단한 데모에서는 synctest를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% id가 가장 큰 화면, 즉 보조 디스플레이를 선택합니다:
screenid = max(Screen('Screens'));

% 창을 엽니다 
PsychImaging('PrepareConfiguration');
win = PsychImaging('OpenWindow', screenid, 0.5);

% grating의 초기 자극 파라미터:
res = 600;
phase = 0;
freq = .04;
tilt = 225;
contrast = 0.5;

% tw x th 픽셀 크기의 grating용 절차적 gabor 텍스처를 만들고,
% RGB 색 오프셋은 0.5(50% 회색)로 설정합니다.
squarewavetex = CreateProceduralSquareWaveGrating(win, res, res, [.5 .5 .5 0], res/2);

% 아래 벤치마크 실행 전에 그래픽 하드웨어가 준비되도록,
% 그리고 벤치마크 루프 안에서 일회성 설정 작업이 일어나지 않도록
% grating을 한 번 미리 그립니다:
Screen('DrawTexture', win, squarewavetex, [], [], tilt, [], [], [], [], [], [phase, freq, contrast, 0]);

% 회색 배경으로 첫 Flip을 수행해 수직 귀선(retrace)에 동기화합니다:
vbl = Screen('Flip', win);
tstart = vbl;
count = 0;

% 애니메이션 루프
while GetSecs < tstart + 5
    count = count + 1;
    % 값을 갱신합니다:
    phase = phase + 5;

    % grating을 그립니다:
    Screen('DrawTexture', win, squarewavetex, [], [], tilt, [], [], [], [], [], [phase, freq, contrast, 0]);

    if benchmark > 0
        % retrace에 동기화하지 않고 backbuffer도 지우지 않은 채
        % 최대한 빠르게 그립니다. 측정하려는 것은 gabor 그리기 속도이지
        % 디스플레이 자체의 속도 등이 아닙니다.
        Screen('Flip', win, 0, 2, 2);
    else
        % 보기 좋은 gabor를 위해 일반 주사율(refresh rate)에 맞춰 그립니다:
        Screen('Flip', win);
    end
end

% 마지막으로 동기화된 Flip을 수행해 이 지점에 도달했을 때 모든 그리기가
% 끝났음을 보장하고, 통계를 출력합니다
tend = Screen('Flip', win);
avgfps = count / (tend - tstart);
fprintf('\nPresented a total of %i frames at ~%.2g FPS...\n',count,avgfps);

% 창을 닫고 모든 리소스를 해제합니다:
sca

% sync-test를 위한 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);
