function SuperShapeDemo
% Draw SuperShapes with OpenGL
%
% 이 데모는 Gielis가 찾아낸 공식(A generic geometric transformation that unifies
% a wide range of natural and abstract shapes. American Journal of
% Botany 90(3):333–338, 2003)을 사용해 3D supershape를 계산하고 표시합니다.
%
% 다음도 참고하세요: http://en.wikipedia.org/wiki/Superformula
%
% "The parameter m relates to the number of symmetries of a shape,
% parameter n1 determines flatness and sharpness of corners and convexity
% of sides. Both parameters n2 and n3 denote whether the shape is inscribed
% or circumscribed in the unit circle." (from
% http://know-center.tugraz.at/download_extern/papers/ISGI_SuperShapes_Lex_Kienreich.pdf)
%
% 커서 키로 도형을 회전시킬 수 있습니다.
%
% 데모에 표시된 키를 눌러 새로운 숫자 매개변수를 입력하면 도형 매개변수를
% 바꿀 수 있습니다.
%
% ESCape 키를 누르면 데모가 종료됩니다.
%
% 이 데모를 실행할 때는 조금 인내심을 가져 주세요. supershape와 그 normal
% vector 및 mesh를 계산하는 작업은 계산 비용이 커서 시간이 꽤 걸립니다.
% 이를 크게 빠르게 하는 유일한 방법은 대부분의 계산을 GPU의 GLSL vertex- 및
% geometry-shader 안에서 수행하는 것입니다. 이 고급 연습은 지금은 독자의
% 몫으로 남겨 둡니다.
%
% 이 데모는 Joana Leitao가 작성하여 기고했습니다.
%

% History:
% 16-Sep-2013   jsl Written.
% 30-Sep-2015   mk  Pimped with VR HMD support.
% 01-Jun-2017   mk  Pimped VR HMD support a bit more - Performance optimization.

%% 초기화
stereoscopic = 0;

% 통합 keyname과 0-1 정규화 색 공간을 설정합니다:
PsychDefaultSetup(2);

% 콘솔로의 문자 출력을 억제합니다:
ListenChar(2);

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL wrapper를 초기화합니다:
InitializeMatlabOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid = max(Screen('Screens'));

% 배경색을 정의합니다:
backgroundColor = GrayIndex(screenid);

% double buffer 전체 화면 창을 엽니다:
PsychImaging('PrepareConfiguration');
hmd = PsychVRHMD('AutoSetupHMD', 'Tracked3DVR', 'NoTimingSupport NoTimestampingSupport DebugDisplay', 0);
[win , winRect] = PsychImaging('OpenWindow', screenid, backgroundColor);

DrawFormattedText(win, 'Hang on, I am working on my first supershape :)', 'center', 'center');
Screen('Flip', win);

% onscreen window의 OpenGL 렌더링 context를 OpenGL wrapper에서 사용할 수
% 있도록 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen window
% 'win'에 그려집니다:
Screen('BeginOpenGL', win);

% 화면의 종횡비를 구합니다:
ar = RectHeight(winRect) / RectWidth(winRect);

%% 카메라 위치 등 설정

% viewport를 올바르게 설정합니다:
glViewport(0, 0, RectWidth(winRect), RectHeight(winRect));

% projection 행렬을 설정합니다. 이는 pin-hole camera 모델에 해당하는 원근
% 투영을 정의하며, 사람 눈과 일반적인 실제 카메라를 잘 근사합니다.
% 뭐, 코드 세 줄로 할 수 있는 최선의 근사치 정도입니다 ;-)
glMatrixMode(GL.PROJECTION);
glLoadIdentity;

if ~isempty(hmd)
    % 3D 입체 표시에는 VR HMD를 사용합니다:
    % HMD에서 최적 렌더링을 위한 카메라 projection 행렬을 가져와 설정합니다:
    [projMatrix{1}, projMatrix{2}] = PsychVRHMD('GetStaticRenderParameters', hmd);

    % stereo 렌더링을 활성화합니다:
    stereoscopic = 1;
else
    % 시선으로부터의 field of view는 25도입니다. 0.1 거리 단위보다 가깝거나
    % 100 거리 단위보다 먼 물체는 clipping되며, 종횡비는 모니터의
    % 종횡비에 맞게 조정됩니다:
    gluPerspective(25, 1/ar, 0.1, 100);
