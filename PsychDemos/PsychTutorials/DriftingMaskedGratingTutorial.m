function DriftingMaskedGratingTutorial(angle, cyclespersecond, f, drawmask)
% function DriftDemo2(angle, cyclespersecond, f, drawmask)
% ___________________________________________________________________
%
% 새로운 Screen('DrawTexture') 명령으로 움직이는(drifting) 격자를 표시합니다.
% OS X Psychtoolbox에서 Screen('DrawTexture')는 Screen('CopyWindow')를 대체합니다.
% 데모는 약 20초가 지나거나 사용자가 키를 누르면 종료됩니다.
%
% 이 데모는 격자 Texture 하나만으로 실시간 움직이는 격자를 그리는 법을 보여 줍니다.
% 먼저 정지된 사인파 격자로 Texture 하나를 만듭니다. 이어서 매 프레임마다 사인파
% Texture의 직사각형 일부 영역만 화면에 그리는데, 기본적으로 조리개(Aperture)를 통해
% Texture를 보여 주는 것입니다. 이 일부 영역, 즉 "조리개"를 매 프레임 조금씩
% 이동시켜 격자가 움직이는 듯한 인상을 만듭니다.
%
% 또한 알파 블렌딩을 사용해 가우시안 투명도 마스크(투명도 레이어가 있는 Texture)로
% 격자를 마스킹하는 방법도 보여 줍니다.
%
% 마지막으로 회전해서 그리는 방법과, 구형 OS-9의 'WaitBlanking' 명령을 새로운
% 'Flip' 명령으로 대체하는 방법을 시연합니다.
%
% 입력 인자:
%
% angle = 수직 방향을 기준으로 한 격자의 회전 각도.
% cyclespersecond = 초당 주기 수로 나타낸 격자의 이동 속도.
% f = 픽셀당 주기 수로 나타낸 격자의 공간주파수.
% drawmask = 1로 설정하면 격자 위에 가우시안 조리개를 덧그립니다.
%
% CopyWindow vs. DrawTexture:
%
% OS 9 Psychtoolbox에서는 모든 시간에 민감한 이미지 표시, 특히 애니메이션 자극의
% 동영상 프레임 표시에 Screen('CopyWindow')를 사용했습니다. 반면
% Screen('DrawTexture')는 모든 그래픽 요소 표시에 쓰는 것이 아니라 MATLAB 행렬을
% 표시할 때만 사용해야 합니다. 선, 사각형, 타원 같은 다른 모든 그래픽 요소는
% 애니메이션 전에 오프스크린 창에 렌더링하지 말고, 애니메이션 중에 화면 창에
% 직접 그리는 것을 권장합니다.
%
% _________________________________________________________________________
% 
% 함께 보기: PsychDemos, MovieDemo

% HISTORY
%  6/7/05    mk     Adapted from Allen Ingling's DriftDemoOSX.m 

if nargin<4
    % 기본값: 가우시안 투명도 마스크로 격자를 마스킹합니다:
    drawmask=1;
end

if nargin<3
    % 격자 공간주파수(주기/픽셀)
    f=0.05;
end

if nargin<2
    % 격자의 이동 속도(초당 주기 수):
    cyclespersecond=1;
end

if nargin<1
    % 격자의 회전 각도: 기본값은 30도입니다.
    angle=30;
end

movieDurationSecs=20;   % 20초 후 데모를 자동으로 중단합니다.
texsize=100;            % 격자 이미지의 절반 크기.

% Screen('Preference', 'SkipSyncTests', 1);

