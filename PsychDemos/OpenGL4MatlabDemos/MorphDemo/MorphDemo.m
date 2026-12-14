function MorphDemo(textureon, dotson, normalson, stereomode)
% function MorphDemo([textureon][, dotson][, normalson][, stereomode])
% MorphDemo -- "moglmorpher"를 사용해 3D 도형을 빠르게 모핑(morphing)하고
% 렌더링하는 방법을 보여 주는 데모입니다. moglmorpher의 목적과 기능은
% "help moglmorpher"에서 확인할 수 있습니다.
%
% 이 데모는 OBJ 파일에서 모핑 가능한 도형 두 개를 불러온 뒤,
% 간단한 사인(sine) 함수로 모핑의 시간 변화를 정의해 두 도형을
% 계속 서로 모핑시킵니다.
%
% 이 데모는 몇 가지 제약이 있지만 OpenGL-ES1과 호환됩니다. CPU 기반의
% 느린 모핑만 지원하며, dotson 플래그는 무시됩니다.
%
% 제어 키와 기능:
% 'a' == 물체를 시점에서 멀리 옮겨 축소(zoom out).
% 'z' == 물체를 시점에 가깝게 옮겨 확대(zoom in).
% 'k'와 'l' == 축을 중심으로 물체 회전.
% 'ESC' == 데모 종료.
%
% 옵션:
%
% textureon = 1이면 물체에 Texture를 입히고, 그렇지 않으면 Texture 없이
% 음영만 표시합니다. 기본값은 0입니다.
%
% dotson = 0(기본값)이면 표면만 표시합니다. 1이면 밑에 깔린 메시(mesh)의
% 꼭짓점(vertex)을 시각화하기 위한 점을 몇 개 그립니다. 2이면 메시 자체를
% 도형 위에 겹쳐 표시합니다. 3 또는 4이면 투영된 꼭짓점의 2D 좌표도
% 표준 Matlab figure 창에 시각화합니다.
%
% normalson = 1이면 표면 법선 벡터(surface normal vector)를 표면 위에 작은
% 초록색 선으로 시각화합니다.
%
% stereomode = n. n>0이면 입체(stereoscopic) 렌더링을 활성화합니다. 도형을
% 약간 다른 두 시점에서 렌더링하고, Psychtoolbox에 내장된 입체 디스플레이
% 알고리즘 중 하나로 3D 자극을 제시합니다. 아직 매우 실험적인 기능이라
% 잘 동작하지는 않습니다.
%
%
% 이 데모와 모핑 가능한 OBJ 도형은 독일 Tuebingen의 MPI for Biological
% Cybernetics 소속 Dr. Quoc C. Vuong이 기여했습니다.

morphnormals = 1;
global win; %#ok<*GVMIS> 

% Octave의 새 플로팅 백엔드 'fltk'는 내부적으로 OpenGL을 사용하기 때문에
% Screen()과 충돌합니다. 문제는 우리 몰래 바인딩된 OpenGL 렌더링
% 컨텍스트를 바꿔 버리는데, 아직 이에 대한 보호 처리가
% 되어 있지 않습니다. Screen() 내부에서 제대로 고칠 때까지
% 당분간 플로팅 백엔드를 예전의 gnuplot으로 바꿔
% 이 문제를 우회합니다.
if IsOctave && exist('graphics_toolkit') %#ok<EXIST> 
    graphics_toolkit ('gnuplot');
end

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다.
AssertOpenGL;

% OpenGL shading language(GLSL)을 이용한 픽셀 단위 조명(per-pixel lighting)을
% 사용할까요? 아직 잘 동작하지 않습니다.
perpixellighting = 0;

% 렌더링 플래그의 기본 설정입니다.
if nargin < 1 || isempty(textureon)
    textureon = 0;  % Texture 매핑 켜기(1) 또는 끄기(0) -- 구(sphere)와 얼굴에만 Texture가 있습니다.
end
textureon %#ok<NOPRT>

if nargin < 2 || isempty(dotson)
    dotson = 0;     % 참조 점 표시: 끄기(0), 켜기(1), 참조 선 표시(2)
end
dotson %#ok<NOPRT>

if nargin < 3 || isempty(normalson)
    normalson = 0;     % 참조 점 표시: 끄기(0), 켜기(1), 참조 선 표시(2)
end
normalson %#ok<NOPRT>

if nargin < 4 || isempty(stereomode)
    stereomode = 0;
end
stereomode %#ok<NOPRT>

