function ClutAnimDemo(method)
% ClutAnimDemo([method=2])
%
% Screen('LoadNormalizedGammaTable') 명령을 통한 CLUT animation, 또는
% PsychImaging() 기반 clut animation 지원을 사용해 움직이는 격자(grating)를
% 표시합니다.
%
% CLUT animation은 아주 오래된 애니메이션 기법으로, 요즘은 극히 일부
% 용도에서만 필요하거나 최선의 선택입니다. 선택한 방법으로 쓰기 전에
% 한 번 더 생각해 보세요. 동작은 할 수 있지만 비효율적이고, 타이밍
% 영역에서 잠재적으로 불안정하며(method 2는 예외), 적절한 현대적 접근법보다
% 대개 더 고통스럽고 유연하지 않습니다.
%
% 'method'를 0으로 설정하면 하드웨어 gamma table을 즉시 갱신합니다.
% 1로 설정하면 Screen('Flip')에 동기화해 하드웨어 gamma table을 갱신하려고
% 하며, 더 정확히 말하면 그렇게 시도합니다. 동기화를 보장할 수는 없고,
% 동기화를 이루기 위해 최선을 다한다는 것뿐입니다.
% 기본값인 'method' 2는 하드웨어 gamma table을 갱신하는 대신 Psychtoolbox
% 이미지 처리 파이프라인을 사용해 clut animation을 구현합니다. 타이밍
% 정밀도 측면에서 신뢰할 수 있는 유일한 방법입니다. 또한 MS-Windows에서
% 동작하는 유일한 방법이기도 합니다. 다만 최신 그래픽 하드웨어와 조금 더
% 많은 계산 시간이 필요합니다.
%
% 대부분의 용도에는 method 2를 권장하며, method 0이 가장 신뢰성이
% 낮습니다.
%
% see also: PsychDemos, PsychImaging
%

% HISTORY
%  7/05/05    mk    Wrote it.
%  22/07/05   fwc   Added SkipSyncTests preference call, slightly smaller texture,
%                   as drawtexture failed on s=400 on a 1024x768 pix screen
%                   in catch section, test if OrigLut exists before
%                   applying it.
%
%  4/4/11     mk    Add support for 'EnableCLUTMapping' method of
%                   PsychImaging.
%  22/07/14   mk    Fixup for gpu's with > 256 gamma table slots, in which this
%                   didn't work, as it assumed exactly 256 slots.
%  22/11/15   mk    Switch to method 2 (imaging pipeline) by default.

if nargin < 1 || isempty(method)
    method = 2;
end

% M$-Windows 버전인가요? 이 데모는 Windows에서 동작하지 않습니다...
if (method ~= 2) && IsWin
    error('ClutAnimDemo does not work under M$-Windows with any method but 2. Aborting...');
end

% PTB-3 설치 상태를 확인하고 기본 설정을 합니다(0 == AssertOpenGL과 동일):
PsychDefaultSetup(0);

