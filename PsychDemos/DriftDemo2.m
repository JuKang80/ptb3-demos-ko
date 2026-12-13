function DriftDemo2(angle, cyclespersecond, f, drawmask, gratingsize)
% function DriftDemo2([angle=30][, cyclespersecond=1][, f=0.05][, drawmask=1][, gratingsize=400])
% (한글 주석 번역판 - 실행 코드 원본 100% 동일)
% ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령으로 움직이는(drifting) 격자를 표시합니다.
% Psychtoolbox 3에서는 Screen('DrawTexture')가 기존 Screen('CopyWindow')를 대체합니다.
% 약 20초가 지나거나 사용자가 키를 누르면 데모가 종료됩니다.
%
% 이 데모는 단 하나의 1차원 격자 텍스처만으로 실시간 2차원 움직이는 격자를 그리는 법을 보여줍니다.
% 먼저 정지된 코사인 격자 텍스처 1장을 만든 뒤, 매 프레임마다 그 텍스처의 직사각형 일부 영역(조리개)만
% 잘라서 화면에 그립니다. 이 영역을 매 프레임 옆으로 조금씩 이동시키면 격자가 흐르는 것처럼 보입니다.
%
% 또한 알파 블렌딩을 이용해 가우시안 투명 마스크(투명도 레이어가 있는 텍스처)로 격자를 마스킹하는 방법,
% 회전해서 그리는 방법, 그리고 구형 OS-9 'WaitBlanking' 대신 'Flip'으로 타이밍을 맞추는 방법도 보여줍니다.
%
% 선택 입력 인자:
%
% angle           = 수직 방향 기준 격자의 회전 각도 (도)
% cyclespersecond = 격자 이동 속도 (초당 주기 수)
% f               = 격자 공간주파수 (픽셀당 주기 수)
% drawmask        = 1로 설정하면 격자 위에 가우시안 원형 마스크를 덧그림
% gratingsize     = 화면에 표시되는 격자 크기 (픽셀)
%
% CopyWindow vs. DrawTexture:
%
% 구형 OS 9 Psychtoolbox에서는 모든 이미지·애니메이션에 Screen('CopyWindow')를 썼지만,
% PTB-3에서는 MATLAB 행렬 이미지를 그릴 때만 Screen('DrawTexture')를 사용하고,
% 선·사각형·원 같은 일반 도형은 오프스크린 창 대신 화면 창에 직접 그리는 것을 권장합니다.
%
% _________________________________________________________________________
%
% 참고: PsychDemos, MovieDemo

% HISTORY (원본 유지)
%  6/7/05    mk     Allen Ingling의 DriftDemoOSX.m을 기반으로 수정
%  2/28/09   mk     소소한 수정·개선 및 주석 보강

if nargin < 5
    gratingsize = [];
end

if isempty(gratingsize)
    % 기본값: 화면에 보이는 격자 크기는 400 x 400 픽셀
    gratingsize = 400;
end

if nargin < 4
    drawmask = [];
end

if isempty(drawmask)
    % 기본값: 가우시안 투명 마스크로 격자를 마스킹함
    drawmask=1;
end;

if nargin < 3
    f = [];
end

if isempty(f)
    % 격자 공간주파수(주기/픽셀): 기본값은 픽셀당 0.05주기 (= 20픽셀당 1주기)
    f=0.05;
end;

if nargin < 2
    cyclespersecond = [];
end

if isempty(cyclespersecond)
    % 격자 이동 속도(초당 주기 수): 기본값 초당 1주기
    cyclespersecond=1;
end;

if nargin < 1
    angle = [];
end

if isempty(angle)
    % 격자 회전 각도: 기본값 30도
    angle=30;
end;

movieDurationSecs=20;   % 20초가 지나면 데모 자동 종료

% 격자 이미지의 절반 크기(반지름) 정의
texsize=gratingsize / 2;

% Screen('Preference', 'SkipSyncTests', 1);