end

% modelview 행렬을 설정합니다. 이는 가상 카메라의 위치, 방향과
% 시선 방향을 정의합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;

% 카메라는 3D 위치 (0,10,15)에 있고, 위쪽은 (0,1,0)을 향하며,
% 월드 좌표계의 원점 (0,0,0)을 응시합니다:
gluLookAt(0, 10, 15,0,0,0,0,1,0);

%% 광원의 위치와 방출 특성 설정:

% OpenGL 지역 조명 모델을 켭니다. OpenGL이 지원하는 조명 모델은
% Gouraud shading을 사용하는 지역 Phong 모델입니다.
glEnable(GL.LIGHTING);

% 첫 번째 지역 광원 GL.LIGHT_0을 활성화합니다. 모든 OpenGL 구현은
% 최소 8개의 광원을 지원하도록 보장되어 있습니다.
glEnable(GL.LIGHT0);

% 우리의 point light source는 위치 (x,y,z) == (1,2,3)에 있습니다...
glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

% % 흰색 (1,1,1,1) diffuse 빛을 방출합니다:
glLightfv(GL.LIGHT0,GL.DIFFUSE, [ 1 1 1 1 ]);

% 흰색이지만 약한 (R,G,B) = (0.1, 0.1, 0.1) ambient 빛도
% 약간 있습니다:
glLightfv(GL.LIGHT0,GL.AMBIENT, [0.1 0.1 0.1 1]);

%% 재질(material) 속성 정의

% ambient, diffuse, specular 반사 계수를 설정해 정육면체의
% 빛 반사 특성을 정의합니다:
glMaterialfv(GL.FRONT,GL.AMBIENT, [ 0.0 0.0 1.0 1 ]);
glMaterialfv(GL.FRONT,GL.DIFFUSE, [ 0.1 0.1 1 1 ]);
glMaterialfv(GL.FRONT,GL.SHININESS,27.8);

%%

% depth test를 통해 올바른 가림(occlusion) 처리를 활성화합니다:
glEnable(GL.DEPTH_TEST);

% 부드러운 gouraud shading을 활성화합니다:
glShadeModel(GL.SMOOTH);

% 배경 clear color를 '회색' (R,G,B,A)=(0.5,0.5,0.5,1)으로 설정합니다:
glClearColor(0.5,0.5,0.5,1);

% backbuffer를 지웁니다. 이는 올바른 가림 처리를 위해 depth buffer도
% 함께 정리합니다. 애니메이션 루프에서처럼 장면을 다시 그릴 때는 항상
% depth buffer를 glClear해야 합니다. 그렇지 않으면 가림 처리가
% 엉뚱하게 꼬입니다...
glClear;

%% 초기 vertex 생성
m = 8;
a = 1;
b = 1;
n1 = 0.5;
n2 = 0.5;
n3 = 0.5;

super_vertices = superformula(a,b,m,n1,n2,n3);

% strip 미리 그리기
super_list = glGenLists(1);
glNewList(super_list, GL.COMPILE);
supershape(super_vertices);
glEndList;

Screen('EndOpenGL', win);
overlaytex = updateTextOverlay(win, a,b,m,n1,n2,n3);
showhelp = 1;
abort = 0;

% head tracking + HMD 사용 시 카메라 위치:
camPos = [0, 0, 1];

