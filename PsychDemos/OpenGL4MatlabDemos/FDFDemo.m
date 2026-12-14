function FDFDemo(dotDensity, dotLifetime)
% FDFDemo(dotDensity, dotLifetime) - moglFDF를 이용한 "formless dot field"
% 자극 데모입니다.
%
% 이 데모는 moglFDF 함수로 formless dot field를 렌더링하여, 운동으로부터
% 구조(structure from motion) 지각을 만들어 내는 간단한 "formless dot field"
% 무작위 점 운동(random dot motion) 자극을 생성합니다. 자세한 내용은
% "help moglFDF"를 참고하세요.
%
% 이 데모는 무작위 점 자극으로 렌더링된, 회전하는 간단한 3D 구(sphere)를
% 보여 줍니다.
%
% FDFDemo에는 다음과 같은 선택 인자를 넘길 수 있습니다.
%
% dotDensity = 배경과 전경 분포 모두에 사용할 점의 개수입니다. 기본값은
%              10000입니다.
%
% dotLifetime = 점의 수명(프레임 단위)입니다. 기본값은 10프레임입니다.
%
%
% 제어 키:
%
% ESC 키를 누르면 데모가 끝납니다.
%
% SPACE 키를 누르면 천천히 회전하는 구와 정지한 구가 번갈아 바뀝니다.
%
% 'd' 키를 누르면 formless dot field 자극과 디버그 시각화 화면이 번갈아
% 표시됩니다.
%
% 't' 키를 누르면 전경 점을 그릴 때 그려지는 물체의 Texture 맵에 정의된
% 색상을 사용할지 번갈아 설정합니다.
%
% 'r' 키를 누르면 분포를 빈 상태로 초기화한 뒤 점진적으로 다시 만듭니다.
%
% 'h' 키를 누르면 분포를 완전히 새로운 무작위 분포로 초기화합니다.
%
% 왼쪽/오른쪽 화살표 키는 점 밀도(dotDensity 인자)를 5%씩 줄이거나 늘립니다.
%
% 위/아래 화살표 키는 dotLifetime을 +/- 1씩 조절합니다.
%

% History:
% 05/02/08  Written (MK).
% 11/03/08  Documentation update, preparation for public release (MK).
% 11/15/08  Demonstrate new features of moglFDF, allow runtime change of
%           some params (MK).

% 기본 설정을 구성합니다.
if nargin < 1 || isempty(dotDensity)
    % 기본값은 점 10000개입니다.
    dotDensity = 10000;
end

if nargin < 2 || isempty(dotLifetime)
    % 기본값은 점 하나당 수명 10프레임입니다.
    dotLifetime = 10;
end

debug = 0;

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다. 아니면 중단합니다.
AssertOpenGL;

% 통합 키보드 매핑을 설정합니다.
KbName('UnifyKeyNames');
escape = KbName('ESCAPE');
space = KbName('space');
dKey = KbName('d');
rkey = KbName('r');
hkey = KbName('h');
tkey = KbName('t');
upArrow = KbName('UpArrow');
downArrow = KbName('DownArrow');
leftArrow = KbName('LeftArrow');
rightArrow = KbName('RightArrow');

% 표시에 사용할 화면을 찾습니다.
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고, Matlab용 OpenGL
% 래퍼인 mogl을 초기화합니다.
InitializeMatlabOpenGL([], 0);

% 주 디스플레이 화면에 더블 버퍼 전체 화면 창을 엽니다. 빠른 Offscreen
% window 지원을 활성화하고 배경 지우기 색은 검은색으로 둡니다. moglFDF가
% 동작하려면 빠른 Offscreen window 지원이 필요합니다.
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseFastOffscreenWindows');
[win , winRect] = PsychImaging('OpenWindow', screenid, 0);

