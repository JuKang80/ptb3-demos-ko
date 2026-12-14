function ProceduralColorGratingDemo(color1,color2,baseColor)
% ProceduralColorGratingDemo() -- 절차적 색상 격자(Color Grating)
% 자극 데모
%
%
% 이 데모는 절차적 색상 격자(procedural color grating)를 사용하는 방법을
% 보여 줍니다. 색상 격자는 색상 원천이 하나가 아닌 두 개입니다. 예를 들어
% 반대색(opponent color) 채널을 이해하는 데 유용한 자극 부류입니다.
% 표준 PTB 격자 shader로는 이런 부류의 격자를 만들 수 없습니다. 절차적
% shader는 사인파(sinusoidal) 또는 구형파(square wave) 격자를 만들 수
% 있고, 방사형 Aperture도 설정할 수 있습니다.
%
%
% 선택적 입력값:
% color1 -- 격자의 첫 번째 색상, 기본값은 빨간색 [1 0 0 1]
% color2 -- 격자의 두 번째 색상, 기본값은 초록색 [0 1 0 1]
% baseColor -- 대비(contrast)에 따라 color1과 color2가 섞이는 기준
% 색상입니다. 보통 PTB의 배경색으로 설정하며, 이 데모의 기본값은
% 배경색 [0.5 0.5 0.5 1]입니다.
%
% History:
% 01/03/2020 initial version (Ian Andolina)

if ~exist('color1','var') || isempty(color1)
    color1 = [1 0 0 1];
end

if ~exist('color2','var') || isempty(color2)
    color2 = [0 1 0 1];
end

if ~exist('baseColor','var') || isempty(baseColor)
    baseColor = [0.5 0.5 0.5 1];
end

% 기본값과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

% 이 짧은 데모에서는 sync test를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% ID가 가장 큰 화면, 즉 보조 디스플레이를 출력 창으로 선택합니다:
screenid = max(Screen('Screens'));

% 회색 배경의 전체 화면 onscreen 창을 엽니다. 그래픽 하드웨어가
% 지원한다면 imaging pipeline을 통해 alpha-blending을 켠 상태로 32bpc
% 부동소수점 framebuffer를 활성화합니다. 그렇지 않으면 16bpc 정밀도의
% framebuffer를 alpha-blending과 함께 사용합니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
[win, winRect] = PsychImaging('OpenWindow', screenid, baseColor);

% 프레임 지속시간을 조회합니다. 나중에 일정한 프레임률의 애니메이션에서
% 'Flip' 시점을 맞추기 위해 사용합니다:
ifi = Screen('GetFlipInterval', win);

% alpha-blending 활성화
Screen('BlendFunction', win, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

% 기본 x + y 크기
virtualSize = 512;
% 원반 가장자리의 반지름
radius = floor(virtualSize / 2);

% 절차적 Texture를 만들고, shader를 수정하는 방법도 보여 줄 것이므로
% shader도 그대로 유지합니다(다만 drawtexture에서 파라미터를 사용하는
% 것만큼 효율적이지는 않습니다).
texture = CreateProceduralColorGrating(win, virtualSize, virtualSize,...
     color1, color2, radius);

% 이 설정값들은 DrawTexture에 직접 전달되는 파라미터입니다.
% 각도
angle = 45;
% 위상(phase)
phase = 0;
% 공간 주파수(spatial frequency)
frequency = 0.03;
% 대비(contrast)
contrast = 0.5;
% sigma < 0이면 사인파(sinusoid)입니다.
sigma = -1.0;

% 준비용 Flip
showTime = 3;
vbl = Screen('Flip', win);
tstart = vbl + ifi; %start is on the next frame

while vbl < tstart + showTime
    % 메시지를 그립니다
    Screen('DrawText', win, 'Standard Color Sinusoidal Grating', 10, 10, [1 1 1]);
    % 파라미터와 함께 shader texture를 그립니다
    Screen('DrawTexture', win, texture, [], [],...
        angle, [], [], baseColor, [], [],...
        [phase, frequency, contrast, sigma]);

    vbl = Screen('Flip', win, vbl + 0.5 * ifi);
    phase = phase - 15;
end

%--- 이제 sigma >= 0인 구형파(square wave) 격자로 전환합니다
% sigma가 0이면 구형파가 smoothing되지 않고, 0보다 크면 가장자리의
% +-sigma 범위에서 hermite 보간 smoothing이 적용됩니다.
sigma = 0.1;

% 준비용 Flip
vbl = Screen('Flip', win);
tstart = vbl + ifi; %start is on the next frame

while vbl < tstart + showTime
    % 메시지를 그립니다
    Screen('DrawText', win, 'Standard Color Squarewave Grating', 10, 10, [1 1 1]);
    % 파라미터와 함께 shader texture를 그립니다
    Screen('DrawTexture', win, texture, [], [],...
        angle, [], [], baseColor, [], [],...
        [phase, frequency, contrast, sigma]);

    vbl = Screen('Flip', win, vbl + 0.5 * ifi);
    phase = phase - 15;
end

%--- 파랑/노랑(Blue/Yellow) 색상 shader를 만들어 봅시다
Screen('Close',texture);
texture = CreateProceduralColorGrating(win, virtualSize,...
    virtualSize, [0 0 1 1], [1 1 0 1], radius);

% 준비용 Flip
vbl = Screen('Flip', win);
tstart = vbl + ifi; %start is on the next frame

while vbl < tstart + showTime
    % 메시지를 그립니다
    Screen('DrawText', win, 'Blue-Yellow Color Squarewave Grating', 10, 10, [1 1 1]);
    % 파라미터와 함께 shader texture를 그립니다
    Screen('DrawTexture', win, texture, [], [],...
        angle, [], [], baseColor, [], [],...
        [phase, frequency, contrast, sigma]);

    vbl = Screen('Flip', win, vbl + 0.5 * ifi);
    phase = phase - 15;
end

%--- 이제 baseColor를 바꿔 격자에 미치는 영향을 보여 줍니다
baseColor = [0.2 0.0 0.2 1];

% 준비용 Flip
vbl = Screen('Flip', win);
tstart = vbl + ifi; %start is on the next frame

while vbl < tstart + showTime
    % 같은 baseColor로 배경을 그립니다
    Screen('FillRect',win, baseColor);
    % 메시지를 그립니다
    Screen('DrawText', win, 'Blue-Yellow Grating modifying the base color', 10, 10, [1 1 1]);
    % 파라미터와 함께 shader texture를 그립니다
    Screen('DrawTexture', win, texture, [], [],...
        angle, [], [], baseColor, [], [],...
        [phase, frequency, contrast, sigma]);

    vbl = Screen('Flip', win, vbl + 0.5 * ifi);
    phase = phase - 15;
end

% onscreen 창을 닫고 모든 리소스를 해제합니다:
sca;

% sync-test를 위해 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);