% 반응 키: 키 코드를 키 이름에 연결합니다.
KbName('UnifyKeyNames');
closer = KbName('a');
farther = KbName('z');
quitkey = KbName('ESCAPE');
rotateleft = KbName('l');
rotateright = KbName('k');

% OBJ 파일을 불러옵니다. 이때 토폴로지(topology)와 texcoords, normals 사용
% 방식이 정의됩니다. 여러 물체를 불러올 때는 LoadOBJFile()을 여러 번 호출하면 됩니다.
basepath = [fileparts(which(mfilename)) '/'];
objs = [ LoadOBJFile([basepath 'texblob01.obj']) LoadOBJFile([basepath 'texblob02.obj']) ];

% 표시에 사용할 스크린을 찾습니다.
screenid=max(Screen('Screens'));

% 이 간단한 데모에서는 Synctests를 비활성화합니다.
oldskip = Screen('Preference','SkipSyncTests', 1);

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고 Matlab용
% mogl OpenGL 래퍼를 초기화합니다. OpenGL 함수를 처음 호출하기 전에
% 반드시 이 작업을 해야 합니다. 디버그 레벨을 0으로 설정하면 더 빠르지만 오류 검사는 하지 않습니다.
InitializeMatlabOpenGL(0,0);

% 더블 버퍼링(double-buffered) 전체 화면 창을 엽니다. stereomode만
% 제외하고 모든 설정은 기본값으로 둡니다.
if dotson~=3 && dotson~=4
   rect = [];
else
   rect = [0 0 500 500];
end

% 시작해 봅시다!
PsychImaging('PrepareConfiguration');
% 사용 가능한 VR HMD가 있으면 머리 추적 입체 3D 제시에 사용합니다.
hmd = PsychVRHMD('AutoSetupHMD', 'Tracked3DVR');
[win , winRect] = PsychImaging('OpenWindow', screenid, 0, rect, [], [], stereomode);

if ~isempty(hmd)
  % HMD를 사용하면 입체 렌더링을 작동시키기 위해 stereomode를 가짜로 지정합니다.
  stereomode = 6;
end

% 원하면 Texture 매핑을 설정합니다.
if ( textureon==1 )
    % Psychtoolbox에서 얼굴 Texture를 불러와 만듭니다.
    texname = [basepath 'TeapotTexture.jpg'];
    texture = imread(texname);
    texid = Screen('MakeTexture', win, texture);

    % MOGL에서 사용할 수 있도록 Psychtoolbox에서 표준 OpenGL Texture 핸들과 타깃을 조회합니다.
    [gltexid, gltextarget, uscale, vscale] = Screen('GetOpenGLTexture', win, texid, size(texture, 1), size(texture, 2));

    % Matlab imread()로 읽은 이미지가 전치(transpose)되어 있으므로 (u,v) <-> (v,u)를 바꿉니다.
    texcoords(2,:) = objs{1}.texcoords(1,:);
    texcoords(1,:) = 1 - objs{1}.texcoords(2,:);

    % Psychtoolbox가 어떤 형식의 Texture를 제공했습니까?
    if gltextarget == GL.TEXTURE_2D
        % GL_TEXTURE_2D Texture는 특별히 할 일이 없습니다. 다만 OpenGL-ES에서는
        % GL.TEXTURE_2D만 지원되며, 2의 거듭제곱이 아닌(non-power-of-two)
        % Texture가 지원되는지는 확실하지 않습니다.
        if IsGLES
            % 여기는 OES이고, 'MakeTexture'가 GL_TEXTURE_2D의 형식을
            % 영리하게 선택했을 것입니다. npot Texture 지원 여부에 따라
            % 불러온 픽셀 이미지가 단위 사각형 0.0 - 1.0을
            % 채울 수도 채우지 않을 수도 있습니다. 여기서는 믿지 않고,
            % 이미지 전체 크기에 대한 Texture 위치를 'uscale'과 'vscale'에서 조회했습니다.
            % 이 값으로 Texture 좌표를 재조정할 수 있으니 얼마나 편리한가요?
            texcoords(1,:) = texcoords(1,:) * uscale;
            texcoords(2,:) = texcoords(2,:) * vscale;
        end
    else
        % 사각형 Texture: texcoords는 2의 거듭제곱 Texture 기준으로
        % 만들어졌으므로 재조정해야 합니다.
        texcoords(1,:) = texcoords(1,:) * size(texture,1);
        texcoords(2,:) = texcoords(2,:) * size(texture,2);
    end
end