try
    % 구에 입힐 Texture를 준비합니다. 이미지 파일에서 불러와 생성합니다.
    myimg = imread([PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/earth_512by256.jpg']);

    % 'MakeTexture'를 호출할 때 enforcepot 플래그를 1로 설정해, 이미지로부터 2의
    % 거듭제곱 크기의 특수 Texture를 만듭니다. GL_TEXTURE_2D Texture(== 2의
    % 거듭제곱 크기 Texture)는 OpenGL에서 다루기가 특히 쉽습니다. enforcepot
    % 플래그를 사용할 때는 Texture 이미지 'myimg'의 가로와 세로가 정확히 2의
    % 거듭제곱이어야 하며, 그렇지 않으면 명령이 실패합니다. 허용되는 이미지
    % 가로·세로 크기는 예를 들어 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024,
    % 2048이고, 일부 고급 그래픽 카드에서는 4096픽셀까지 가능합니다. 이 예제
    % 이미지는 512 x 256픽셀 크기입니다...
    mytex = Screen('MakeTexture', win, myimg, [], 1);

    % PTB Texture에 대한 OpenGL 핸들을 가져옵니다. "일반" OpenGL 코드에서
    % 이 Texture를 사용하려면 핸들이 필요합니다.
    [gltex, gltextarget] = Screen('GetOpenGLTexture', win, mytex);

    % moglFDF용 디버그 출력 설정입니다. 실제 물체 렌더링은 -1, 실루엣
    % 렌더링은 1, 일반 동작은 0이 가장 유용합니다.
    moglFDF('DebugFlag', 0);

    % 자극 파라미터입니다.

    % 최종 출력을 그릴 창 크기입니다.
    rect = Screen('Rect', win);
    
    % 데모 물체 표면의 Texture 좌표는 x와 y 방향 모두 0.0에서 1.0 범위입니다.
    texCoordMin   = [0.0 , 0.0];
    texCoordMax   = [1.0 , 1.0];
    
    % 운동을 512 x 512 해상도로 풉니다.
    texResolution = [256 , 256];
    
    % 실루엣 안의 무작위 위치에 있는 점을 그릴 확률입니다. "물체가 유발한 점
    % 운동"을 신호로 보고 잡음을 잡음으로 본다면, 물체 실루엣 안의 일종의
    % "신호 대 잡음비(Signal to noise)"에 해당합니다.
    % 0 - 1 사이의 값이 의미 있습니다.
    BGSilhouetteAcceptanceProbability = 0.0;
    
    % 물체 표면을 샘플링할 전경 점은 최대 'dotDensity'개를 사용합니다.
    % 현재 moglFDF 구현에서는 maxFGDots가 dotLifetime의 정수 배여야 합니다!
    maxFGDots = (1 - BGSilhouetteAcceptanceProbability) * dotDensity;

    % 배경 분포에는 최대 'dotDensity'개의 점을 사용합니다.
    maxBGDots = dotDensity;
    
    % Texture 매핑 토글 플래그를 "texturemapping off"로 초기화합니다.
    textoggle = 1;
    
    % 가림 제거(occlusion culling)를 사용합니다. 3D 물체 표면에서 가려진
    % 부분에 붙을 점은 그리지 않습니다. 기본적으로 이 파라미터를 생략하거나
    % 1보다 크게 설정하면 "가려진" 점까지 모두 그립니다.
    zThreshold = 0.0001;
    
    fdf = moglFDF('CreateContext', win, rect, texCoordMin, texCoordMax, texResolution, maxFGDots, maxBGDots, dotLifetime, zThreshold, BGSilhouetteAcceptanceProbability);
    
    % 3D 물체나 장면을 렌더링하는 명령 문자열을 정의합니다.
    % 이 명령 시퀀스는 현재 방향의 구 'mysphere'를 그립니다. 'mysphere'의
    % 정의는 아래 설정 코드를 참고하세요.
    callbackEvalString = 'gluSphere(mysphere, 0.7, 100, 100);';
    fdf = moglFDF('SetRenderCallback', fdf, callbackEvalString);

    % Texture 매핑이 켜져 있으면, 정적 색상과 Texture를 섞는 방법을
    % 보여 주기 위해 Texture 매핑 셰이더를 불러옵니다.
    if textoggle > 0
        drawShader = LoadGLSLProgramFromFiles('moglFDFTexturedDotsRenderShader.frag', 1);
        glUseProgram(drawShader);
        glUniform1i(glGetUniformLocation(drawShader, 'Image'), 0);

        % 셰이더가 안티에일리어싱 작업을 GPU에 맡기지 않고 점스프라이트
        % (pointsprite) 기반으로 직접 처리하도록 알려 줍니다. 아주 최신
        % GPU(예: NVidia Geforce 8800 이상, OS/X 10.5.6 이상)는 이 작업을
        % 스스로 할 수 있습니다. 이런 경우 doPointSprites를 0으로 두면 약간
        % 빨라질 수 있습니다.
        doPointSprites = 1
        glUniform1i(glGetUniformLocation(drawShader, 'doSmooth'), doPointSprites);

        % mixweight를 지정합니다. 0.0 = 정적 색상만, 1.0 = Texture만,
        % 중간값은 0%에서 100% 사이의 Texture 혼합 비율을 줍니다.
        glUniform1f(glGetUniformLocation(drawShader, 'texWeight'), 0.5);
        glUseProgram(0);
        
        % 2D 전경 점 그리기용 셰이더를 지정합니다.
        fdf = moglFDF('SetDrawShader', fdf, drawShader, [], doPointSprites);
        
        % Texture를 활성화합니다.
        fdf = moglFDF('SetColorTexture', fdf, gltex, gltextarget);
    else
        drawShader = [];
    end
    
    % OpenGL 래퍼가 사용할 수 있도록 온스크린 창의 OpenGL 렌더링 컨텍스트를
    % 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 온스크린 창 'win'에
    % 그려집니다.
    Screen('BeginOpenGL', win);

    % 화면의 가로세로비를 구합니다.
    ar=winRect(4)/winRect(3);

    % 기본 그리기 색을 흰색 (R,G,B)=(1,1,1)으로 설정합니다.
    glColor3f(1,1,1);

    % 깊이 검사로 올바른 가림 처리를 활성화합니다.
    glEnable(GL.DEPTH_TEST);

    % 투영 행렬을 설정합니다. 핀홀(pin-hole) 카메라 모델에 해당하는 원근 투영을
    % 정의하며, 이는 사람의 눈과 일반 실제 카메라를 근사하는 좋은 방법입니다.
    % 뭐, 3줄의 코드로 할 수 있는 최선의 근사치죠 ;-)
    glMatrixMode(GL.PROJECTION);
    glLoadIdentity;

    % 시선에서 25도의 시야각을 사용합니다. 거리 단위로 0.1보다 가깝거나 100보다
    % 먼 물체는 잘려나가며, 가로세로비는 모니터에 맞게 조정됩니다.
    gluPerspective(25,1/ar,0.1,100);

    % modelview 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
    % 정의합니다.
    glMatrixMode(GL.MODELVIEW);
    glLoadIdentity;

    % 카메라 위치를 옮깁니다. (x,y,z)==(0,0,5)에 앉아 원점 (0,0,0)을
    % 바라보며, 위쪽은 (0,1,0) 방향입니다.
    gluLookAt(0,0,5,0,0,0,0,1,0);

    % 배경 지우기 색을 '검은색' (R,G,B,A)=(0,0,0,0)으로 설정합니다.
    glClearColor(0,0,0,0);

    % 백버퍼를 지웁니다. 이 작업은 올바른 가림 처리를 위해 깊이 버퍼도
    % 정리합니다. 장면을 다시 그릴 때(예: 애니메이션 루프)마다 깊이 버퍼를
    % glClear로 지워야 합니다. 그렇지 않으면 가림 처리가 이상하게 꼬입니다...
    glClear;

    % 이 종류의 Texture에 대해 Texture 매핑을 활성화합니다...
    glEnable(gltextarget);

    % Texture를 바인딩해 이후의 모든 물체에 적용되게 합니다.
    % 참고로, 무작위 점 필드 렌더링에서는 Texture를 입히지 않고 Texture
    % 좌표만 사용하므로 이 Texture 설정 전체가 사실 무의미합니다. 그래도
    % 디버그 모드 중 물체를 "평범하게" 렌더링해 보여 주는 모드를 켰을 때
    % 보기 좋으라고 Texture를 적용해 둡니다.
    glBindTexture(gltextarget, gltex);

    % Texture 색상 texel 값이 조명 모델이 계산한 색상을 변조하게 합니다.
    glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);

    % 클램핑(clamping) 동작은 주기적으로 반복하게 합니다.
    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.REPEAT);
    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.REPEAT);

    % 축소(minification)와 확대(magnification) 필터를 설정합니다. 이 설정은
    % 제대로 동작하는 데 매우 중요합니다!
    glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR);
    glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);

    % 구를 quadric 객체로 만듭니다. 간단한 glutSolidSphere 명령은 구에
    % Texture 매핑을 위한 Texture 좌표를 자동으로 지정하지 않기 때문입니다.
    % mysphere는 모든 quadric 함수에 넘겨야 하는 핸들입니다.
    mysphere = gluNewQuadric;

    % quadric 객체의 Texture 좌표 자동 생성을 활성화합니다.
    gluQuadricTexture(mysphere, GL.TRUE);

    % 보기 좋은 각도가 되도록 물체에 정적 회전을 적용합니다.
    % 기본적으로 회전하는 지구를 실제 우주에서의 방향과 대략 비슷한
    % 방향으로 돌려 놓는 작업입니다...
    % 먼저 x축을 중심으로 -90도 회전합니다...
    glRotatef(-90, 1,0,0);

    % ...그다음 새로 회전된 y축을 중심으로 18도 회전합니다...
    glRotatef(18,0,1,0);

    % OpenGL 설정을 마쳤으니 2D 모드로 다시 전환합니다.
    Screen('EndOpenGL', win);

    % 회전 '토글' 플래그(위 참고)를 "회전 활성화"로 초기화합니다.
    toggle = 1;
    
    % 프레임 카운터입니다. 통계를 좋아하니까요 ;-)
    fcount = 0;
    
    % 첫 루프 반복에서 점 분포를 초기화하도록 토글을 켜 둡니다.
    resetDistribution = 1;
    
    % 보기 좋은 검은 화면을 위해 처음 Flip을 수행하고, 이 데모 애니메이션의
    % 'tstart' 타임스탬프를 기록합니다.
    tstart = Screen('Flip', win);
    
    % 이제 작은 애니메이션 루프를 시작합니다. 이 루프는 키를 누를 때까지
    % 실행됩니다. 물체를 몇 도씩 회전시키고(정확히는 그려질 모든 물체에 회전
    % 변환을 적용하고), 새 방향으로 다시 그립니다.
    while 1
        
        % 점 분포를 다시 초기화할까요?
        if resetDistribution
            if resetDistribution == 2
                % 점 집합에 대해 최초 1회 물체 렌더링, 갱신, 재계산 주기를
                % 수행합니다. moglFDF는 현재 3D 장면 모양을 바탕으로 새 점
                % 분포를 계산하지만, 다음 프레임에서 새 점 분포를 아직 그리지는
                % 않습니다. 특수 플래그 '1'은 'Update'가 전체 초기 분포를
                % 생성하도록 요청합니다.
                fdf = moglFDF('Update', fdf, 1);
            else
                % 상태를 빈 분포로 초기화해 처음부터 다시 만들 수 있게 합니다.
                fdf = moglFDF('ResetState', fdf);
            end
            
            resetDistribution = 0;
        end
        
        % 이번 다시 그리기 주기에서 회전하는 구의 회전 각도를 갱신합니다.
        % toggle이 1로 설정되어 있으면 z축을 중심으로 물체를 0.1도
        % glRotate합니다.
        Screen('BeginOpenGL', win);
        glRotatef(toggle * 0.1, 0, 0, 1); 
        Screen('EndOpenGL', win);
        
        % 점 집합에 대해 물체 렌더링, 갱신, 재계산 주기를 수행합니다.
        % moglFDF는 현재 3D 장면 모양을 바탕으로 새 점 분포를 계산하지만,
        % 다음 프레임에서 새 점 분포를 아직 그리지는 않습니다.
        fdf = moglFDF('Update', fdf);

        % 보기 좋은 무작위 점을 원하시나요?
        if 1
            % 보기 좋은 안티에일리어싱 점을 위해 알파 블렌딩과 부드러운 점을
            % 활성화합니다.
            glBlendFunc(GL.SRC_ALPHA, GL.ONE_MINUS_SRC_ALPHA);
            glEnable(GL.BLEND);
            glPointSize(5.0);
            glEnable(GL.POINT_SMOOTH);
        end
        
        % 2D 점 집합을 흰색으로 렌더링합니다.
        glColor3f(1,1,1);
                
        % 이 명령이 점 필드를 창 'win'에 실제로 고속으로 그립니다.
        fdf = moglFDF('Render', fdf, win, [1 1]);

        % 점을 읽어와 "수동으로" 시각화하려면 1로 설정합니다.
        if 0
            % 이것은 moglFDF('Render')의 느린 대안입니다.
            % 최종 점 분포를 GPU에서 Matlab 점 행렬 'xydots'로 읽어옵니다...
            xydots = moglFDF('GetResults', fdf);

            % 재미 삼아 xydots의 통계 일부를 계산해 출력합니다. 여기서는 2D 점
            % 위치의 최솟값과 최댓값입니다...
            minx=min(xydots(1,:)) %#ok<NOPRT,NASGU>
            miny=min(xydots(2,:)) %#ok<NOPRT,NASGU>
            maxx=max(xydots(1,:)) %#ok<NOPRT,NASGU>
            maxy=max(xydots(2,:)) %#ok<NOPRT,NASGU>

            % 그리고 익숙한 Screen('DrawDots')로 'xydots' 점 벡터를 그립니다.
            Screen('DrawDots', win, xydots, 2, [255 0 0], [], 1);
        end

        % 그리기가 끝났으니 알파 블렌딩을 다시 비활성화합니다.
        glDisable(GL.BLEND);
        
        % 키보드 입력을 확인하고 처리합니다.
        [pressed secs keyCode] = KbCheck;
        if pressed
            % ESC 키를 누르면 애니메이션 루프를 빠져나와 데모를 끝냅니다.
            if keyCode(escape)
                break;
            end
            
            % SPACE 키를 누르면 구의 3D 회전을 토글합니다. 회전이 멈추면 운동
            % 정보가 사라지고, 구에 대한 지각은 빠르게 무작위 점 깜빡임으로
            % 무너집니다.
            if keyCode(space)
                KbReleaseWait;
                toggle = 1 - toggle;
            end

            if keyCode(tkey)
                KbReleaseWait;
                textoggle = 1 - textoggle;
                if textoggle
                    % Texture 매핑을 활성화합니다.
                    fdf = moglFDF('SetColorTexture', fdf, gltex, gltextarget);
                    if ~isempty(drawShader)
                        fdf = moglFDF('SetDrawShader', fdf, drawShader);
                    end
                else
                    % Texture 매핑을 비활성화합니다.
                    fdf = moglFDF('SetColorTexture', fdf, [], []);
                    fdf = moglFDF('SetDrawShader', fdf, []);
                end
            end
            
            % 'r' 키는 분포를 초기화합니다.
            if keyCode(rkey)
                resetDistribution = 1;
            end
            
            % 'h' 키는 분포를 초기화하고 즉시 다시 만듭니다.
            if keyCode(hkey)
                resetDistribution = 2;
            end

            % 방향 화살표 키는 점 밀도와 수명을 조절합니다.
            if any(keyCode([leftArrow, rightArrow, upArrow, downArrow]))
                % 분포 파라미터 변경이 요청되었습니다.
                
                if keyCode(leftArrow)
                    dotDensity = max(dotLifetime, round(dotDensity * 0.95));
                end
                
                if keyCode(rightArrow)
                    dotDensity = min(1000000, round(dotDensity * 1.05));
                end

                if keyCode(upArrow)
                    dotLifetime = min(500, dotLifetime + 1);
                end
                
                if keyCode(downArrow)
                    dotLifetime = max(1, dotLifetime - 1);
                end

                % 분포의 점 개수를 다시 계산합니다.
                maxFGDots = (1 - BGSilhouetteAcceptanceProbability) * dotDensity;

                % 배경 분포에는 최대 'dotDensity'개의 점을 사용합니다.
                maxBGDots = dotDensity;

                % 새 설정으로 컨텍스트를 다시 초기화하되, 그 동안에는 디버그
                % 출력을 비활성화해 Matlab 창을 어지럽히지 않게 합니다.
                olddebug = moglFDF('DebugFlag', -2);
                fdf = moglFDF('ReinitContext', fdf, rect, texCoordMin, texCoordMax, texResolution, maxFGDots, maxBGDots, dotLifetime, zThreshold, BGSilhouetteAcceptanceProbability);
                moglFDF('DebugFlag', olddebug);

                % 'h' 키를 누른 것처럼 컨텍스트를 핫스타트합니다.
                resetDistribution = 2;
            end
            
            if keyCode(dKey)
                KbReleaseWait;
                debug = mod(debug+1, 3);
                switch debug
                    case 0,
                        moglFDF('DebugFlag', 0);
                    case 1,
                        moglFDF('DebugFlag', 1);
                    case 2,
                        moglFDF('DebugFlag', -1);
                end
            end
        end
        
        % 다음 retrace에 새 이미지를 표시합니다.
        Screen('Flip', win);

        % 프레임 카운터를 갱신합니다.
        fcount = fcount + 1;

        % 다음 그리기 루프 반복을 준비합니다...
    end;
    
    % 애니메이션 루프 끝: 종료 타임스탬프를 기록합니다.
    tend = Screen('Flip', win);

    % 평균 프레임 속도를 계산해 보여 줍니다.
    avgfps = fcount / (tend - tstart) %#ok<NOPRT>
    avgdur = 1000/avgfps %#ok<NASGU,NOPRT>

    % 정리 작업을 위해 OpenGL 컨텍스트를 활성화합니다.
    Screen('BeginOpenGL', win);

    % 구 객체를 삭제합니다.
    gluDeleteQuadric(mysphere);

    % Texture 선택을 해제합니다...
    glBindTexture(gltextarget, 0);

    % ...그리고 Texture 매핑을 비활성화합니다.
    glDisable(gltextarget);

    % OpenGL 렌더링 끝...
    Screen('EndOpenGL', win);

    % FDF 컨텍스트를 파괴하고 모든 리소스를 해제합니다.
    moglFDF('DestroyContext', fdf);

    % 온스크린 창을 닫고 다른 모든 리소스를 해제합니다.
    sca;
catch
    % 오류가 발생한 경우 Screen('CloseAll')이 훌륭한 사후 정리 작업을
    % 대신 해 줍니다.
    sca;
    
    psychrethrow(psychlasterror);
end

% 성공적으로 완료했습니다!
return