try
    % 시작 시 동기화 테스트를 비활성화합니다. 이 데모에는 필요하지
    % 않습니다...
    Screen('Preference', 'SkipSyncTests', 1);

    % 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
    % 정의상 Screen 0은 메뉴 막대가 있는 디스플레이입니다. 모니터가 두 대
    % 연결된 경우 메뉴 막대가 없는 모니터를 자극 표시에 사용하는 경우가
    % 많습니다. 디스플레이 번호가 가장 큰 화면을 고르는 것이 자극을 어디에
    % 표시할지에 대한 가장 좋은 추측입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 원본 LUT의 백업 복사본을 origLUT에 저장합니다.
    origLUT=Screen('ReadNormalizedGammaTable', screenNumber);

    % 이 데모가 동작하려면 origLUT가 정확히 256개의 slot을 가져야 하므로
    % 그렇게 맞춥니다! 256개보다 많은 slot을 가진 gamma table을 가진 GPU
    % 에서는 조금 이상해 보일 수 있지만, 어쩔 수 없습니다...
    if size(origLUT, 1) ~= 256
        origLUT = origLUT(1:256, :);
    end

    % double-buffered 전체 화면 창을 엽니다.
    if method == 2
        % 좋은 결과를 위해 imaging pipeline을 사용합니다:
        PsychImaging('PrepareConfiguration');
        PsychImaging('AddTask', 'AllViews', 'EnableCLUTMapping');
        w = PsychImaging('OpenWindow', screenNumber, 0);
    else
        % 예전 방식의 gamma table animation을 사용합니다:
        w=Screen('OpenWindow', screenNumber, 0);
    end

    LoadIdentityClut(w);

    newLUT=origLUT;

    % 검정에 해당하는 색상 값을 찾습니다. 현재 OS X에서는 true color만
    % 지원하므로 스칼라 색상 인자에 한해 검정은 항상 0이고 흰색은
    % 255이지만, 이 규칙은 다른 플랫폼에서는 성립하지 않으며 OS X에서도
    % 다른 색심도 모드를 추가하면 더 이상 성립하지 않습니다.
    black=BlackIndex(screenNumber);

    % 간단한 회색 레벨 램프를 texture 하나로 만듭니다.
    [width, height]=Screen('WindowSize', w);
    s=floor(min(width, height)/2)-1;
    x = meshgrid(-s:s, -s:s);
    fintex=ones(2*s+1,2*s+1);
    fintex(:,:)=mod(x,255)+1;
    tex=Screen('MakeTexture', w, fintex);

    % 검정 배경:
    Screen('FillRect',w, black);
    % texture로 그린 정적인 회색 레벨 램프 하나.
    Screen('DrawTexture', w, tex(1));
    % 버퍼를 Flip해 화면에 표시합니다:
    Screen('Flip', w);
    % 같은 이미지를 backbuffer에도 그려 두 버퍼를 동일하게 만듭니다:
    Screen('DrawTexture', w, tex(1));

    i=0;
    tavg=0;
    t0 = GetSecs;

    % newLUT에는 애니메이션의 각 프레임에 사용할 color lookup table이
    % 들어갑니다.
    % slot 1(색상 인덱스 0 == 검정에 해당)을 세 gun 모두에 대해 DAC 출력
    % 강도 0.5로 설정합니다. 그러면 색상 인덱스 0 -> 회색 배경이 됩니다.
    newLUT(1,:)=0.5;

    % CLUT 색상 순환(cycling) 루프를 통한 애니메이션:
    while (1)
        % 모든 LUT 항목을 이동/순환합니다. 항목 3 -> 2, 4 -> 3, 5 -> 4, ...,
        % 256 -> 255, 2 -> 256 ... slot 1은 배경의 DAC 출력 값을 정의하므로
        % 그대로 둡니다.
        backupLUT=newLUT(2, :);
        newLUT(2:255, :)=newLUT(3:256, :);
        newLUT(256, :)=backupLUT;

        if method == 0
            % 이 'Flip'은 수직 retrace를 기다립니다...
            Screen('Flip', w, 0, 1);
        end

        % newLUT로 하드웨어 CLUT를 갱신합니다:
        Screen('LoadNormalizedGammaTable', w, newLUT, method);

        if method > 0
            % 이 'Flip'은 수직 retrace를 기다립니다...
            Screen('Flip', w, 0, 1);
        end

        t1=GetSecs;
        tavg=tavg+(t1-t0);
        t0=t1;
        i=i+1;

        % 1000번의 비디오 리프레시 간격이 지나거나 키를 누르면 중단합니다:
        if KbCheck || (i>1000)
            break;
        end
    end

    tavg = tavg / i %#ok<NOPRT,NASGU>

    % onscreen 창과 offscreen 창을 닫는 같은 명령이 texture도 닫습니다.

    % 원본 origLUT CLUT gamma lookup table을 복원합니다:
    RestoreCluts;
    sca;
    Screen('Preference', 'SkipSyncTests', 0);

catch
    % 이 "catch" 섹션은 위 "try" 섹션에서 오류가 발생할 때 실행됩니다.
    % 중요한 점은 onscreen 창이 열려 있으면 닫는다는 것입니다.

    RestoreCluts;
    sca;
    Screen('Preference', 'SkipSyncTests', 0);
    psychrethrow(psychlasterror);
end %try..catch..
