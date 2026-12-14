function SpinningMovieCube(moviename)
% SpinningMovieCubeDemo - MATLAB-OpenGL 툴박스 사용법을 보여 주는 데모
%
% 이 데모는 MATLAB 스크립트에서 OpenGL 명령을 PTB의 동영상 재생 함수와
% 함께 사용하는 방법을 보여 줍니다. 무작위로 회전하는 3차원 Texture 큐브를
% 표시합니다. 큐브의 여섯 면에는 QuickTime 동영상 파일에서 불러와 재생하는
% QuickTime 비디오가 나타납니다.
%
% 아무 키나 눌러 언제든지 데모를 중지할 수 있습니다.
%
% 구현상 눈여겨볼 점:
%
% 구현은 SpinningCubeDemo와 거의 같으므로, 먼저 그 파일을 이해했는지
% 확인하세요.
%
% 이 데모는 Screen('GetOpenGLTexture') 함수를 사용해 (동영상에서 불러온)
% Psychtoolbox Texture를 OpenGL에서 3D Texture 매핑에 사용할 수 있도록
% 합니다.
%
% 동영상 파일을 연 뒤 반복문에서 비디오 영상을 프레임 단위로 가져옵니다.
% Psychtoolbox Texture로 저장된 영상은 회전하는 큐브의 각 면에 그릴 수
% 있도록 표준 OpenGL Texture로 제공됩니다.
%

% 15-Dec-2005 -- created (RFM)
% 21-Jan-2006 -- Modified for use with OpenGL-Psychtoolbox (MK)
% 16-Feb-2006 -- Modified for use with new MOGL (MK)
% 05-Mar-2006 -- Cleaned up for public consumption (MK)
% 23-Aug-2012 -- Adapt to PTB 3.0.10 file structure, cleanup. (MK)
% 06-Apr-2013 -- Make compatible with OpenGL-ES1.1. (MK)

% 동영상 파일이 지정되지 않았으면 기본 동영상 파일을 할당합니다:
if nargin < 1
    moviename= [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];   
end;
moviename %#ok<NOPRT>

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다?
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL(1);

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
[win , winRect] = Screen('OpenWindow', screenid);

% 동영상 파일을 열고 동영상 핸들을 얻은 뒤 재생을 시작합니다:
movie=Screen('OpenMovie', win, moviename);
Screen('PlayMovie', movie, 1, 1, 1);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 종횡비를 구합니다:
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL_LIGHTING);

% 첫 번째 로컬 광원 GL_LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원을 지원하도록 보장되어 있습니다.
glEnable(GL_LIGHT0);

% 양면 조명을 활성화합니다. 다각형의 뒷면도 조명을 받습니다.
glLightModelfv(GL_LIGHT_MODEL_TWO_SIDE,GL_TRUE);

% 깊이 테스트를 통해 올바른 가림 처리를 활성화합니다:
glEnable(GL_DEPTH_TEST);

% 주변광, 확산광, 반사광 반사 계수를 설정해 큐브의 빛 반사 특성을
% 정의합니다:
glMaterialfv(GL_FRONT_AND_BACK,GL_AMBIENT, [ .33 .22 .03 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_DIFFUSE, [ .78 .57 .11 1 ]);
glMaterialfv(GL_FRONT_AND_BACK,GL_SHININESS,27.8);

% 투영 행렬을 설정합니다. 핀홀 카메라 모델에 해당하는 원근 투영을
% 정의하며, 이는 사람 눈과 일반적인 실제 카메라를 잘 근사합니다.
% 3줄의 코드로 할 수 있는 최선의 근사치입니다 ;-)
glMatrixMode(GL_PROJECTION);
glLoadIdentity;
% 시야각은 시선으로부터 25도입니다. 0.1 거리 단위보다 가깝거나
% 100 거리 단위보다 먼 물체는 잘리고, 종횡비는 모니터 종횡비에 맞춰
% 조정됩니다:
gluPerspective(25,1/ar,0.1,100);

% 모델뷰 행렬을 설정합니다. 가상 카메라의 위치, 방향, 시선 방향을
% 정의합니다:
glMatrixMode(GL_MODELVIEW);
glLoadIdentity;

% 카메라는 3D 위치 (3,3,5)에 있고 위쪽 (0,1,0)을 향하며, 월드 좌표계의
% 원점 (0,0,0)을 주시합니다:
gluLookAt(3,3,5,0,0,0,0,1,0);

% 광원의 위치와 발광 특성을 설정합니다:

% 배경색을 'black'(검은색)으로 설정합니다:
glClearColor(0,0,0,0);

% 광원을 (1,2,3)에 둡니다...
glLightfv(GL_LIGHT0,GL_POSITION,[ 1 2 3 0 ]);
% 흰색 (1,1,1,1) 확산광을 방출합니다:
glLightfv(GL_LIGHT0,GL_DIFFUSE, [ 1 1 1 1 ]);

% 약한 흰색 (R,G,B) = (0.1, 0.1, 0.1) 주변광도 있습니다:
glLightfv(GL_LIGHT0,GL_AMBIENT, [ .1 .1 .1 1 ]);

