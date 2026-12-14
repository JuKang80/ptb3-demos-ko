function AlphaRotateDemo(numFrames, ifis)
% AlphaRotateDemo(numFrames, ifis)
%
% numFrames = 이동 격자(grating)에 사용할 격자 Texture의 개수...
%
% ifis = 각 Texture 하나를 그리는 사이에 기다릴 모니터 refresh 횟수...
%
%
% OS X: ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령으로 회전하는 격자(grating)를 표시합니다.
% OS X Psychtoolbox에서 Screen('DrawTexture')는 Screen('CopyWindow')를
% 대체합니다.
%
% 이 데모는 회전하는 격자를 가우시안 투명도 마스크로 가려 Alpha blending을
% 적용하는 방법을 보여줍니다.
%
% 각 프레임에서 먼저 격자를 그립니다. 그다음 투명도 마스크 역할을 하는
% Texture를 격자 위에 겹쳐 그려 격자의 일부 영역을 가립니다.
%
% _________________________________________________________________________
% 
% see also: PsychDemos, MovieDemo

% HISTORY
%  6/28/04    awi     Adapted from Denis Pelli's DriftDemo.m for OS 9 
%  7/18/04    awi     Added Priority call.  Fixed.
%  9/8/04     awi     Added Try/Catch, cosmetic changes to comments and see also.
%  1/9/05     mk      Adapted from awi's DriftDemoOSX.                 
%  5/13/05    mk      Alpha-Blending reenabled, new VBL-Syncing enabled...
%  5/23/05    mk      Bugs fixed that made it fail on Matlab 6

if nargin<2
    ifis=2;
end;

if nargin<1
    numFrames=1
end;

