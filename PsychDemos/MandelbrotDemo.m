function MandelbrotDemo
% MandelbrotDemo -- 프랙탈 Mandelbrot 집합을 GPU로 시각화합니다.
%
% 이 데모는 Psychtoolbox에서 "procedural texture"를 사용하는 방법을 보여줍니다.
% Procedural texture란 메모리에 있는 이미지 행렬로 직접 표현되는 텍스처가 아니라,
% 텍스처를 그리는 도중에 작은 알고리즘, 즉 셰이더(shader)가 이미지 내용을
% 즉석에서 생성하는 텍스처입니다. 셰이더는 어떤 수학 공식이나 모델을 구현해
% 이미지 내용을 생성하거나, 데이터 행렬의 내용을 읽어 그림으로 변환합니다.
% Psychtoolbox는 순수하게 알고리즘으로 생성되는 크기 제한 없는 가상 텍스처와,
% 알고리즘이 텍스처 내용을 그릴 수 있는 형태로 변환하는 하이브리드 텍스처를
% 모두 지원합니다.
%
% 알고리즘은 GLSL 셰이더 프로그램, 즉 vertex shader, primitive shader,
% fragment shader 또는 이들의 조합으로 구현해야 합니다. 셰이더 프로그램은
% 파일에서 읽어 컴파일한 뒤 텍스처를 생성할 때 텍스처에 연결(attach)합니다.
% Procedural texture는 최소한 하드웨어 fragment shader를 지원할 만큼 충분히
% 고급스러운 그래픽 하드웨어에서만 동작합니다.
%
% 이 데모는 유명한 프랙탈 Mandelbrot 집합을 시각화하는 수학 공식을
% fragment shader로 구현합니다. 셰이더는 순수 가상 텍스처에 연결됩니다.
% 텍스처는 표준 Screen('DrawTexture') 명령으로 그리며, 그래픽 프로세서가
% 텍스처를 그리는 동안 Mandelbrot 공식을 계산해 Mandelbrot 집합의 이미지
% 내용을 즉석에서 생성합니다. 하위 영역을 선택하면('DrawTexture'의
% sourceRect 파라미터) Mandelbrot 집합의 특정 부분으로 확대할 수 있습니다.
%
% 구현은 그려지는 픽셀마다 최대 150회까지 방정식을 반복하므로, 오래된
% 하드웨어에서는 느릴 수 있습니다.
%
% 데모에서는 마우스를 부드럽게 움직여 집합 주변을 이동하고, 마우스 왼쪽/오른쪽
% 버튼으로 집합을 확대/축소합니다. 키보드의 아무 키나 누르면 데모가
% 종료됩니다.
%
% Wikipedia(http://www.wikipedia.org)에서 "Mandelbrot set"을 검색하면
% Mandelbrot set에 대한 좋은 설명을 볼 수 있습니다.
%
% The shader used for this demo is part of the "Orange book" - The guide to
% the OpenGL Shading language. The code is copyright 3DLabs. See the
% 3DLabs-License.txt file in the PsychDemos/OpenGLDemos/GLSLDemoShaders/
% subfolder for the license.

% History:
% 19.05.2007 Written (MK)

% 코드에서 OpenGL 명령을 사용할 수 있도록 OpenGL 핸들을 얻습니다:
global GL;

% OpenGL Psychtoolbox에서 실행 중인지 확인합니다:
AssertOpenGL;

% id가 가장 큰 화면, 즉 보조 디스플레이를 선택합니다:
screenid = max(Screen('Screens'));

% 해당 디스플레이에 전체 화면 온스크린 창을 열고, 배경 색상을
% 128(최대 강도의 50%인 회색)로 지정합니다:
[win winRect]= Screen('OpenWindow', screenid, 128);

% 창의 너비와 높이를 조회합니다:
[tw, th] = Screen('WindowSize', win);

% 소스 파일 'MandelbrotShader.frag.txt'에서 셰이더 프로그램을 읽어
% 컴파일하고, GLSL 프로그램 핸들을 얻습니다:
MandelbrotShader = LoadGLSLProgramFromFiles([ PsychtoolboxRoot 'PsychDemos/MandelbrotShader'], 1);

% 순수 가상 procedural texture를 만듭니다. 텍스처의 width x height x depth는
% 1 x 1 x 1 텍셀입니다(Mandelbrot 복소수 평면에서 관심 있는 영역은 이것뿐).
% 텍스처를 알고리즘적으로 정의하는 GLSL MandelbrotShader 프로그램을
% 연결합니다:
mandelbrottex = Screen('SetOpenGLTexture', win, [], 0, GL.TEXTURE_RECTANGLE_EXT, 1, 1, 1, MandelbrotShader);

% 셰이더를 활성화하고 몇 가지 프랙탈 파라미터를 설정합니다:
glUseProgram(MandelbrotShader);
glUniform2f(glGetUniformLocation(MandelbrotShader, 'center'), -0.57, -0.01);
glUniform1f(glGetUniformLocation(MandelbrotShader, 'zoom'), 1);
% 셰이더 설정이 끝났으므로 비활성화합니다:
glUseProgram(0);

% 줌 배율과 위치에 적절한 시작값을 설정합니다:
zoom = 1;
srcRect = CenterRectOnPoint([-0.5 -0.5 0.5 0.5]/zoom, 0.5, 0.5);
Screen('DrawTexture', win, mandelbrottex, srcRect, winRect);

% 마우스 커서를 화면 중앙에 위치시킵니다:
SetMouse(tw/2, th/2, win);

% 사용 안내 텍스트를 표시합니다:
Screen('TextSize', win, 24);
Screen('TextStyle', win, 1);
DrawFormattedText(win, 'MandelbrotDemo\n\nGently move the mouse cursor to navigate in the Mandelbrot-Plane\nPress Left-/Right- mouse button to zoom in/out\n\nPress any key to quit\n\nPress mouse button to start.', 'center', 'center', [255 255 0]);

% 안내 텍스트를 표시하고 수직 리트레이스(retrace)에 동기화하기 위해 처음으로 Flip합니다:
Screen('Flip', win);

% 마우스 클릭을 기다린 뒤 애니메이션 루프를 시작합니다:
GetClicks(win);

% 리트레이스에 동기화하고 Flip합니다:
vbl = Screen('Flip', win);
ts = vbl;
count = 0;

% 애니메이션 루프. 아무 키나 누를 때까지 실행됩니다:
while ~KbCheck
    % 프레임 카운터를 증가시킵니다:
    count = count + 1;
    
    % 마우스 위치와 상태를 조회합니다:
    [x y buttons] = GetMouse(win);

    % 마우스 왼쪽 버튼이 눌렸나요?
    if buttons(1)
        % 줌 배율을 키웁니다:
        zoom = zoom + 0.01 * zoom;
    end

    % 마우스 오른쪽 버튼이 눌렸나요?
    if buttons(2)
        % 줌 배율을 줄입니다:
        zoom = zoom - 0.01 * zoom;
    end

    % 현재 마우스 포인터 위치를 텍스처에서 그려야 할 영역, 즉 복소수 평면의
    % 관심 영역에 매핑합니다:
    xt = (x/tw) * RectWidth(srcRect) + srcRect(RectLeft);
    yt = (y/th) * RectHeight(srcRect) + srcRect(RectTop);
    srcRect = CenterRectOnPoint([-0.5 -0.5 0.5 0.5]/zoom, xt, yt);
    
    % Mandelbrot 텍스처에서 선택한 하위 영역 srcRect를 그려
    % 창 전체 영역 winRect를 덮도록 확대합니다:
    Screen('DrawTexture', win, mandelbrottex, srcRect, winRect);

    % 다음 리트레이스에 버퍼를 Flip해 갱신된 이미지를 표시합니다:
    vbl = Screen('Flip', win, vbl+0.005);
end

% 끝났습니다. 몇 가지 실행 통계를 출력합니다:
avgfps = count / (GetSecs - ts)

% 창을 닫고 모든 리소스를 해제합니다:
sca;

% 끝.