% 회전 각도와 회전 축을 초기화합니다
theta=0;
rotatev=[ 0 0 1 ];

% Texture 매핑에 필요한 전역 변수를 설정합니다:
global target;
global tu
global tv

% 키를 누를 때까지 재생 루프를 실행합니다:
while (1)
    % 동영상 파일에서 다음 비디오 프레임을 가져오고 그에 대한
    % Psychtoolbox Texture 핸들을 반환합니다:
    Screen('EndOpenGL', win);
    texid = Screen('GetMovieImage', win, movie);
    Screen('BeginOpenGL', win);
    
    % 유효한 Texture인가요?
    if texid<=0
        % 아닙니다. 중단합니다.
        break;
    end;
    
    % 각 큐브 면의 Texture를 가져와 할당합니다... 여기서는 같은 이미지를
    % 여섯 번 할당합니다...
    for i=1:6
        % 동영상 Texture 이미지의 크기를 가져옵니다:
        [ imw imh] = Screen('WindowSize', texid);
        % OpenGL Texture 핸들과 Texture 매핑 매개변수를 가져옵니다:
        % texname(i)에는 OpenGL texture id가, target은 texture type이,
        % tu와 tv는 Texture의 (imw,imh) 위치에 대한 texture 좌표가
        % 들어 있습니다:
        [ texname(i) target tu tv] = Screen('GetOpenGLTexture', win, texid, imw, imh); %#ok<*AGROW>
    end;
    
    % 이 프레임의 큐브 회전 각도와 축을 계산합니다:
    theta=mod(theta+1,360);
    rotatev=rotatev+0.1*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));

    % 큐브를 그립니다:
    glPushMatrix;
    glRotatef(theta,rotatev(1),rotatev(2),rotatev(3));
    glClear;
        
    cubeface([ 4 3 2 1 ],texname(1));
    cubeface([ 5 6 7 8 ],texname(2));
    cubeface([ 1 2 6 5 ],texname(3));
    cubeface([ 3 4 8 7 ],texname(4));
    cubeface([ 2 3 7 6 ],texname(5));
    cubeface([ 4 1 5 8 ],texname(6));

    glPopMatrix;
    
    % OpenGL 렌더링을 끝내고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 다음 귀선에 렌더링된 영상을 표시합니다:
    Screen('Flip', win);
    
    % 시스템 메모리를 다 쓰지 않도록 그린 뒤에 Texture를 닫습니다:
    Screen('Close', texid);

    % 다음 프레임을 그리기 위해 다시 OpenGL 렌더링으로 전환합니다:
    Screen('BeginOpenGL', win);
    
    % 키를 누르면 중단합니다:
    if KbCheck
        break;
    end;
end

% 공연이 끝났습니다:

% OpenGL 그리기를 비활성화합니다:
Screen('EndOpenGL', win);

% 동영상 재생을 중지하고 동영상을 닫습니다:
Screen('CloseMovie', movie);

% onscreen 창을 닫고 모든 리소스를 해제합니다:
sca;

return

% Texture 큐브의 한 면을 그립니다
function cubeface( i, tx )
v=[ 0 0 0 ; 1 0 0 ; 1 1 0 ; 0 1 0 ; 0 0 1 ; 1 0 1 ; 1 1 1 ; 0 1 1 ]'-0.5;
n=cross(v(:,i(2))-v(:,i(1)),v(:,i(3))-v(:,i(2)));
global GL
global target
global tu
global tv

% 적절한 Texture를 활성화하고 바인딩합니다:
glEnable(target);
glBindTexture(target,tx);
glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);
% Texture의 필터링을 설정합니다:
glTexParameterfv(GL.TEXTURE_2D,GL.TEXTURE_MAG_FILTER,GL.NEAREST);
glTexParameterfv(GL.TEXTURE_2D,GL.TEXTURE_MIN_FILTER,GL.NEAREST);

% 새로운 quad 그리기를 시작합니다:
glBegin(GL.QUADS);

% 이 다각형 표면의 법선 벡터로 n을 할당합니다:
glNormal3f(n(1), n(2), n(3));

% texture 좌표와 3D 위치를 할당해 꼭짓점 1을 정의합니다:
glTexCoord2f(0, 0);
glVertex3f(v(1,i(1)),v(2,i(1)),v(3,i(1)));
% texture 좌표와 3D 위치를 할당해 꼭짓점 2를 정의합니다:
glTexCoord2f(tu, 0);
glVertex3f(v(1,i(2)),v(2,i(2)),v(3,i(2)));
% texture 좌표와 3D 위치를 할당해 꼭짓점 3을 정의합니다:
glTexCoord2f(tu, tv);
glVertex3f(v(1,i(3)),v(2,i(3)),v(3,i(3)));
% texture 좌표와 3D 위치를 할당해 꼭짓점 4를 정의합니다:
glTexCoord2f(0, tv);
glVertex3f(v(1,i(4)),v(2,i(4)),v(3,i(4)));
glEnd;

return