try
	% 이 스크립트는 OpenGL 기반 Psychtoolbox 버전에서만 사용할 수 있는 명령을
	% 호출합니다. (지금까지는 OS X Psychtoolbox가 유일한 OpenGL 기반
	% Psychtoolbox입니다.) OpenGL Psychtoolbox가 없는 컴퓨터에서 이 스크립트를
	% 실행하려고 하면 AssertOpenGL 명령이 오류 메시지를 출력합니다.
	AssertOpenGL;
	
	% 화면 목록을 가져와 화면 번호가 가장 큰 화면을 선택합니다.
	% 화면 0은 정의상 메뉴 막대가 있는 디스플레이입니다. 모니터 두 대를 연결한 경우
	% 보통 메뉴 막대가 없는 쪽을 자극 표시용 화면으로 사용합니다. 화면 번호가 가장 큰
	% 디스플레이를 고르는 것이 자극을 어디에 표시할지에 대한 가장 좋은 추정입니다.
	screens=Screen('Screens');
	screenNumber=max(screens);
	
    % 흰색과 검은색에 해당하는 색상 값을 찾습니다. 현재 OS X에서는 true color만
	% 지원하므로 스칼라 색상 인자에 대해 검정은 항상 0, 흰색은 255이지만,
	% 다른 플랫폼에서는 이 규칙이 성립하지 않을 수 있고, OS X에서도 다른
	% 색 심도(color depth) 모드를 추가하면 더 이상 성립하지 않을 수 있습니다.
	white=WhiteIndex(screenNumber);
	black=BlackIndex(screenNumber);
	gray=(white+black)/2;
	if round(gray)==white
		gray=black;
	end
	inc=white-gray;
	
	% 더블 버퍼링되는 전체 화면 창을 열고, 회색 배경을
	% 전면/후면 버퍼에 그립니다:
	[w screenRect]=Screen('OpenWindow',screenNumber, gray);

    % 알파 블렌딩을 활성화합니다:
    Screen('BlendFunction', w, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

    % 초기 회색 화면을 표시합니다:
    Screen('Flip', w);

    % 격자 파라미터를 계산합니다:
    p=ceil(1/f);  % 픽셀/주기
    fr=f*2*pi;
    visiblesize=2*texsize+1;

    % 정지된 격자 이미지 하나를 만듭니다:
    [x,y]=meshgrid(-2*texsize:2*texsize + p, -texsize:texsize);
    grating=gray + inc*cos(fr*x);

    % 격자를 Texture에 저장합니다:
    gratingtex=Screen('MakeTexture', w, grating);

    % 가우시안 투명도 마스크 하나를 만들어 Texture에 저장합니다:
    mask=ones(2*texsize+1, 2*texsize+1, 2) * gray;
    [x,y]=meshgrid(-1*texsize:1*texsize,-1*texsize:1*texsize);
    mask(:, :, 2)=white * (1 - exp(-((x/45).^2)-((y/45).^2)));
    masktex=Screen('MakeTexture', w, mask);
    
    % 모니터 갱신 간격(초)을 조회합니다:
    ifi=Screen('GetFlipInterval', w);
    
    waitframes = 1;
    waitduration = waitframes * ifi;
    
    % 주어진 waitduration을 기준으로, 요청한 격자 속도(초당 주기 수)를
    % "프레임당 픽셀 수" 이동량으로 변환합니다. 이것은 다시 그릴 때마다
    % "조리개"를 이동시킬 픽셀 수입니다:
    shiftperframe= cyclespersecond * p * waitduration;
    
    Screen('TextSize', w, 24);
    
    % 슬라이드 1: 정지된 격자 Texture:
    [xp yp] = DrawFormattedText(w, 'Step 1: Generate a single static texture which shows the periodic grating pattern: The texture must contain at least two full periods of the pattern.\nPress a key to continue.\n\n', 0, 20, 0, 50);
    cmd = 'gratingtex = Screen(''MakeTexture'', w, gratingmatrix);\nScreen(''DrawTexture'', w, gratingtex);';
    [xp yp] = DrawFormattedText(w, cmd, xp, yp, 255);
    Screen('DrawTexture', w, gratingtex);
    Screen('Flip', w);

    GetClicks(w);
    
    % 슬라이드 2: Texture에서 조리개를 잘라 내어 같은 크기의
    % dstRect에 렌더링합니다:

    autodrift = 0;
    xoffset = 0;
    angle = 0;
    i=0;

    while (1)
        [x y buttons] = GetMouse(w);

        if buttons(1) && ~autodrift
            xoffset = x - 100;
            xoffset = max(xoffset, 0);
            xoffset = min(xoffset, 2*texsize);
        end
              
        if buttons(2)
            autodrift = mod(autodrift+1, 3);
            while buttons(2)
                [x y buttons] = GetMouse(w);
            end
        end
        
        if autodrift >= 1
            % 프레임마다 격자를 "shiftperframe" 픽셀씩 이동시킵니다:
            xoffset = mod(i*shiftperframe,p);
            i=i+1;
            
            if buttons(1)
                angle = x / RectWidth(screenRect) * 360.0;
            end
        end
                
        if autodrift == 0
            [xp yp] = DrawFormattedText(w, 'Step 2: Cut out a rectangular subregion ''srcRect'' from the texture and draw it to the screen area ''dstRect'' of same size. The texture is shown through an aperture.\nMoving the aperture creates apparent smooth motion. - Try it with the mouse!\nPress a key to continue.\n\n', 0, 20, 0, 50);
        else
            if autodrift >= 1
                [xp yp] = DrawFormattedText(w, 'Step 3: Horizontal shifting of the cut-out aperture region ''srcRect'' creates a nice drifting pattern. Subpixel accurate movements are possible due to hardware bilinear texture interpolation.\nPress a key to continue.\n\n', 0, 20, 0, 50);
                if angle~=0
                    [xp yp] = DrawFormattedText(w, '\nIt is also possible to rotate the ''dstRect'' destination region by some angle to create a rotated grating.\n', 0, yp, 0, 50);
                end
            end
            if autodrift == 2
                [xp yp] = DrawFormattedText(w, '\nOne can mask the ''dstRect'' destination region with a ''transparency mask'' texture by use of alpha-blending.\n', 0, yp, 0, 50);                
            end
        end
        
        cmd = 'Screen(''DrawTexture'', w, gratingtex, ';
        yp=yp+20;
        [xp] = DrawFormattedText(w, cmd, 0, yp, 255);
        cmd = 'srcRect, ';
        [xp] = DrawFormattedText(w, cmd, xp, yp, [255 0 0]);
        cmd = 'dstRect';
        [xp] = DrawFormattedText(w, cmd, xp, yp, [255 255 0]);
        if angle==0
            cmd = ');\n';
        else
            cmd = [', ' num2str(angle) ');\n'];
        end
        [xp yp] = DrawFormattedText(w, cmd, xp, yp, 255);
        
        % 정지된 격자 Texture를 그립니다:
        dstRect = OffsetRect(Screen('Rect', gratingtex), 100, yp + 50);
        Screen('DrawTexture', w, gratingtex, [], dstRect);

        % Texture에서 적절히 이동된 직사각형 영역을 잘라 내는
        % 이동된 srcRect를 정의합니다:
        srcRect=[xoffset 0 xoffset + visiblesize visiblesize];
        apertRect = OffsetRect(srcRect, 100, yp + 50);
        Screen('FrameRect', w, [255 0 0], apertRect, 4);
        % 화면에 그릴 사각형을 정의합니다:
        dstRect=[0 0 visiblesize visiblesize];
        dstRect=OffsetRect(dstRect, 600, yp + 150);
        Screen('DrawLine', w, [255 0 0 128], apertRect(1), apertRect(2), dstRect(1), dstRect(2), 4);
        Screen('DrawLine', w, [255 0 0 128], apertRect(3), apertRect(2), dstRect(3), dstRect(2), 4);
        Screen('DrawLine', w, [255 0 0 128], apertRect(1), apertRect(4), dstRect(1), dstRect(4), 4);
        Screen('DrawLine', w, [255 0 0 128], apertRect(3), apertRect(4), dstRect(3), dstRect(4), 4);
        % 격자 Texture를 그립니다:
        Screen('DrawTexture', w, gratingtex, srcRect, dstRect, angle);
        Screen('FrameRect', w, [255 255 0], dstRect, 4);
        
        if autodrift == 2
            maskRect = CenterRectOnPoint(dstRect, x, y);
            xp = 0;
            cmd = sprintf('Screen(''DrawTexture'', w, masktex, [], [%i %i %i %i], %f);\n', maskRect(1), maskRect(2), maskRect(3), maskRect(4), angle);
            [xp] = DrawFormattedText(w, cmd, xp, yp, 255);
            Screen('DrawTexture', w, masktex, [], maskRect, angle);
        end
        
        if KbCheck
            break;
        end
        
        Screen('Flip', w);
    end
        
    KbReleaseWait;
        
    % VBL에 동기화하고 "WaitBlanking" 에뮬레이션을 위한 초기
    % VBL 타임스탬프를 얻기 위해 먼저 Flip을 실행합니다:
    vbl=Screen('Flip', w);

    i=0;
    dstRect = CenterRect(dstRect, screenRect);
    
    % 애니메이션 루프:
    while(1)
        % 프레임마다 격자를 "shiftperframe" 픽셀씩 이동시킵니다:
        xoffset = mod(i*shiftperframe,p);
        i=i+1;
        
        % Texture에서 적절히 이동된 직사각형 영역을 잘라 내는
        % 이동된 srcRect를 정의합니다:
        srcRect=[xoffset 0 xoffset + visiblesize visiblesize];
        
        % 격자 Texture를 "angle"만큼 회전해서 그립니다:
        Screen('DrawTexture', w, gratingtex, srcRect, dstRect, angle);

        if drawmask==1
            % 격자 위에 가우시안 마스크를 덧그립니다. 회전된 이미지를 그릴 때
            % 그래픽 하드웨어 내부의 수치 반올림 오류로 생기는 보간
            % 아티팩트(interpolation artifacts)를 피하려면 실제 크기에서
            % 0.5를 빼 주어야 합니다:
            Screen('DrawTexture', w, masktex, [0 0 visiblesize visiblesize], dstRect, angle);
        end

        angle = angle + 0.1;
        
        % 마지막으로 그린 뒤 'waitframes'번의 모니터 갱신 간격이 지나면 Flip합니다.
        vbl = Screen('Flip', w, vbl + (waitframes - 0.5) * ifi);

        % 아무 키나 눌리면 데모를 중단합니다:
        if KbCheck
            break;
        end
    end

    % 화면 창과 오프스크린 창을 닫는 같은 명령으로
	% Texture도 함께 닫힙니다.
	sca;

catch
    % 이 "catch" 구역은 위 "try" 구역에서 오류가 났을 때 실행됩니다.
    % 중요한 점은 화면 창이 열려 있으면 반드시 닫아 준다는 것입니다.
    sca;
    psychrethrow(psychlasterror);
end % try..catch 종료