% moglmorpher를 초기화합니다.
moglmorpher('reset');

% 모프 도형으로 사용할 OBJ를 moglmorpher에 추가합니다.
for i=1:size(objs,2)
    if ( textureon==1 )
        objs{i}.texcoords = texcoords; % 수정된 Texture 좌표를 추가합니다.
    end
    
    %objs{i}.colors = rand(4, size(objs{i}.vertices, 2));
    %objs{i}.colors(1:3,:) = 0.8;

    meshid(i) = moglmorpher('addMesh', objs{i}); %#ok<AGROW,NASGU>
end

% 모프 도형 개수를 출력합니다.
count = moglmorpher('getMeshCount') %#ok<NOPRT,NASGU>

% OpenGL 래퍼가 사용할 온스크린 창의 OpenGL 렌더링 컨텍스트를 설정합니다.
% 이 명령 이후의 모든 OpenGL 명령은 온스크린 창 'win'에
% 그려집니다.
Screen('BeginOpenGL', win);

if perpixellighting==1
    % 픽셀 단위 조명용 GLSL 셰이더를 불러와 GLSL 프로그램을 만듭니다...
    shaderpath = [PsychtoolboxRoot '/PsychDemos/OpenGL4MatlabDemos/GLSLDemoShaders/'];
    glsl=LoadGLSLProgramFromFiles([shaderpath 'Pointlightshader'],1);
    % ...그리고 셰이더 프로그램을 활성화합니다.
    glUseProgram(glsl);
end

if ( textureon==1 )
    % 얼굴 Texture의 Texture 매핑을 설정합니다.
    glBindTexture(gltextarget, gltexid);
    glEnable(gltextarget);

    % Texture 적용 함수를 선택합니다. 물체 표면의 빛 반사 특성을
    % 변조하게 합니다.
    glTexEnvfv(GL.TEXTURE_ENV,GL.TEXTURE_ENV_MODE,GL.MODULATE);

    glTexParameteri(gltextarget, GL.TEXTURE_MAG_FILTER, GL.LINEAR);
    glTexParameteri(gltextarget, GL.TEXTURE_MIN_FILTER, GL.LINEAR);

    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_S, GL.CLAMP_TO_EDGE);
    glTexParameteri(gltextarget, GL.TEXTURE_WRAP_T, GL.CLAMP_TO_EDGE);
end

% 스크린의 종횡비(aspect ratio)를 구합니다. 3D 물체를 왜곡 없이
% 표시하려면 정사각형이 아닌 픽셀을 보정해야 합니다.
ar=winRect(4)/winRect(3);

% OpenGL 로컬 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud 셰이딩을 사용하는 로컬 Phong 모델입니다.
glEnable(GL.LIGHTING);

% 재질 색이 항상 꼭짓점 색을 따라가게 합니다.
glEnable(GL.COLOR_MATERIAL);

% 첫 번째 로컬 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL
% 구현은 최소 8개 광원을 지원하도록 보장됩니다.
glEnable(GL.LIGHT0);

% 깊이 테스트로 올바른 가림 처리를 활성화합니다.
glEnable(GL.DEPTH_TEST);