try
	% 이 스크립트는 OpenGL 기반 Psychtoolbox 버전에서만 쓸 수 있는 Psychtoolbox
	% 명령을 호출합니다. (현재로선 OS X Psychtoolbox가 유일한 OpenGL 기반
	% Psychtoolbox입니다.) OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
	% 실행하려고 하면 AssertOpenGL 명령이 오류 메시지를 냅니다.
	AssertOpenGL;
	
	% 화면 목록을 가져와 가장 높은 화면 번호를 가진 화면을 고릅니다.
	% 정의상 Screen 0은 메뉴 바가 있는 디스플레이입니다. 모니터가 두 대 연결된
	% 경우 메뉴 바가 없는 쪽을 자극 표시용으로 쓰는 일이 많습니다. 화면 번호가
	% 가장 높은 디스플레이를 고르는 것이 자극을 어디에 띄우고 싶은지에 대한
	% 가장 그럴듯한 추측입니다.
	screens=Screen('Screens');
	screenNumber=max(screens);

    % 전체 화면 이중 버퍼(double-buffered) 창을 엽니다:
	w=Screen('OpenWindow',screenNumber);
    [width, height]=Screen('WindowSize', w);

    % 적절한 blend 함수로 alpha blending을 켭니다. alpha-mask(가우시안
    % aperture)를 그리려면 필요합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

	% 흰색과 검은색에 해당하는 색상 값을 찾습니다. OS X에서는 현재 true color만
	% 지원하므로 스칼라 색상 인자에 대해 검은색은 항상 0, 흰색은 255입니다.
	% 이 규칙은 다른 플랫폼에서는 성립하지 않으며, OS X에서도 다른 색심도 모드를
	% 추가하면 더 이상 성립하지 않게 됩니다.
	white=WhiteIndex(screenNumber);
	black=BlackIndex(screenNumber);
	gray=(white+black)/2;
	if round(gray)==white
		gray=black;
	end
	inc=white-gray;
	
	% 격자의 각 프레임을 계산하고, MATLAB 행렬에 저장된 이 프레임들을
	% 'MakeTexture'로 Psychtoolbox OpenGL Texture로 변환합니다.
	% numFrames = 이동 격자의 시간 주기(프레임 수)
    s=min(width, height) / 4;
	[x,y]=meshgrid(-s:s-1, -s:s-1);
	angle=30*pi/180; % 방향 30도.
	f=0.01*2*pi; % 픽셀당 사이클
    a=cos(angle)*f;
	b=sin(angle)*f;
                
    % 격자 Texture를 만듭니다:
    for i=1:numFrames
		phase=(i/numFrames)*2*pi;
        m=sin(a*x+b*y+phase);
        gratingtex=(gray+inc*m);
        tex(i)=Screen('MakeTexture', w, gratingtex);
    end
    
    tavg=0;
    
    % 투명도 마스크로 쓸 Luminance+Alpha 행렬을 만듭니다:

    % 레이어 1(Luminance)은 배경의 luminance 값 'gray'로 채웁니다.
    maskblob=ones(2*s, 2*s, 2) * gray;
    % 레이어 2(Transparency, 즉 Alpha)는 가우시안 투명도 마스크로
    % 채웁니다.
    maskblob(:,:,2)=255 - exp(-((x/90).^2)-((y/90).^2))*255;

    % 투명도 마스크 Texture 하나를 만듭니다:
    masktex=Screen('MakeTexture', w, maskblob);
    
    % Screen('OpenWindow') 중에 측정한 값을 바탕으로 모니터 refresh 간격의
    % 실제 길이를 조회합니다...
    ifi_duration = Screen('GetFlipInterval', w)
    
	% 최대 20초의 고정된 시간 동안 동영상 애니메이션을 실행합니다.
	movieDurationSecs=20;

    frameRate=Screen('FrameRate',screenNumber);
	if(frameRate==0)  % MacOSX가 frame rate를 모르면 'FrameRate'는 0을 반환합니다.
        frameRate=60; % 60 Hz는 flat-panel에 좋은 추측입니다...
    end    

    movieDurationFrames=round(movieDurationSecs * frameRate / ifis);
	movieFrameIndices=mod(0:(movieDurationFrames-1), numFrames) + 1;

    % 실시간으로 전환합니다:
    priorityLevel=MaxPriority(w);
    Priority(priorityLevel)

    % 애니메이션을 위해 화면을 준비합니다.
    % 확실한 배경색으로 지우기 위해 회색 전체 화면 사각형을 그립니다:
    Screen('FillRect',w, gray);

    % 회색 배경을 표시하고, flip 시각을 'vbl'에 반환합니다
    vbl = Screen('Flip', w);

    % 애니메이션 루프:
    for i=1:movieDurationFrames
        t1=GetSecs;
        % 현재 프레임의 격자를 그립니다:
        % 새로 추가된 (선택적) 5번째 매개변수 'i'에 주의하세요!
        % Texture의 회전 각도(도)를 지정합니다.
        Screen('DrawTexture', w, tex(movieFrameIndices(i)), [], [], i);

        % 가우시안 alpha 마스크로 다시 덧그려, 결과적으로 alpha blending이
        % 일어나게 합니다:
        Screen('DrawTexture', w, masktex);
        
        % 결과를 화면에 표시합니다. ifis 모니터 refresh 간격마다 새 프레임을
        % 하나만 보여 주고 싶습니다. 따라서 이전 프레임이 표시된 시각 'vbl'로
        %부터 '(ifis - 0.5) * ifi_duration' 뒤를 적절한 표시 시각으로 계산합니다.
        % 구식 PTB의 WaitBlanking에 해당합니다:
        vbl=Screen('Flip', w, vbl + (ifis - 0.5) * ifi_duration);
        
        t1=GetSecs - t1;
        if (i>numFrames)
            tavg=tavg+t1;
        end;
        
        % 키를 눌러도 중단합니다...
        if KbCheck
            break;
        end;
	end;

    % 실시간 모드를 종료합니다:
    Priority(0);

    tavg=tavg / (movieDurationFrames - numFrames)

    % 작업이 끝났습니다. 모든 창과 Texture를 닫습니다:
    sca;
    
catch
    % 아래 "try" 구역에서 오류가 나면 이 "catch" 구역이 실행됩니다.
    % 무엇보다 중요한 것은 열려 있는 onscreen 창을 닫아 주는 일입니다.
    Priority(0);
    sca;
    psychrethrow(psychlasterror);
end %try..catch..
