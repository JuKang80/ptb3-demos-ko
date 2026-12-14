function ProceduralSmoothedApertureSineGratingDemo(benchmark)
% ProceduralSmoothedApertureSineGratingDemo([benchmark=0])
%
% 이 데모는 절차적 shader를 사용해 부드러운 Aperture가 적용된 sine wave
% 격자(grating)를 빠르게 그리는 방법을 보여 줍니다. GLSL shading language와
% vertex/fragment shader를 지원하는 하드웨어에서만 동작합니다.

% History:
% 12-Dec-2017 modified from ProceduralGaborDemo.m (Ian Andolina).
% 08-Nov-2018 Clarify interaction of alpha-blending with useAlpha and radius=inf,
%             and the sine modulation that is conditionally also applied to the
%             alpha-channel for radius=inf or useAlpha=false. (MK)


% 기본값은 모드 0, 즉 보기 좋은 데모입니다.
if nargin < 1
    benchmark = 0;
end

% 기본값과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

% 이 짧은 데모에서는 sync test를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% ID가 가장 큰 화면, 즉 보조 디스플레이를 선택합니다:
screenid = max(Screen('Screens'));

% 창을 엽니다
PsychImaging('PrepareConfiguration');
win = PsychImaging('OpenWindow', screenid, 0.5);

% 격자(grating)의 초기 자극 파라미터:
virtualSize = 600;
phase = 0;
freq = .04;
tilt = 225;
contrast = 0.5;
% 원반 가장자리의 반지름
radius = virtualSize / 2;
% pixel 단위의 smoothing sigma
sigma = 55;
% smoothing에 alpha channel을 사용할까요?
useAlpha = true;
% smoothing 방식: cosine (0), smoothstep (1), inverse smoothstep (2)
smoothMethod = 1;

% 가장자리 smoothing/fadeout에서 같은 시각적 모습을 얻는 방법은 두 가지가
% 있습니다. 하나는 hull 함수를 미리 곱하는(premultiply) 방식이고, 다른 하나는
% alpha blending입니다. 참고: radius == inf인 경우와 그렇지 않은 경우의 시각적
% 모습을 일관되게 유지하려면 radius == inf일 때 alpha blending을 켜서는 안
% 됩니다. 'useAlpha' 플래그는 유한한 radius에만 적용되기 때문입니다. 무한대
% radius에서는 'useAlpha'가 무시되어 sine wave 신호가 color channel과 alpha
% channel 모두에 적용되므로, alpha blending이 켜져 있으면 최종 자극을 만들 때
% sine wave 신호가 두 번 적용됩니다!
if useAlpha && ~isinf(radius)
    % alpha blending을 활성화합니다. sine wave 신호는 color에 저장하고, alpha
    % channel에는 fadeout용 hull 함수를 저장해 blending으로 적용합니다.
    Screen('BlendFunction', win, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');
else
    % alpha blending을 사용하지 않습니다. fadeout용 hull 함수가 sine wave
    % 신호에 직접 곱해져 신호를 감쇠시킵니다. sine 신호 * hull 함수는 alpha
    % channel에도 적용되므로, alpha channel에서도 가장자리가 감쇠된 sine wave를
    % 볼 수 있습니다. blending과 masking을 창의적으로 조합하면 복잡한 alpha
    % blending 응용에 쓸 수 있으며, 보통 이 데모에서 쓰는 것과 다른 blend 함수를
    % 사용할 때 유용합니다.
    Screen('BlendFunction', win, 'GL_ONE', 'GL_ZERO');
end

% RGB 색상 오프셋이 0.5인, 즉 50% 회색인 격자용 절차적 Gabor(가버) Texture를 만듭니다.
sinetex = CreateProceduralSmoothedApertureSineGrating(win, virtualSize, virtualSize,...
          [.5 .5 .5 1], radius, [], sigma, useAlpha, smoothMethod);

% 아래 벤치마크 실행을 위해 그래픽 하드웨어를 준비하고 벤치마크 루프 안에서
% 초기 설정 작업이 일어나지 않도록, 격자를 먼저 한 번 그립니다:
Screen('DrawTexture', win, sinetex, [], [], tilt, [], [], [], [], [], [phase, freq, contrast, 0]);

% 회색 배경으로 첫 Flip을 수행하고 retrace에 동기화합니다:
vbl = Screen('Flip', win);
tstart = vbl;
count = 0;

% 애니메이션 루프
while GetSecs < tstart + 10
    count = count + 1;
    % 값 갱신:
    phase = phase + 5;

    % 격자를 그립니다:
    Screen('DrawTexture', win, sinetex, [], [], tilt, [], [], [], [], [], [phase, freq, contrast, 0]);

    if benchmark > 0
        % retrace에 동기화하지 않고 backbuffer도 지우지 않으면서 최대한 빠르게
        % 실행합니다. 디스플레이 속도가 아니라 Gabor 그리기 속도를 측정하는 것이
        % 목적입니다.
        Screen('Flip', win, 0, 2, 2);
    else
        % 보기 좋은 Gabor를 위해 일반 refresh rate로 실행합니다:
        Screen('Flip', win);
    end
end

% 이 지점에 도달했을 때 모든 그리기가 끝났음을 보장하도록 마지막으로 동기화된
% Flip을 수행하고, 몇 가지 통계를 출력합니다
tend = Screen('Flip', win);
avgfps = count / (tend - tstart);
fprintf('\nPresented a total of %i frames at ~%.2g FPS...\n',count,avgfps);

% 창을 닫고 모든 리소스를 해제합니다:
sca

% sync test를 위해 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);