% 환경광(ambient), 확산광(diffuse), 정반사광(specular)의 반사 계수를
% 설정해 빛 반사 특성을 정의합니다.
glMaterialfv(GL.FRONT_AND_BACK,GL.AMBIENT, [ 0.5 0.5 0.5 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.DIFFUSE, [ .7 .7 .7 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SPECULAR, [ 0.2 0.2 0.2 1 ]);
glMaterialfv(GL.FRONT_AND_BACK,GL.SHININESS,12);

% 모핑 중에 표면 법선이 어떻게 변하든 항상 단위 길이로
% 정규화되도록 합니다. 이는 올바른 조명 계산에
% 중요합니다.
glEnable(GL.NORMALIZE);

% 투영 행렬을 설정합니다. 이는 핀홀 카메라 모델에 해당하는 원근 투영을
% 정의하며, 인간의 눈과 일반 실제 카메라를
% 근사하기에 좋은 방법입니다.
% -- 음, 3줄의 코드로 할 수 있는 최고의 근사치죠 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

if ~isempty(hmd)
  % HMD 사용 중: 드라이버에서 최적의 투영 행렬을 받습니다.
  [projMatrix{1}, projMatrix{2}] = PsychVRHMD('GetStaticRenderParameters', hmd);
else
  % 시야각(field of view)은 시선에서 ±25도입니다. 거리 단위 0.1보다 가깝거나
  % 200보다 먼 물체는 잘려 나가며, 종횡비는 모니터의
  % 종횡비에 맞춰 조정됩니다.
  gluPerspective(25.0,1/ar,0.1,200.0);
end

% modelview 행렬을 설정합니다. 이것이 가상 카메라의 위치, 방향,
% 시선 방향을 정의합니다.
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 세계 좌표계 원점을 기준으로 광원 위치를 설정합니다.
% 점광원(point light)은 (20 , 20, 20) 위치입니다...
glLightfv(GL.LIGHT0,GL.POSITION,[ 20 20 20 0 ]);

% 광원의 방출 특성을 설정합니다.

% 흰색 (1,1,1,1) 확산광(diffuse)을 방출합니다.
glLightfv(GL.LIGHT0,GL.DIFFUSE, [ 1 1 1 1 ]);

% 흰색 (1,1,1,1) 정반사광(specular)을 방출합니다.
glLightfv(GL.LIGHT0,GL.SPECULAR, [ 1 1 1 1 ]);

% 약한 환경광(ambient)도 조금 있습니다.
glLightfv(GL.LIGHT0,GL.AMBIENT, [ 0.1 0.1 0.1 1 ]);

% 참조 점을 그릴 때 사용할 점 크기를 설정합니다.
glPointSize(3.0);

% 참조 선의 두께를 설정합니다.
glLineWidth(2.0);

% 표면에 가려지지 않도록 참조 선에 z 오프셋을 추가합니다.
glPolygonOffset(0, -5);
if ~IsGLES
    glEnable(GL.POLYGON_OFFSET_LINE);
else
    % glPolygonMode()와 관련 설정은 OpenGL-ES에서 지원되지 않습니다.
    % 참고로 OpenGL-3 이상에서는 glPolygonMode의 'face' 설정으로
    % GL.FRONT_AND_BACK만 허용되지만, 그 외에는 함수가 지원됩니다.
    % dotson == 4일 때 moglmorpher()가 사용하는 glFeedbackBuffer()
    % 함수 역시 지원되지 않습니다. 결국 기본값 0으로 제한됩니다.
    if dotson ~= 0
        fprintf('Non zero dotson settings are not supported on OpenGL-ES hardware. Reverting to zero.\n');
        dotson = 0;
    end
end

% 알파 블렌딩을 사용합니다.
glEnable(GL.BLEND);
glBlendFunc(GL.SRC_ALPHA, GL.ONE_MINUS_SRC_ALPHA);

% 천천히 회전하며 모핑하는 물체의 회전량과 회전 방향을
% 초기화합니다.
theta=0;
rotatev=[ 0 0 1 ];

% 모프 벡터를 초기화합니다.
w=[ 0 1 ];

% 물체의 초기 z 거리를 설정합니다.
zz = 20.0;

ang = 0.0;      % 초기 회전 각도

% 빠르고 간단한 입체 렌더링을 위한 눈 간격의 절반(길이 단위)입니다.
% 이 방식의 입체는 정확하지 않지만 데모로는
% 괜찮습니다. 적절한 값을 찾는 일은 어렵지 않지만
% 독자 여러분의 연습 문제로 남깁니다.
eye_halfdist=3;

% OpenGL 설정을 마치고 OpenGL 오류를 확인합니다.
Screen('EndOpenGL', win);

% 초기 가중치를 바탕으로 다음 프레임에 사용할 초기 모프 도형을 계산합니다.
moglmorpher('computeMorph', w, morphnormals);

% 키보드 입력이 콘솔로 새어 나가지 않게 막습니다.
ListenChar(2);

% 모니터 Flip 간격 하나의 지속 시간을 조회합니다. 매끄러운
% 애니메이션에 필요합니다.
ifi = Screen('GetFlipInterval', win);

% 먼저 VBL에 동기화합니다.
vbl=Screen('Flip', win);

% 몇 가지 통계용 변수입니다...
tstart=vbl;
framecount = 0;
waitframes = 1;

% 애니메이션 루프: 키를 누르거나 1분이 지날 때까지 실행합니다...
t = GetSecs;
while ((GetSecs - t) < 60)
    if ~isempty(hmd)
        % 머리 위치와 방향을 추적·예측하고, 각 눈을 렌더링할 modelview
        % 카메라 행렬을 조회합니다. 반환된 카메라 행렬에는 전역 변환을
        % 적용합니다. 여기서는 PsychGetPositionYawMatrix() 헬퍼 함수로 정의한
        % 평행이동 + 회전입니다.
        state = PsychVRHMD('PrepareRender', hmd, PsychGetPositionYawMatrix([0, 0, zz], 0));
    end

    % 다음 프레임을 그리기 위해 OpenGL 렌더링으로 전환합니다.
    Screen('BeginOpenGL', win);

    if isempty(hmd)
      % 왼쪽 눈 카메라는 3D 위치 (-eye_halfdist,0,zz)에 있고, 위쪽은 (0,1,0)이며
      % 세계 좌표계의 원점 (0,0,0)을 주시합니다.
      glLoadIdentity;
      gluLookAt(-eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);
    else
      glMatrixMode(GL.PROJECTION);
      glLoadMatrixd(projMatrix{1});
      glMatrixMode(GL.MODELVIEW);
      glLoadMatrixd(state.modelView{1});
    end

    % 왼쪽 눈용 이미지 버퍼에 그립니다.
    Screen('EndOpenGL', win);
    Screen('SelectStereoDrawBuffer', win, 0);
    Screen('BeginOpenGL', win);

    % 올바른 가림 처리를 위해 깊이 버퍼를 지웁니다.
    glClear(GL.DEPTH_BUFFER_BIT);

    % 실제로 도형을 그리는 서브함수를 호출합니다(아래 참고).
    drawShape(ang, theta, rotatev, dotson, normalson);
    
    % 입체 렌더링이 요청되었습니까?
    if stereomode > 0
        % 예! 같은 물체를 다른 카메라 위치로 한 번 더 렌더링해야 합니다.
        % 이번에는 오른쪽 눈입니다.

        if isempty(hmd)
            % 오른쪽 눈 카메라는 3D 위치 (+eye_halfdist,0,zz)에 있고, 위쪽은 (0,1,0)이며
            % 세계 좌표계의 원점 (0,0,0)을 주시합니다.
            glLoadIdentity;
            gluLookAt(+eye_halfdist, 0, zz, 0, 0, 0, 0, 1, 0);
        else
            glMatrixMode(GL.PROJECTION);
            glLoadMatrixd(projMatrix{2});
            glMatrixMode(GL.MODELVIEW);
            glLoadMatrixd(state.modelView{2});
        end

        % 오른쪽 눈용 이미지 버퍼에 그립니다.
        Screen('EndOpenGL', win);
        Screen('SelectStereoDrawBuffer', win, 1);
        Screen('BeginOpenGL', win);
    
        % 올바른 가림 처리를 위해 깊이 버퍼를 지웁니다.
        glClear(GL.DEPTH_BUFFER_BIT);
        
        % 실제로 도형을 그리는 서브함수를 호출합니다(아래 참고).
        drawShape(ang, theta, rotatev, dotson, normalson)
    end
    
    % Psychtoolbox 창에 대한 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
    Screen('EndOpenGL', win);

    % 이 자극의 그리기가 끝났다고 Psychtoolbox에 알려 그리기를
    % 최적화하게 합니다.
    Screen('DrawingFinished', win);

    % 이제 모든 그리기 명령을 제출했으므로, Flip 전에 다른 작업을
    % 할 수 있습니다.
    
    % 다음 프레임을 위한 물체의 회전 각도를 계산합니다.
    theta=mod(theta+0.1, 360);
    rotatev=rotatev+0.0001*[ sin((pi/180)*theta) sin((pi/180)*2*theta) sin((pi/180)*theta/5) ];
    rotatev=rotatev/sqrt(sum(rotatev.^2));
    
    % 다음 프레임을 위한 간단한 모프 가중치 벡터를 계산합니다.
    w(1)=(sin(framecount / 100 * 3.1415 * 2) + 1)/2;
    w(2)=1-w(1);

    % 새 가중치 벡터를 바탕으로 다음 프레임의 모프 도형을 계산합니다.
    moglmorpher('computeMorph', w, morphnormals);

    if 0
        % 모프된 기하 구조 읽어오기 테스트:
        mverts = moglmorpher('getGeometry'); %#ok<UNRCH> 
        scatter3(mverts(1,:), mverts(2,:), mverts(3,:));
        drawnow;
    end

    % 키보드 입력을 확인합니다.
    [KeyIsDown, ~, KeyCode] = KbCheck;
    if KeyIsDown
        if ( KeyIsDown==1 && KeyCode(closer)==1 )
            zz=zz-0.1;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(farther)==1 )
            zz=zz+0.1;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotateright)==1 )
            ang=ang+1.0;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(rotateleft)==1 )
            ang=ang-1.0;
            KeyIsDown=0;
        end

        if ( KeyIsDown==1 && KeyCode(quitkey)==1 )
            break;
        end
    end

    % 프레임 애니메이션 카운터를 갱신합니다.
    framecount = framecount + 1;

    % 이 프레임 작업이 끝났습니다.

    % 마지막으로 디스플레이가 갱신된 뒤 'waitframes'번의 리프레시가 지나고
    % 수직 리트레이스(vertical retrace)에 동기화되어 렌더링된 이미지를 표시합니다.
    vbl = Screen('Flip', win, vbl + (waitframes - 0.5) * ifi);
    %Screen('Flip', win, 0, 0, 2);