%% 애니메이션 루프: escape 키를 누를 때까지 실행
while ~abort
    if ~isempty(hmd)
        state = PsychVRHMD('PrepareRender', hmd, PsychGetPositionYawMatrix(camPos, 0));
    end

    for view = 0:stereoscopic
        Screen('SelectStereoDrawBuffer', win, view);

        Screen('BeginOpenGL', win);

        % HMD를 사용 중인가요?
        if ~isempty(hmd)
            % 눈별 projection 행렬을 사용합니다:
            glMatrixMode(GL.PROJECTION);
            glLoadMatrixd(projMatrix{view + 1});

            % head tracking으로 구동되는 눈별 modelView 행렬을 사용합니다:
            modelView = state.modelView{view + 1};
            glMatrixMode(GL.MODELVIEW);
            glLoadMatrixd(modelView);
        end

        [pressed, ~, keyCode] = KbCheck;

        if pressed

            if length(find(keyCode)) == 1

                switch find(keyCode)

                    case {KbName('LeftArrow')}
                        glRotatef(-5,0.0,1.0,0.0);

                    case {KbName('RightArrow')}
                        glRotatef(5,0.0,1.0,0.0);

                    case {KbName('UpArrow')}
                        glRotatef(-5,1.0,0.0,0.0);

                    case {KbName('DownArrow')}
                        glRotatef(5,1.0,0.0,0.0);

                    case {KbName('m'),KbName('a'),KbName('b'),KbName('j'),KbName('k'),KbName('l')}
                        % PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
                        Screen('EndOpenGL', win);

                        if find(keyCode) == KbName('m')
                            m = GetEchoNumber(win, 'Please input a new number for parameter m followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        if find(keyCode) == KbName('a')
                            a = GetEchoNumber(win, 'Please input a new number for parameter a followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        if find(keyCode) == KbName('b')
                            b = GetEchoNumber(win, 'Please input a new number for parameter b followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        if find(keyCode) == KbName('j')
                            n1 = GetEchoNumber(win, 'Please input a new number for parameter n1 followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        if find(keyCode) == KbName('k')
                            n2 = GetEchoNumber(win, 'Please input a new number for parameter n2 followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        if find(keyCode) == KbName('l')
                            n3 = GetEchoNumber(win, 'Please input a new number for parameter n3 followed by enter', 0.05*winRect(3),0.05*winRect(4), [], backgroundColor);
                        end

                        Screen('Flip', win);
                        DrawFormattedText(win, 'Hang on, I am thinking hard about your numbers...', 'center', 'center');
                        Screen('Flip', win);

                        overlaytex = updateTextOverlay(overlaytex, a,b,m,n1,n2,n3);

                        % 다음 프레임을 그리기 위해 다시 OpenGL 렌더링으로 전환합니다:
                        Screen('BeginOpenGL', win);

                        % vertex 생성
                        super_vertices = superformula(a,b,m,n1,n2,n3);
                        % strip 미리 그리기
                        super_list = glGenLists(1);
                        glNewList(super_list, GL.COMPILE);
                        supershape(super_vertices);
                        glEndList;

                    case {KbName('ESCAPE')}
                        abort = 1;

                    case {KbName('space')}
                        KbReleaseWait;
                        showhelp = ~showhelp;
                end
            end
        end

        % framebuffer를 지우고 supershape를 다시 그립니다:
        glClear;
        glCallList(super_list);

        % PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
        Screen('EndOpenGL', win);

        Screen('FrameRect', win, 0.5, [0 0 5 5]);
    end

    if showhelp
        Screen('DrawTexture', win, overlaytex, [], []);
    end

    % 다음 vertical retrace에 렌더링된 이미지를 표시합니다:
    Screen('Flip', win);
end

% super_list를 삭제하고 OpenGL 렌더링을 종료합니다:
Screen('BeginOpenGL', win);
glDeleteLists(super_list,1);
Screen('EndOpenGL', win);

% onscreen window를 닫고 다른 모든 리소스를 해제합니다:
Screen('Close', overlaytex);
sca;

% Matlab으로의 문자 출력을 활성화합니다:
ListenChar(0);

% 잘 끝났습니다!
return

function overlaytex = updateTextOverlay(overlaytex, a,b,m,n1,n2,n3)
    if Screen('WindowKind', overlaytex) == -1
        Screen('FillRect', overlaytex, 0.5);
    else
        winRect = Screen('Rect', overlaytex);
        overlaytex = Screen('OpenOffscreenWindow', overlaytex, 0.5, [0, 0, RectWidth(winRect), 0.2 * RectHeight(winRect)]);
    end

    text1 = 'SuperShape with parameters a, b, m, j (aka n1), k (aka n2) and l (aka n3).';
    text2 = ['Current values: m = ' num2str(m) ', a = ' num2str(a) ', b = ' num2str(b) ', j = ' num2str(n1) ', k = ' num2str(n2) ', l = ' num2str(n3)];
    text3 = 'To change a parameter press the corresponding key.\nTo rotate the object use the arrows.\nTo quit the program press escape';
    text4 = 'To toggle help press space';
    fulltext = [text1 '\n' text2 '\n' text3 '\n' text4];
    DrawFormattedText(overlaytex, fulltext, 'center', 'center', 0, 80)
    %DrawFormattedText(overlaytex, text1, 0.05*winRect(3), 0.03*winRect(4));
    %DrawFormattedText(overlaytex, text2, 0.05*winRect(3), 0.06*winRect(4));
    %DrawFormattedText(overlaytex, text3, 0.05*winRect(3), 0.10*winRect(4));
return

%% 이 함수는 주어진 입력 vertex로 quad_strip을 만듭니다
function supershape(vertices)
global GL %#ok<*GVMIS> 

for row_ind = 1:size(vertices(:,:,1),1)-1

    % 새로운 quad strip 그리기를 시작합니다:
    glBegin(GL.QUAD_STRIP);

    for column_ind = 1:size(vertices(:,:,1),2)

        for k = 1:-1:0

            aux_var = row_ind + k;

            x = vertices(aux_var,column_ind,1);
            y = vertices(aux_var,column_ind,2);
            z = vertices(aux_var,column_ind,3);

            norm_vector = calculateNormVec(vertices, aux_var, column_ind);
            glNormal3f(norm_vector(1),norm_vector(2),norm_vector(3));
            glVertex3f(x,y,z)
        end
    end

    glEnd;
end

return


%% 이 함수는 Gielis가 찾아낸 공식(A generic geometric transformation that unifies
% a wide range of natural and abstract shapes. American Journal of
% Botany 90(3):333–338, 2003)을 사용해 3D supershape의 vertex를 만듭니다.
% http://en.wikipedia.org/wiki/Superformula도 참고하세요.

% "The parameter m relates to the number of symmetries of a shape,
% parameter n1 determines flatness and sharpness of corners and convexity
% of sides. Both parameters n2 and n3 denote whether the shape is inscribed
% or circumscribed in the unit circle." (from
% http://know-center.tugraz.at/download_extern/papers/ISGI_SuperShapes_Lex_Kienreich.pdf)
function [super_vertices] = superformula(a,b,m,n1,n2,n3)

increments = 100;
theta = -pi:2*pi/(increments-1):pi;
phi = -pi/2:2*pi/(increments-1):pi/2;

x = zeros(length(theta),length(phi));
y = zeros(length(theta),length(phi));
z = zeros(length(theta),length(phi));
super_vertices = zeros(length(theta),length(phi),3);

for theta_ind = 1:length(theta)

    for phi_ind = 1:length(phi)

        r_theta = (abs(1/a*cos(theta(theta_ind)* m/4)).^n2  +  abs(1/b*sin(theta(theta_ind)*m/4)).^n3)^(1/n1);
        r_phi = (abs(1/a*cos(phi(phi_ind)* m/4)).^n2  +  abs(1/b*sin(phi(phi_ind)*m/4)).^n3)^(1/n1);

        x(theta_ind,phi_ind) = r_theta*cos(theta(theta_ind))*r_phi*cos(phi(phi_ind));
        y(theta_ind,phi_ind) = r_theta*sin(theta(theta_ind))*r_phi*cos(phi(phi_ind));
        z(theta_ind,phi_ind) = r_phi*sin(phi(phi_ind));
    end

end

super_vertices(:,:,1) = x./max(max(abs(x)));
super_vertices(:,:,2) = y./max(max(abs(y)));
super_vertices(:,:,3) = z./max(max(abs(z)));

return


%% 이 함수는 주어진 vertex에서의 normal vector를 만듭니다.
function [norm_vector] = calculateNormVec(vertices, row_ind, column_ind)

size_aux = vertices(:,:,1);

if column_ind == 1

    % column_ind가 1이라는 것은 phi가 -pi/2라는 뜻이고, 따라서 z축을 따라
    % 정렬된 supershape의 맨 아래 지점에 있다는 뜻입니다. 그러므로 column = 1인
    % 모든 vertex에서의 normal vector는 [0 0 -1]입니다.
    norm_vector = [0 0 -1];

elseif column_ind == size(size_aux,2)

    % column_ind가 size(size_aux,2)라는 것은 phi가 pi/2라는 뜻이고,
    % 따라서 z축을 따라 정렬된 supershape의 맨 위 지점에 있다는 뜻입니다.
    % 그러므로 column = size(size_aux,2)인 모든 vertex에서의 normal vector는
    % [0 0 1]입니다.
    norm_vector = [0 0 1];

elseif row_ind == 1 || row_ind == size(size_aux,1)

    % 이 경우는 supershape가 닫히는 가장자리(기본적으로 theta가 0과 2*pi)에
    % 있습니다. 이 지점들의 normal을 계산할 때는 아래와 같은 방식으로 하되,
    % 행의 끝/처음에 있는 값들을 대신 고려해야 합니다.
    row_aux = 1;

    norm_vector1 = cross(vertices(row_aux+1,column_ind,:)-vertices(row_aux,column_ind,:),vertices(row_aux,column_ind+1,:)-vertices(row_aux,column_ind,:));
    norm_vector1_aux = [norm_vector1(1,1,1) norm_vector1(1,1,2) norm_vector1(1,1,3)]./norm([norm_vector1(1,1,1) norm_vector1(1,1,2) norm_vector1(1,1,3)]);

    norm_vector2 = cross(vertices(row_aux,column_ind+1,:)-vertices(row_aux,column_ind,:),vertices(end-1,column_ind,:)-vertices(row_aux,column_ind,:));
    norm_vector2_aux = [norm_vector2(1,1,1) norm_vector2(1,1,2) norm_vector2(1,1,3)]./norm([norm_vector2(1,1,1) norm_vector2(1,1,2) norm_vector2(1,1,3)]);

    norm_vector3 = cross(vertices(end-1,column_ind,:)-vertices(row_aux,column_ind,:),vertices(row_aux,column_ind-1,:)-vertices(row_aux,column_ind,:));
    norm_vector3_aux = [norm_vector3(1,1,1) norm_vector3(1,1,2) norm_vector3(1,1,3)]./norm([norm_vector3(1,1,1) norm_vector3(1,1,2) norm_vector3(1,1,3)]);

    norm_vector4 = cross(vertices(row_aux,column_ind-1,:)-vertices(row_aux,column_ind,:),vertices(row_aux+1,column_ind,:)-vertices(row_aux,column_ind,:));
    norm_vector4_aux = [norm_vector4(1,1,1) norm_vector4(1,1,2) norm_vector4(1,1,3)]./norm([norm_vector4(1,1,1) norm_vector4(1,1,2) norm_vector4(1,1,3)]);

    norm_vector = sum([norm_vector1_aux; norm_vector2_aux; norm_vector3_aux; norm_vector4_aux]);

else
    % 다른 모든 vertex에서의 normal은 이를 둘러싼 네 quad face의 normal을
    % 각각 계산해 더한 값으로 구합니다.
    norm_vector1 = cross(vertices(row_ind+1,column_ind,:)-vertices(row_ind,column_ind,:),vertices(row_ind,column_ind+1,:)-vertices(row_ind,column_ind,:));
    norm_vector1_aux = [norm_vector1(1,1,1) norm_vector1(1,1,2) norm_vector1(1,1,3)]./norm([norm_vector1(1,1,1) norm_vector1(1,1,2) norm_vector1(1,1,3)]);

    norm_vector2 = cross(vertices(row_ind,column_ind+1,:)-vertices(row_ind,column_ind,:),vertices(row_ind-1,column_ind,:)-vertices(row_ind,column_ind,:));
    norm_vector2_aux = [norm_vector2(1,1,1) norm_vector2(1,1,2) norm_vector2(1,1,3)]./norm([norm_vector2(1,1,1) norm_vector2(1,1,2) norm_vector2(1,1,3)]);

    norm_vector3 = cross(vertices(row_ind-1,column_ind,:)-vertices(row_ind,column_ind,:),vertices(row_ind,column_ind-1,:)-vertices(row_ind,column_ind,:));
    norm_vector3_aux = [norm_vector3(1,1,1) norm_vector3(1,1,2) norm_vector3(1,1,3)]./norm([norm_vector3(1,1,1) norm_vector3(1,1,2) norm_vector3(1,1,3)]);

    norm_vector4 = cross(vertices(row_ind,column_ind-1,:)-vertices(row_ind,column_ind,:),vertices(row_ind+1,column_ind,:)-vertices(row_ind,column_ind,:));
    norm_vector4_aux = [norm_vector4(1,1,1) norm_vector4(1,1,2) norm_vector4(1,1,3)]./norm([norm_vector4(1,1,1) norm_vector4(1,1,2) norm_vector4(1,1,3)]);

    norm_vector = sum([norm_vector1_aux; norm_vector2_aux; norm_vector3_aux; norm_vector4_aux]);

end

return