try
    % 이 스크립트는 OpenGL 기반 Psychtoolbox 명령만 사용합니다.
    % OpenGL Psychtoolbox가 없는 환경에서 실행하면 AssertOpenGL이 에러 메시지를 출력합니다.
    AssertOpenGL;

    % 연결된 화면 목록을 조회해 가장 큰 번호의 화면을 선택합니다.
    % Screen 0은 메뉴바가 있는 기본 화면이며, 듀얼 모니터에서는 보통 메뉴바 없는 외부 모니터가
    % 자극 제시용이므로 가장 큰 번호를 선택하는 것이 표준 관례입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 흰색·검은색에 해당하는 색상 값을 조회합니다.
    % 보통 검정=0, 흰색=255이지만 PsychImaging 고정밀 모드에서는 달라질 수 있으므로 함수로 조회합니다.
    white=WhiteIndex(screenNumber);
    black=BlackIndex(screenNumber);

    % 일부 그래픽카드의 반올림 오차(아티팩트)를 피하기 위해 회색을 정수로 반올림합니다.
    gray=round((white+black)/2);

    % 부동소수점 프레임버퍼에서도 회색이 정상 정의되도록 보정합니다.
    if gray == white
        gray=white / 2;
    end

    % 주어진 white와 gray 기준의 대비 증감 폭('inc') 계산
    inc=white-gray;

    % 기본 배경색이 회색인 더블 버퍼 전체 화면 창을 엽니다.
    [w screenRect]=Screen('OpenWindow',screenNumber, gray);

    if drawmask
        % 가우시안 원형 마스크와 움직이는 사인 격자를 부드럽게 합성하기 위해 알파 블렌딩 활성화
        Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    end
    
    % 격자 파라미터 계산:
    
    % 먼저 1주기당 픽셀 수(p)를 올림하여 정수 픽셀로 계산합니다.
    p=ceil(1/f);
    
    % 공간주파수를 라디안 단위로 변환합니다.
    fr=f*2*pi;
    
    % 화면에 보일 격자 크기: 텍스처 중심 대칭을 맞추기 위해 홀수(2*texsize + 1)로 설정합니다.
    visiblesize=2*texsize+1;

    % 정지된 격자 이미지 1장 생성:
    %
    % 세로 1픽셀짜리 1차원 가로 줄만 만들어도, 아래 DrawTexture에서 srcRect 높이를
    % visiblesize로 크게 지정하면 GPU가 자동으로 세로로 복제해 줍니다(메모리 및 대역폭 절약).
    % 다만 옆으로 밀 수 있도록 보이는 폭에 1주기(p)를 더한 2*texsize + p 열이 필요합니다.
    x = meshgrid(-texsize:texsize + p, 1);
    
    % 실제 코사인 격자 밝기(0~255) 계산
    grating=gray + inc*cos(fr*x);

    % 1차원(1행) 격자를 GPU 텍스처로 저장
    gratingtex=Screen('MakeTexture', w, grating);

    % 가우시안 투명 마스크 1장을 만들어 텍스처로 저장:
    % 마스크는 2차원 원형이므로 1줄로 줄일 수 없고 격자 전체 크기의 2차원 행렬로 만듭니다.
    % 2층(2채널) 텍스처: 1층은 화면 배경과 같은 회색(gray),
    % 2층은 투명도(알파 채널)로 가우시안(exp) 조리개 마스크를 채웁니다.
    mask=ones(2*texsize+1, 2*texsize+1, 2) * gray;
    [x,y]=meshgrid(-1*texsize:1*texsize,-1*texsize:1*texsize);
    mask(:, :, 2)= round(white * (1 - exp(-((x/90).^2)-((y/90).^2))));
    masktex=Screen('MakeTexture', w, mask);

    % 시스템에서 사용 가능한 최대 프로세스 우선순위 조회
    priorityLevel=MaxPriority(w); %#ok<NASGU>

    % 구형 컴퓨터 과부하를 피하기 위해 이 데모에서는 Priority()를 꺼 두었습니다.
    % 정밀한 타이밍이 필요하면 아래 주석을 해제하세요.
    %Priority(priorityLevel);
    
    % 화면에 격자를 그릴 사각형 위치(dstRect) 정의:
    % 보이는 격자 크기대로 만들어 화면 정중앙에 배치합니다.
    dstRect=[0 0 visiblesize visiblesize];
    dstRect=CenterRect(dstRect, screenRect);

    % 모니터 1프레임 갱신 간격(초) 조회
    ifi=Screen('GetFlipInterval', w);
    
    % 화면 갱신 주기 계산:
    
    % waitframes = 1: 모니터가 갱신될 때마다 매 프레임 다시 그립니다.
    % GPU가 느리면 숫자를 키워 n프레임마다 그리게 할 수 있으며, 애니메이션 속도도 자동 보정됩니다.
    % 단, 빠른 고주파 격자는 시간 앨리어싱을 피하려면 나이퀴스트 표본화 정리를 만족해야 합니다.
    waitframes = 1;
    
    % 프레임 수를 초 단위 대기 시간으로 변환
    waitduration = waitframes * ifi;
    
    % 위에서 ceil()로 올렸던 p를 반올림 오차 없는 정확한 1주기 픽셀 수(1/f)로 재계산합니다.
    p=1/f;  % 픽셀/주기

    % 원하는 초당 이동 속도(cyclespersecond)를 프레임당 이동 픽셀 수(shiftperframe)로 변환합니다.
    shiftperframe= cyclespersecond * p * waitduration;

    % 첫 Flip을 실행해 수직동기화(VBL)에 맞추고 기준 타임스탬프를 얻습니다.
    vbl=Screen('Flip', w);

    % 키 입력으로 중단하지 않으면 최대 movieDurationSecs(20초) 동안 실행합니다.
    vblendtime = vbl + movieDurationSecs;
    i=0;
    
    % 애니메이션 루프:
    while vbl < vblendtime
        % 매 프레임 shiftperframe 픽셀씩 이동하고, 1주기(p)를 넘으면 mod로 처음 위치로 되돌립니다.
        % 소수점 xoffset도 GPU의 이중선형 보간(bilinear interpolation)으로 부드럽게 처리됩니다.
        xoffset = mod(i*shiftperframe,p);
        i=i+1;
        
        % 텍스처에서 잘라낼 이동된 사각형 영역(srcRect) 지정:
        % 텍스처 높이는 1픽셀이지만 세로 범위를 0~visiblesize로 주면 GPU가 자동으로 복제합니다.
        srcRect=[xoffset 0 xoffset + visiblesize visiblesize];
        
        % 격자 텍스처를 "angle" 각도만큼 회전해서 화면에 그립니다.
        Screen('DrawTexture', w, gratingtex, srcRect, dstRect, angle);

        if drawmask==1
            % 격자 위에 가우시안 투명 마스크를 덧그립니다.
            Screen('DrawTexture', w, masktex, [0 0 visiblesize visiblesize], dstRect, angle);
        end

        % 마지막 갱신 이후 waitframes 프레임 뒤에 맞춰 정확히 화면 갱신(Flip)합니다.
        % 이 'when' 타임스탬프를 넘기면 자극 제시 타이밍 정밀도가 높아지고 프레임 드랍 감지도 동작합니다.
        vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);

        % 아무 키나 눌리면 데모를 즉시 중단합니다.
        if KbCheck
            break;
        end
    end

    % 프로세스 우선순위를 기본값으로 원복합니다.
    Priority(0);

    % 화면 창과 텍스처를 모두 닫습니다.
    sca;

catch
    % 위 try 구역에서 에러가 발생하면 여기로 넘어와 열린 창과 우선순위를 안전하게 복구합니다.
    sca;
    Priority(0);
    psychrethrow(psychlasterror);
end % try..catch 종료

% 완료!
return;