end

vbl = Screen('Flip', win);

% 평균 프레임레이트를 계산해 표시합니다.
fps = framecount / (vbl - tstart) %#ok<NOPRT,NASGU>

% moglmorpher를 초기화합니다.
moglmorpher('reset');

% 온스크린 창을 닫고 다른 모든 리소스를 해제합니다.
sca;

% 일반 키보드 입력을 다시 활성화합니다.
ListenChar(0);

% 이 간단한 데모 후에 Synctests를 다시 활성화합니다.
Screen('Preference','SkipSyncTests', oldskip);

% 잘했습니다!
return

% drawShape가 실제 그리기를 담당합니다.
function drawShape(ang, theta, rotatev, dotson, normalson)
% OpenGL 명령을 실행하는 각 서브함수에서는 GL을
% "전역(global)"으로 선언해야 합니다.
global GL
global win

% modelview 행렬을 백업합니다.
glPushMatrix;

% 축을 중심으로 회전을 설정합니다.
glRotatef(theta,rotatev(1),rotatev(2),rotatev(3));
glRotatef(ang,0,1,0);

% 물체를 a배로 확대/축소합니다.
a=0.1;
glScalef(a,a,a);

glColor4f(0.8,0.8,0.8,1.0);

% moglmorpher로 현재 모프된 도형을 렌더링합니다.
moglmorpher('render');

