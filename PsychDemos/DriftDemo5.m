function DriftDemo5(angle, cyclespersecond, f, drawmask)
% function DriftDemo5(angle, cyclespersecond, f, drawmask)
% ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령으로 움직이는 격자(grating)를 표시합니다.
%
% 이 데모는 원형 aperture를 통해 움직이는 두 개의 사인 격자를 보여줍니다.
% 첫 번째 이동 격자는 고리(annulus)로 둘러싸여 있는데, 이 고리에는 다른
% 방향의 두 번째 이동 격자가 보입니다.
%
% 데모는 키를 누르거나 20초가 지나면 끝납니다.
%
% 이 데모는 원형 aperture로 격자를 가리기 위해 alpha-blending과 color buffer
% masking을 사용합니다.
%
% 매개변수:
%
% angle = 수직 방향을 기준으로 한 격자의 각도.
% cyclespersecond = 격자의 속도(초당 사이클 수). f = 격자의 주파수
% (픽셀당 사이클 수).
% drawmask = 1로 설정하면 격자 위에 가우시안 aperture를 그립니다.
% _________________________________________________________________________
%
% see also: PsychDemos, MovieDemo

% HISTORY
% 4/1/09 mk Adapted from Allen Ingling's DriftDemo.m

if nargin < 4 || isempty(drawmask)
    % 기본적으로 투명도 마스크로 격자를 가립니다:
    drawmask=1;
end;

if nargin < 3 || isempty(f)
    % 격자 주파수(픽셀당 사이클)
    f=0.05;
end;

if nargin < 2 || isempty(cyclespersecond)
    % 격자의 속도(초당 사이클 수):
    cyclespersecond=1;
end;

if nargin < 1 || isempty(angle)
    % 격자의 각도: 기본값은 30도입니다.
    angle=30;
end;

movieDurationSecs=20; % 20초 후 데모를 중단합니다.
texsize=300; % 격자 이미지 크기의 절반.

