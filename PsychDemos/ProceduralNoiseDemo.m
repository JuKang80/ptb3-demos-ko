function ProceduralNoiseDemo(benchmark)
% ProceduralNoiseDemo([benchmark=0])
%
% 이 데모는 procedural texture mapping을 이용해 noise patch를 빠르게
% 그리는 방법을 보여줍니다. GLSL 셰이딩 언어와 vertex/fragment shader를
% 지원하는 하드웨어에서만 동작합니다.
%
% patch는 텍스처에 미리 인코딩하지 않고, 그래픽 프로세서(GPU)에서 작은
% 알고리즘, 즉 procedural texture shader를 실행해 그립니다. 이 방식은
% 매우 빠르고 효율적입니다! patch의 모든 매개변수를 개별적으로 설정할
% 수 있습니다.
%
% 이 데모는 속도 벤치마크이자 정확성 테스트이기도 합니다. 선택적
% benchmark 플래그를 2로 설정해 실행하면, GPU에서 patch를 반복해서
% 그리고 나서 noise patch를 다시 읽어 모든 픽셀의 히스토그램을 계산하는
% 루프를 실행하므로, noise 분포가 기대한 값인지 확인할 수 있습니다.
%
% 벤치마크 모드(플래그 1)에서는 patch를 가능한 한 빠르게 그려서
% 시스템이 patch를 그릴 수 있는 최대 속도를 측정합니다.
%
% 기본 설정 benchmark==0에서는 보기 좋은 patch만 보여줍니다.
%
% 성능과 정확도는 그래픽 카드 모델, gfx-driver 버전, 경우에 따라 운영체제에
% 따라 *달라진다*는 점에 유의하세요. 일관된 결과를 얻으려면 다른 환경에서
% 측정하기 전에 항상 확인하세요! 다만 그래픽 카드가 최신일수록 더 빠르고
% 정확합니다. 최신 세대의 카드는 시각 연구에 "거의 완벽"하다고 합니다...
%
% 프레임마다 patch를 여러 개 그리고 싶다면, 이 스크립트처럼 하지 말고
% DrawingSpeedTest.m 등에서 보여주듯이 batch-drawing 버전의
% Screen('DrawTextures', ...)를 사용하세요. 그래야 모든 patch의 사양
% (매개변수)을 하나의 행렬로 담아 Screen('DrawTextures') 호출 한 번으로
% 제출할 수 있어 더 효율적이고 훨씬 빠릅니다!
%

% History:
% 03/18/2011 Written (MK).
% 02/26/2012 Updated (MK).

% 기본값은 모드 0, 즉 보기 좋은 데모입니다.
if nargin < 1 || isempty(benchmark)
    benchmark = 0;
end

% 이전 figure plot을 닫습니다:
close all;

% OpenGL Psychtoolbox에서 실행 중인지 확인합니다:
AssertOpenGL;

% patch의 크기:
res = [512 512];

% noise의 대비(contrast):
contrast = 0.5;

% 이 간단한 데모에서는 synctest를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% 화면 번호가 가장 큰 화면, 즉 보조 디스플레이를 선택합니다:
screenid = min(Screen('Screens'));

% 모드에 따라 imagingMode와 창 위치/크기를 설정합니다:
if benchmark==2
    % 히스토그램 계산에는 부동소수점 framebuffer를 사용합니다:
    rect = [0 0 res(1) res(2)];
    imagingMode = kPsychNeed32BPCFloat;
    %imagingMode = kPsychNeed16BPCFixed; % 32bpc float framebuffer를 지원하지 않는 GPU용.
else
    rect = [];
    imagingMode = 0;
end

% 그 디스플레이에 전체 화면 onscreen 창을 열고, 배경색은 최대 강도의
% 50%인 128 = 회색으로 선택합니다:
win = Screen('OpenWindow', screenid, 128, rect, [], [], [], [], imagingMode);
tw = res(1);
th = res(2);

%[tw th] = Screen('WindowSize', win);

% 지지 영역이 tw x th 픽셀이고 RGB 색상 오프셋이 0.5, 즉 50% 회색인
% patch용 procedural patch 텍스처를 만듭니다.
%
%noisetex = CreateProceduralNoise(win, tw, th, 'Perlin', [0.5 0.5 0.5 0.0]);
noisetex = CreateProceduralNoise(win, tw, th, 'ClassicPerlin', [0.5 0.5 0.5 0.0]);

% 아래 벤치마크 실행 전에 gfx 하드웨어가 준비되었는지 확인하고, 벤치마크
% 루프 안에서 일회성 초기화 작업이 일어나지 않도록 patch를 한 번
% 그립니다. 매개변수 설명은 아래를 참고하세요...
Screen('DrawTexture', win, noisetex, [], [], 0, [], [], [], [], [], [contrast, 0, 0, 0]);

% 회색 배경으로 초기 Flip을 수행하고 retrace에 동기화합니다:
vbl = Screen('Flip', win);
ts = vbl;
count = 0;
tilt = 0;

% 애니메이션 루프: 10000회 반복 실행합니다:
while count < 10000
    count = count + 1;

    % 이 프레임에 사용할 새 seed 값을 설정합니다:
    seed = count;

    % patch를 그립니다. 다른 texture와 마찬가지로 'DrawTexture'로 procedural
    % texture를 그리지만, patch의 매개변수를 선택적 'auxParameters'로
    % 전달합니다.
    Screen('DrawTexture', win, noisetex, [], [], tilt, [], [], [], [], [], [contrast, seed, 0, 0]);

    if benchmark > 0
        % retrace에 동기화하지 않고 backbuffer도 지우지 않은 채 가능한 한
        % 빠르게 실행합니다. 디스플레이 속도 등이 아니라 patch 그리기
        % 속도를 측정하는 것이기 때문입니다.
        Screen('Flip', win, 0, 2, 2);
    else
        % 보기 좋은 patch를 위해 일반 재생 빈도로 실행합니다:
        Screen('Flip', win);
    end

    % 벤치마크가 아닌 모드에서는 이제 그린 patch를 framebuffer에서 다시
    % 읽어 Matlab 참조 구현과 비교합니다:
    if benchmark == 2
        % 첫 번째 색상 채널만, 부동소수점 정밀도로 다시 읽습니다:
        mgpu = Screen('GetImage', win, [], 'drawBuffer', 1, 1);

        % noise 분포의 100-bin histogram을 계산해 표시합니다:
        mgpu = mgpu(:);
        
        if 1
            hist(mgpu, 100);
            axis([0, 1, 0, tw*th/20]);
            drawnow;
        else
            autocorr = xcorr(mgpu);
            plot(autocorr);
            drawnow;
        end
        
        if count == 1
            refgpu = mgpu;
        else
            if isequal(refgpu, mgpu)
                fprintf('Repetition of 1st image detected at iteration %i.\n', count);
            end
        end
    end

    if benchmark~=1
        % 중단 요청이 있나요? 키 입력을 테스트합니다:
        if KbCheck(-1)
            break;
        end
    end
end

% 마지막으로 동기화된 Flip을 수행해, 여기 이르렀을 때 모든 그리기가
% 끝났는지 확인합니다:
tend = Screen('Flip', win);

% 끝났습니다. 몇 가지 fps 통계를 출력합니다:
avgfps = count / (tend - ts);
fprintf('The average framerate was %f frames per second.\n', avgfps);

% 창을 닫고 모든 자원을 해제합니다:
sca;

% sync-test용 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);

% 끝났습니다.
return;