% 법선, 메시, 꼭짓점을 위한 추가 시각화 코드입니다.
if (dotson == 1 || dotson == 3)
    % 꼭짓점 위치에 점 표시를 그립니다.
    % 이 목적을 위해 조명을 끕니다.
    glDisable(GL.LIGHTING);
    % 모든 다각형 중 정의하는 꼭짓점만 그립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.POINT);
    glColor4f(0,0,1,1);

    % 모퍼에 마지막 도형을 다시 렌더링하도록 요청합니다.
    moglmorpher('render');

    % 도형 렌더링 설정을 되돌립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.FILL);        
    glEnable(GL.LIGHTING);
end

if (dotson == 2)
    % 밑에 깔린 기하 구조를 시각화하기 위해 연결 선을 그립니다.
    % 이 목적을 위해 조명을 끕니다.
    glDisable(GL.LIGHTING);
    % 모든 다각형 중 연결 윤곽선만 그립니다.
    glColor4f(0,0,1,1);
    glPolygonMode(GL.FRONT_AND_BACK, GL.LINE);

    % 모퍼에 마지막 도형을 다시 렌더링하도록 요청합니다.
    moglmorpher('render');

    % 도형 렌더링 설정을 되돌립니다.
    glPolygonMode(GL.FRONT_AND_BACK, GL.FILL);        
    glEnable(GL.LIGHTING);
end

if (normalson > 0)
    % 물체 위에 표면 법선 벡터를 그립니다.
    glDisable(GL.LIGHTING);
    % 초록색이 이 용도에 잘 어울립니다.
    glColor4f(0,1,0,1);

    % 모퍼에 마지막 도형의 법선 벡터를 렌더링하도록 요청합니다.
    moglmorpher('renderNormals', normalson);

    % 도형 렌더링 설정을 되돌립니다.
    glEnable(GL.LIGHTING);
    glColor4f(0,0,1,1);
end

if (dotson == 3 || dotson == 4)
   % 투영된 화면 공간의 꼭짓점 위치를 계산해 조회합니다.
   vpos = moglmorpher('getVertexPositions', win);
   
   % 투영된 2D 점을 Matlab figure 창에 그립니다.
   vpos(:,2)=RectHeight(Screen('Rect', win)) - vpos(:,2);
   plot(vpos(:,1), vpos(:,2), '.');
   drawnow;
end

% modelview 행렬을 복원합니다.
glPopMatrix;

% 완료, 메인 함수로 돌아갑니다.
return;
