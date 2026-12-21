function DriftWaitDemo(movieDurationSecs, waitframes)
% DriftWaitDemo([movieDurationSecs=10][, waitframes=1])
% ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령을 사용해 움직이는 격자(grating)를 표시합니다.
% Psychtoolbox-3에서 Screen('DrawTexture')는 Screen('CopyWindow')를 대체합니다.
% 
% 이 데모는 예전 Screen('WaitBlanking'...) 동작을 흉내 내는 방법을 보여 줍니다.
% waitframes > 1로 설정하면 화면이 waitframes번째 모니터 갱신 주기마다 한 번씩만
% 갱신됩니다.
%
% 선택적 인자:
%
% movieDurationSecs == 요청한 동영상 전체 길이(초)입니다.
% waitframes == 각 프레임을 그리기 전에 기다릴 모니터 갱신 주기 수입니다.
%
% CopyWindow와 DrawTexture 비교:
%
% OS 9 Psychtoolbox에서는 시간에 민감한 이미지 표시, 특히 애니메이션 자극의
% 동영상 프레임 표시에 Screen('CopyWindow")를 사용했습니다. 반면
% Screen('DrawTexture')는 모든 그래픽 요소 표시가 아니라 MATLAB 행렬 표시에만
% 사용해야 합니다. 선, 사각형, 타원 같은 기타 그래픽 요소는 애니메이션 전에
% 오프스크린 창에 렌더링하기보다 애니메이션 중에 표시 창에 직접 그리는 것이
% 좋습니다.
%
% _________________________________________________________________________
% 
% 참고: PsychDemos, MovieDemo, DriftDemo

% HISTORY
%  6/28/04    awi     Adapted from Denis Pelli's DriftDemo.m for OS 9 
%  7/18/04    awi     Added Priority call.  Fixed.
%  9/8/04     awi     Added Try/Catch, cosmetic changes to comments and see also.
%  4/23/05    mk      Added Priority(0) in catch section, moved Screen('OpenWindow')
%                     before first call to Screen('MakeTexture') in
%                     preparation of future improvements to 'MakeTexture'.
%  5/10/05    mk      Added demo-code for WaitBlanking - emulation.
%  2/28/09    mk      Smallish refinements, cleanups, updated comments.
%  12/30/16   mk      Cleanup this formatting mess.

if nargin < 2
    waitframes = 1;
end

if nargin < 1
    movieDurationSecs = [];
end

if isempty(movieDurationSecs)
    movieDurationSecs = 10;
end

try
    % 이 스크립트는 OpenGL 기반 Psychtoolbox 버전에서만 사용할 수 있는
    % Psychtoolbox 명령을 호출합니다. (지금까지는 OS X Psychtoolbox만
    % OpenGL 기반입니다.) OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
    % 실행하려고 하면 AssertPsychOpenGL 명령이 오류 메시지를 출력합니다.
    % [역주] 원문의 AssertPsychOpenGL은 존재하지 않는 함수명이며, 실제로 호출하는 함수는 아래의 AssertOpenGL입니다.
    AssertOpenGL;

    % 화면 목록을 가져와 화면 번호가 가장 큰 것을 선택합니다.
    % Screen 0은 정의상 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대가
    % 연결된 경우 메뉴 막대가 없는 쪽을 자극 디스플레이로 쓰는 경우가 많습니다.
    % 디스플레이 번호가 가장 큰 화면을 고르는 것은 자극을 어디에 표시할지에
    % 대한 가장 합리적인 추정입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 흰색과 검은색에 해당하는 색상 값을 찾습니다. 보통 검은색은 항상 0,
    % 흰색은 255이지만, PsychImaging() 명령으로 고정밀도 프레임버퍼 모드를
    % 활성화하면 이 규칙이 성립하지 않으므로 WhiteIndex와 BlackIndex
    % 함수로 실제 값을 조회합니다:
    white=WhiteIndex(screenNumber);
    black=BlackIndex(screenNumber);

    % 일부 그래픽 카드에서 반올림 아티팩트가 생기지 않도록 회색 값을
    % 정수로 반올림합니다:
    gray=round((white+black)/2);

    % 이렇게 하면 부동소수점 프레임버퍼에서도 회색 값이 잘 정의됩니다.
    % 이 데모에서는 꼭 필요한 작업은 아닙니다:
    if gray == white
        gray=white / 2;
    end

    % 주어진 흰색·회색 값에 대한 대비 증가폭('inc') 범위:
    inc=white-gray;

    % 이중 버퍼 전체 화면 창을 열고 기본 배경색을 회색으로 설정합니다:
    w = Screen('OpenWindow',screenNumber, gray);

    % 동영상의 각 프레임을 계산하고, MATLAB 행렬에 저장된 그 프레임들을
    % 'MakeTexture'로 Psychtoolbox OpenGL 텍스처로 변환합니다:
    numFrames=12; % 이동 격자의 시간 주기(프레임 단위)
    for i=1:numFrames
        phase=(i/numFrames)*2*pi;
        %phase=mod(i,2)*pi+pi/2;
        % 격자
        [x,y]=meshgrid(-200:200,-200:200);
        angle=30*pi/180; % 방향 30도.
        f=0.05*2*pi; % 주기/픽셀
        %f=0;
        a=cos(angle)*f;
        b=sin(angle)*f;
        m=exp(-((x/90).^2)-((y/90).^2)).*sin(a*x+b*y+phase);
        tex(i)=Screen('MakeTexture', w, round(gray+inc*m)); %#ok<AGROW>
    end

    % 정해진 시간 동안 동영상 애니메이션을 실행합니다.
    frameRate=Screen('FrameRate',screenNumber);

    % MacOSX에서 프레임 레이트를 모르면 'FrameRate'가 0을 반환합니다.
    % 보통은 고정 60Hz 주사율의 평판 디스플레이에서 실행 중이라는 뜻입니다:
    if frameRate == 0
        frameRate=60;
    end

    movieDurationFrames=round(movieDurationSecs * frameRate / waitframes);
    movieFrameIndices=mod(0:(movieDurationFrames-1), numFrames) + 1;
    priorityLevel=MaxPriority(w);
    Priority(priorityLevel);

    Screen('TextSize', w, 24);
    Screen('DrawText', w, 'Measuring monitor refresh interval... This can take up to 20 seconds...', 10, 10, 255);
    Screen('Flip', w);

    ifi = Screen('GetFlipInterval', w);

    % VBL에 동기화하고 "WaitBlanking" 흉내 내기를 위한 초기 VBL 타임스탬프를
    % 얻기 위해 초기 Flip을 수행합니다:
    vbl=Screen('Flip', w);

    for i=1:movieDurationFrames
        % 이미지를 그립니다:
        Screen('DrawTexture', w, tex(movieFrameIndices(i)));

        % 새 방식: waitframes번째 모니터 갱신마다 한 번씩만 Flip합니다.
        % 이를 위해, Flip이 다음 가능한 VBL에 표시되도록 그 이후 시점을 계산합니다.
        % 이 시점은 마지막 Flip이 일어난 시각(=vbl)에서 waitframes * ifi초 뒤여야
        % 합니다. ifi는 모니터 갱신 간격입니다. 타이밍 지터(jitter)나 반올림
        % 오차를 고려할 여유를 두기 위해 프레임 지속 시간의 0.5배를 뺍니다.
        % 이것은 예전 PTB의 Screen('WaitBlanking', w, waitframes)와 기본적으로
        % 같은 역할을 합니다...
        vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);
    end

    Priority(0);

    % 모든 Texture를 닫습니다. Screen('CloseAll')이 알아서 처리하므로 꼭 필요한
    % 작업은 아닙니다. 하지만 닫히지 않은 Texture에 대해 Psychtoolbox가
    % 경고하는 것을 피할 수 있습니다. Screen('CloseAll')을 호출할 때 열린
    % Texture가 10개를 넘으면 경고가 발생하는데, 여기서는 Texture가
    % 12개입니다:
    Screen('Close');

    % 창을 닫습니다:
    sca;
catch
    % 이 "catch" 섹션은 위의 "try" 섹션에서 오류가 발생했을 때 실행됩니다.
    % 중요한 점은 화면 창이 열려 있으면 여기서 닫는다는 것입니다.
    sca;
    Priority(0);
    psychrethrow(psychlasterror);
end % try..catch 종료