try
    AssertOpenGL;

    % 화면 목록을 가져와 가장 높은 화면 번호를 가진 화면을 고릅니다.
    screenNumber=max(Screen('Screens'));

    % 흰색과 검은색에 해당하는 색상 값을 찾습니다.
    white=WhiteIndex(screenNumber);
    black=BlackIndex(screenNumber);

    % 일부 그래픽 카드에서 반올림 오차가 생기지 않도록 회색 값을 정수로
    % 반올림합니다:
    gray=round((white+black)/2);

    % 이렇게 하면 부동소수점 framebuffer에서도 gray가 잘 정의됩니다.
    % 이 데모에서는 엄밀히 필요하지는 않습니다:
    if gray == white
      gray=white / 2;
    end

    inc=white-gray;

    % 회색 배경으로 이중 버퍼 전체 화면 창을 엽니다:
    [w screenRect]=Screen('OpenWindow',screenNumber, gray);

    % 격자의 매개변수를 계산합니다:
    p=ceil(1/f); % 픽셀/사이클, 올림 처리.
    fr=f*2*pi;
    visiblesize=2*texsize+1;
    visible2size=visiblesize/2;

    % 정적인 격자 이미지 하나를 만듭니다:
    % MK: 전체 격자를 정의하려면 Texture 행 하나(즉 높이 1픽셀)만 있으면
    % 됩니다! 아래 DrawTexture 호출에서 srcRect가 그보다 "높으면"
    % (즉 visibleSize >> 1), GPU가 픽셀 행을 자동으로 복제합니다. 높이가 1픽셀이면
    % 메모리와 메모리 대역폭을 절약하므로 잠재적으로 더 빠릅니다.
    [x,y]=meshgrid(-texsize:texsize + p, 1);
    grating=gray + inc*cos(fr*x);

    [x2,y2]=meshgrid(-texsize/2:texsize/2 + p, 1);
    m=cos(fr*x2);
    grating2=gray + inc*m;


    % 격자를 Texture에 저장합니다:
    gratingtex=Screen('MakeTexture', w, grating);
    grating2tex=Screen('MakeTexture', w, grating2);

    % 이진(binary) 투명도 마스크 하나를 만들어 Texture에 저장합니다:
    mask=ones(2*texsize+1, 2*texsize+1, 2) * gray;
    [x,y]=meshgrid(-1*texsize:1*texsize,-1*texsize:1*texsize);
    mask(:, :, 2) = white * (1-(x.^2 + y.^2 <= texsize^2));
    masktex=Screen('MakeTexture', w, mask);

    % 화면에 그릴 사각형의 정의:
    dstRect=[0 0 visiblesize visiblesize];
    dstRect=CenterRect(dstRect, screenRect);

    % 화면에 그릴 사각형의 정의:
    dst2Rect=[0 0 visible2size visible2size];
    dst2Rect=CenterRect(dst2Rect, screenRect);

    % 모니터 refresh 간격의 길이를 조회합니다:
    ifi=Screen('GetFlipInterval', w);

    waitframes = 1;
    waitduration = waitframes * ifi;

    % ceil() 연산 없이 p를 다시 계산합니다.
    % 그렇지 않으면 반올림 때문에 drift 속도가 틀어집니다!
    p=1/f; % 픽셀/사이클

    % 요청한 격자 속도(초당 사이클 수)를 주어진 waitduration을 가정해
    % "프레임당 픽셀 수"라는 shift 값으로 변환합니다. 이는 매번 다시 그릴 때
    % "aperture"를 이동시킬 픽셀 수입니다:
    shiftperframe= cyclespersecond * p * waitduration;

    % VBL과 동기화하고 "WaitBlanking" 에뮬레이션을 위한 초기 VBL-Timestamp를
    % 얻기 위해 먼저 Flip을 실행합니다:
    vbl=Screen('Flip', w);

    % 사용자가 키를 눌러 중단하지 않으면 최대 'movieDurationSecs'초 동안
    % 실행합니다.
    vblendtime = vbl + movieDurationSecs;
    i=0;

    % 애니메이션 루프:
    while (vbl < vblendtime) && ~KbCheck

        % 프레임마다 "shiftperframe"픽셀만큼 격자를 이동시킵니다:
        xoffset = mod(i*shiftperframe,p);
        i=i+1;

        % Texture에서 알맞게 이동한 직사각형 영역을 잘라 내는, 이동된
        % srcRect를 정의합니다:
        srcRect=[xoffset 0 xoffset + visiblesize visiblesize];
        src2Rect=[xoffset 0 xoffset + visible2size visible2size];

        % "angle"만큼 회전한 격자 Texture를 그립니다:
        Screen('DrawTexture', w, gratingtex, srcRect, dstRect, angle);

        if drawmask==1
            % 격자 위에 aperture를 그립니다:
            Screen('DrawTexture', w, masktex, [0 0 visiblesize visiblesize], dstRect, angle);
        end;

        % alpha-blending을 끄고, 이후 그리기를 alpha 채널로 제한합니다:
        Screen('Blendfunction', w, GL_ONE, GL_ZERO, [0 0 0 1]);
        
        % framebuffer alpha 채널에서 'dstRect' 영역을 0으로 지웁니다:
        Screen('FillRect', w, [0 0 0 0], dst2Rect);
        
        % 'dstRect' 원형 영역을 alpha 값 255로 채웁니다:
        Screen('FillOval', w, [0 0 0 255], dst2Rect);
        
        % DeSTination alpha blending을 켜고 모든 color 채널에 대한 그리기를
        % 다시 활성화합니다. 이후 그리기 명령은 framebuffer의 alpha 값이
        % 0보다 큰 곳, 즉 우리의 경우 'FillOval' 명령으로 alpha가 255로
        % 설정된 원형 'dst2Rect' aperture 안에만 그립니다:
        Screen('Blendfunction', w, GL_DST_ALPHA, GL_ONE_MINUS_DST_ALPHA, [1 1 1 1]);
        
        % 2번째 격자 Texture를 alpha == 255인 원형 aperture 안에만,
        % 90도 각도로 그립니다:
        Screen('DrawTexture', w, grating2tex, src2Rect, dst2Rect, 90);
        
        % 다음 그리기 반복을 위해 alpha blending 모드를 복원합니다:
        Screen('Blendfunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

        % 마지막으로 다시 그린 뒤 'waitframes' 모니터 refresh 간격 후에
        % Flip합니다.
        vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);
    end;

    Priority(0);
    sca;

catch
    % 아래 "try" 구역에서 오류가 나면 이 "catch" 구역이 실행됩니다.
    % 무엇보다 중요한 것은 열려 있는 onscreen 창을 닫아 주는 일입니다.
    sca;
    Priority(0);
    psychrethrow(psychlasterror);
end %try..catch..
