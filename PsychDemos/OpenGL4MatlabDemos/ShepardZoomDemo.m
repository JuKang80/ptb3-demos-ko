function ShepardZoomDemo
% ShepardZoomDemo
%
% 이 데모는 Shepard tone 착시를 시각적으로 구현한 일종의 데모입니다.
% "Spectral Texturing"이라는 OpenGL 기법을 이용해 텍스처 여러 개를
% alpha blending으로 서로 겹쳐 섞으면서 끝없는 zoom을 만들어 냅니다...
%
% 이 기법과 자극에 대한 더 자세한 내용은 다음에서 확인할 수 있습니다:
% http://www.kyb.tuebingen.mpg.de/~berger/spectraltexturing/
%
% "Spectral Texturing" 기법은 Siggraph 2003에서 sketch로 발표되었습니다:
% http://doi.acm.org/10.1145/965400.965509
% 2004년 VSS demo night에서도 시연되었습니다.
%
% 실험에 이 자극을 자유롭게 사용해도 좋지만, 사용 방법을
% Daniel Berger에게 친절히 알려 주시기 바랍니다: daniel.berger@tuebingen.mpg.de
%
% 이 데모의 원본 코드는 2003년 Daniel Berger가 작성했습니다.
% 이 코드는 2006년 Mario Kleiner가 PsychToolbox에서 사용할 수 있도록
% 수정했습니다.

% OpenGL Psychtoolbox에서 실행 중인지 확인하고, 아니면 중단합니다:
AssertOpenGL;

% 제어 키의 keycode를 설정합니다:
KbName('UnifyKeyNames');
rotccw=KbName('LeftArrow');
rotcw=KbName('RightArrow');
decrease=KbName('DownArrow');
increase=KbName('UpArrow');
escape=KbName('ESCAPE');
toggle(1)=KbName('1!');
toggle(2)=KbName('2@');
toggle(3)=KbName('3#');
toggle(4)=KbName('4$');
toggle(5)=KbName('5%');
helptoggle=KbName('h');

% zoom의 초기 방향과 속도:
stepper = 1;

% 초기 회전 속도:
rotspeed=-0.1;

% 이 데모를 위해 synctest를 짧게 줄입니다:
oldlevel = Screen('Preference', 'SkipSyncTests', 1);

% Psychtoolbox의 OpenGL 저수준 지원을 초기화합니다:
InitializeMatlabOpenGL;

% 보조 디스플레이에 검은색 배경으로 onscreen window를 엽니다:
screenid = max(Screen('Screens'));
[win winrect] = Screen('OpenWindow', screenid, 0);

% 창 크기를 조회합니다. 나중에 창의 종횡비(aspect ratio)에 맞는
% 올바른 스케일링을 계산하는 데 필요합니다:
[width height] = Screen('WindowSize', win);

ifi=Screen('GetFlipInterval', win);
vbl=Screen('Flip', win);

% zoom을 위한 몇 가지 설정...
showlayer =[1,1,1,1,1];
hold=0;
flattransparency=0;

% 색상 채널과 alpha 채널이 있는 PNG 이미지를 읽습니다:
teximage = imread([ PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/snowy_rgb.png' ]);
alpha    = imread([ PsychtoolboxRoot 'PsychDemos/OpenGL4MatlabDemos/snowy_a.png' ]);

% imread()가 1채널 휘도 이미지로 읽어 왔더라도 teximage가 3채널 RGB 이미지로
% 표현되도록 합니다. 나중에 코드를 단순하게 만들기 위한 다소 투박한 방법입니다...
if size(teximage,3) == 1
    teximage(:,:,2) = teximage(:,:,1);
    teximage(:,:,3) = teximage(:,:,1);
end

% 이미지에 4번째 채널로 alpha 채널을 추가합니다:
teximage(:,:,4)=alpha(:,:);

if (flattransparency)
    % 이 모드에서는 alpha를 50% 상수로 설정합니다:
    teximage(:,:,4)=128;
end

% 빠른 텍스처 mipmap 생성을 위해서는 하드웨어가
% framebuffer object extension을 지원해야 합니다...
if ~isempty(strfind(glGetString(GL.EXTENSIONS), '_framebuffer_object'))
    % 이 시스템에서는 하드웨어 기반의 자동·고속 mipmap 텍스처 해상도
    % 피라미드 생성을 지원합니다. 이를 이용해 텍스처 mipmap 객체를
    % 빠르게 만드세요:

    % 입력 이미지로부터 "power of two"(pot) 텍스처를 만듭니다(이 경우 크기가
    % 2^8*2^8, 즉 가로 256픽셀, 세로 256픽셀인 텍스처):
    tex = Screen('MakeTexture', win, teximage, [], 1);

    % power-of-two 크기 텍스처의 OpenGL texture handle을 가져옵니다:
    texture=Screen('GetOpenGLTexture', win, tex);

    % 자체 OpenGL 렌더링 코드를 활성화합니다:
    Screen('BeginOpenGL', win);
    
    % 사용할 텍스처를 바인딩합니다:
    glBindTexture(GL.TEXTURE_2D, texture);   %  2d texture (x and y size)

    % 모든 depth level을 하드웨어에서 자동으로 생성하도록 요청합니다:
    glGenerateMipmapEXT(GL.TEXTURE_2D);
else
    % 이 그래픽 하드웨어는 자동 mipmap 텍스처 생성을 위한 OpenGL extension을
    % 지원하지 않습니다. 수동으로, 계산 비용이 큰 방식으로 직접 만들어야 합니다...
    
    % Matlab 행렬을 OpenGL 이진 이미지 데이터로 직접 변환합니다:
    for i=1:4
        glpixels(i,:,:) = teximage(:,:,i);
    end;
    glpixels = uint8(glpixels);
    
    % 자체 OpenGL 렌더링 코드를 활성화합니다:
    Screen('BeginOpenGL', win);

    % 텍스처 객체를 생성합니다:
    texture = glGenTextures(1);
    
    % 이 텍스처 객체를 power-of-two 텍스처로 사용하도록 바인딩합니다:
    glBindTexture(GL.TEXTURE_2D, texture);

    % GLU로 이미지 해상도의 mipmap 피라미드를 계산하고 그로부터
    % OpenGL 텍스처를 만듭니다. 이 방법은 아주 느립니다...
    r = gluBuild2DMipmaps(GL.TEXTURE_2D, 4, size(teximage,1), size(teximage,2), GL.RGBA, GL.UNSIGNED_BYTE, glpixels);
    if r>0
        error('gluBuild2DMipmaps failed for some reason.');
    end
end

% 텍스처가 준비되었으니 렌더링 매개변수를 설정합니다:

% 확대(magnification)와 축소(minification) 필터를 설정합니다:
glTexParameteri(GL.TEXTURE_2D,GL.TEXTURE_MAG_FILTER,GL.LINEAR); %  텍스처보다 크게 렌더링될 때 선형으로 스케일합니다
if ~IsGLES
    glTexParameteri(GL.TEXTURE_2D,GL.TEXTURE_MIN_FILTER,GL.LINEAR_MIPMAP_LINEAR); %  텍스처보다 작게 렌더링될 때 선형 스케일 + mipmap을 적용합니다
else
    glTexParameteri(GL.TEXTURE_2D,GL.TEXTURE_MIN_FILTER,GL.LINEAR);
end

% 모든 방향으로 무한 반복되도록 wrapping 동작을 설정합니다:
glTexParameteri(GL.TEXTURE_2D,GL.TEXTURE_WRAP_S,GL.REPEAT);
glTexParameteri(GL.TEXTURE_2D,GL.TEXTURE_WRAP_T,GL.REPEAT);

% 텍스처 색상이 전역 색상 값을 변조(modulate)하도록 합니다:
glTexEnvf(GL.TEXTURE_ENV, GL.TEXTURE_ENV_MODE, GL.MODULATE);

% blending 방정식을 설정합니다. 이 값들을 이것저것 바꿔 보면 배울 점이 많습니다!
blendfg = 6;
blendbg = 7;

switch(blendfg)
  case 0 %  GL.ZERO
    blend_sfactor=GL.ZERO;
  case 1 %  GL.ONE
    blend_sfactor=GL.ONE;
  case 2 %  GL.DST_COLOR
    blend_sfactor=GL.DST_COLOR;
  case 3 % GL.SRC_COLOR
    blend_sfactor=GL.SRC_COLOR;
  case 4 % GL.ONE_MINUS_DST_COLOR
    blend_sfactor=GL.ONE_MINUS_DST_COLOR;
  case 5 % GL.ONE_MINUS_SRC_COLOR
    blend_sfactor=GL.ONE_MINUS_SRC_COLOR;
  case 6 % GL.SRC_ALPHA
    blend_sfactor=GL.SRC_ALPHA;
  case 7 % GL.ONE_MINUS_SRC_ALPHA
    blend_sfactor=GL.ONE_MINUS_SRC_ALPHA;
  case 8 % GL.DST_ALPHA
    blend_sfactor=GL.DST_ALPHA;
  case 9 % GL.ONE_MINUS_DST_ALPHA
    blend_sfactor=GL.ONE_MINUS_DST_ALPHA;
  case 10 % GL.SRC_ALPHA_SATURATE
    blend_sfactor=GL.SRC_ALPHA_SATURATE;
end

switch(blendbg)
  case 0 %  GL.ZERO
    blend_dfactor=GL.ZERO;
  case 1 %  GL.ONE
    blend_dfactor=GL.ONE;
  case 2 %  GL.DST_COLOR
    blend_dfactor=GL.DST_COLOR;
  case 3 % GL.SRC_COLOR
    blend_dfactor=GL.SRC_COLOR;
  case 4 % GL.ONE_MINUS_DST_COLOR
    blend_dfactor=GL.ONE_MINUS_DST_COLOR;
  case 5 % GL.ONE_MINUS_SRC_COLOR
    blend_dfactor=GL.ONE_MINUS_SRC_COLOR;
  case 6 % GL.SRC_ALPHA
    blend_dfactor=GL.SRC_ALPHA;
  case 7 % GL.ONE_MINUS_SRC_ALPHA
    blend_dfactor=GL.ONE_MINUS_SRC_ALPHA;
  case 8 % GL.DST_ALPHA
    blend_dfactor=GL.DST_ALPHA;
  case 9 % GL.ONE_MINUS_DST_ALPHA
    blend_dfactor=GL.ONE_MINUS_DST_ALPHA;
  case 10 % GL.SRC_ALPHA_SATURATE
    blend_dfactor=GL.SRC_ALPHA_SATURATE;
end

% 부드러운 shading을 활성화합니다:
glShadeModel(GL.SMOOTH);

% alpha blending을 활성화합니다:
glEnable(GL.BLEND);

% 디스플레이 종횡비를 고려해 가상 카메라의 원근 투영을 설정합니다:
glMatrixMode(GL.PROJECTION);
glLoadIdentity;
gluPerspective(63.0, width/height,0.5,2000.0);

% 카메라 위치와 방향을 설정합니다:
glMatrixMode(GL.MODELVIEW);
glLoadIdentity;
yaw=0.0;
pitch=90.0;
roll=0.0;
glRotatef(yaw, 0, 1, 0);
glRotatef(pitch, 1, 0, 0);
glRotatef(roll, 0, 0, 1);
glTranslatef(0,-50,0);

% clear color를 설정하고 버퍼를 지웁니다:
clearcolor = [0.9 0.9 1 1];
glClearColor(clearcolor(1),clearcolor(2),clearcolor(3),clearcolor(4));
glClear; % depth buffer와 color buffer를 지웁니다.

% 레이어 위치와 순서의 초기 설정...
layercnt=[0,20000,40000,60000,80000];
firstlayer=0;
xo=[0.2, 0.3, 0.4, 0.5, 0.6];
yo=[0.6, 0.5, 0.4, 0.3, 0.2];

% 레이어별 텍스처 기본 색상을 설정합니다:
texcolor = ones(8,4);
texcolor(1,:)=[128 100 80 255];
texcolor(2,:)=[255 255 255 200];
texcolor(3,:)=[255 255 255 200];
texcolor(4,:)=[255 255 255 200];
texcolor(5,:)=[255 255 255 200];
texcolor(6,:)=[255 255 255 200];
texcolor(7,:)=[255 255 255 200];
texcolor(8,:)=[255 255 255 200];
texcolor=texcolor/255;

% 도움말 텍스트 설정:
drawhelp = 1;
helptext = ['Daniel Bergers "Shepard Zoom"\n\n' ...
            'Keys and their meaning:\n\n(h) - Toggle display of this help text\n(1) to (5) - Toggle texture layer 1 to 5\n' ...
            'Left/Right Cursor keys - Rotate ccw/cw\nUp/Down Cursor keys - Zoom in/out\nESCape key - Quit demo\n'];

Screen('TextSize', win, 24);
Screen('TextStyle', win, 1);
Screen('TextColor', win, [255 0 0]);

% 초기 회전 속도를 설정합니다:
rotpos=0.0;
zpos=0;

% 끝없는 애니메이션 루프. ESCape 키를 누를 때까지 실행됩니다.
while 1
    % 키보드를 확인합니다:
    [isdown secs keycode]=KbCheck;
    [mox, moy, buttons]=GetMouse;
    if isdown || any(buttons)
        if keycode(escape) || any(buttons)
            % 루프를 빠져나가고, 그에 따라 데모를 종료합니다.
            break;
        end
        
        if keycode(increase)
            % zoom in 속도를 높입니다:
            stepper=stepper+0.01;
        end
        
        if keycode(decrease)
            % zoom in 속도를 낮춥니다:
            stepper=stepper-0.01;
        end

        if keycode(rotcw)
            % 시계 방향 회전 속도를 높입니다:
            rotspeed = rotspeed - 0.001;
        end

        if keycode(rotccw)
            % 시계 방향 회전 속도를 낮춥니다:
            rotspeed = rotspeed + 0.001;
        end

        if keycode(helptoggle)
            % 도움말 텍스트 표시를 켜고 끕니다:
            drawhelp = 1 - drawhelp;

            % 키 debounce 처리:
            while KbCheck; end;
        end

        for i=1:5
            % i번째 레이어 렌더링을 켜고 끕니다:
            if keycode(toggle(i))
                showlayer(i)=1-showlayer(i);
                % 키 debounce 처리:
                while KbCheck; end;
            end
        end
    end

    % 현재 modelview 행렬을 백업해 두었다가 프레임 그리기가 끝날 때
    % 현재 상태로 복원할 수 있게 합니다:
    glPushMatrix;

    % blending과 텍스처 레이어 이동을 이용해 텍스처 안으로 또는 밖으로
    % 끝없이 zoom되는 효과를 렌더링합니다.

    % groundplane의 가장 아래 레이어를 단일 색상으로 그립니다:
    glColor4f(texcolor(1,1), texcolor(1,2), texcolor(1,3), texcolor(1,4));
    glDisable(GL.TEXTURE_2D);
    glBlendFunc(GL.ONE,GL.ZERO);
    glBegin(GL.QUADS);
        glVertex3f(-100.0, 0.0, -100.0);     % 왼쪽 위
        glVertex3f(100.0, 0.0, -100.0);  % 오른쪽 위
        glVertex3f(100.0, 0.0, 100.0);  % 오른쪽 아래
        glVertex3f(-100.0, 0.0, 100.0);  % 왼쪽 아래
    glEnd;

    % 다른 모든 레이어는 텍스처를 입혀 그립니다:
    glEnable(GL.TEXTURE_2D);
    glBindTexture(GL.TEXTURE_2D, texture);
    
    % 적절한 alpha blending을 설정합니다:
    glBlendFunc(blend_sfactor,blend_dfactor);

    % 평면 위 가상 위치, 즉 zoom factor를 갱신합니다:
    oz=zpos;
    zpos=zpos+stepper;
    ad=(zpos*100.0)-(oz*100.0);

    % 'stepper'가 zoom의 방향과 속도를 정의합니다:
    if stepper>0
        while (zpos>7500.0) zpos=zpos-5000.0; end
    else
        while (zpos<2500.0) zpos=zpos+5000.0; end
    end

    % zoom하는 동안 평면을 회전시킵니다:
    rotpos=rotpos+rotspeed;
    if (rotpos>360.0) rotpos=rotpos-360.0; end
    if (rotpos<-360.0) rotpos=rotpos+360.0; end
    glRotatef(rotpos,0.0,1.0,0.0);

    % 레이어 스케일링과 레이어 순서를 갱신합니다:
    for i=0:4
        % 레이어의 가상 depth level을 갱신합니다:
        if (hold==0) layercnt(i+1)=layercnt(i+1) + 2; end
        layercnt(i+1)=layercnt(i+1)+ad;

        % zoom 방향 'stepper'에 따라 갱신합니다...
        if stepper>0
            % 레이어 i가 바깥 가장자리에 도달했나요?
            if (layercnt(i+1)>=100000)
                % 예. depth를 초기화하고 새로운 첫 번째 레이어로 만듭니다:
                layercnt(i+1)=0;
                firstlayer=i;
                % 텍스처 좌표를 무작위로 지정합니다:
                xo(i+1)=rand;
                yo(i+1)=rand;
            end
        else
            % 레이어 i가 안쪽 가장자리에 도달했나요?
            if (layercnt(i+1)<=0)
                % 예. depth를 초기화하고 새로운 첫 번째 레이어로 만듭니다:
                layercnt(i+1)=100000;
                firstlayer=mod(i+1, 5);
                % 텍스처 좌표를 무작위로 지정합니다:
                xo(i+1)=rand;
                yo(i+1)=rand;
            end
        end
    end

    % 'firstlayer'를 맨 아래로 해서 다섯 개 레이어를 모두 그립니다:
    for j=firstlayer:firstlayer+4
        i=mod(j,5)+1;
        if (showlayer(i))
            % 갱신된 공간 스케일링 계수 'fstep'으로 레이어를 그립니다:
            fstep=exp(layercnt(i)/15000.0);

            % fk는 이 레이어에 미리 곱해지는 alpha 계수입니다. 레이어가
            % 나타난 뒤 부드럽게 fade in되고, 사라지기 전에 부드럽게
            % fade out되도록 하는 데 사용합니다.
            
            % 기본값은 1이며 완전히 보이는 상태입니다.
            fk=1.0;

            % 처음 20000 단위 또는 마지막 20000 단위 동안 선형 ramp로
            % fade in 또는 fade out합니다:
            %if (layercnt(i)<10000) fk=layercnt(i)/10000.0; end
            if (layercnt(i)<20000) fk=layercnt(i)/20000.0; end
            if (layercnt(i)>80000) fk=(99999-layercnt(i))/20000.0; end

            % 계산한 alpha 값 fk를 레이어에 적용합니다:
            glColor4f(texcolor(i+3,1),texcolor(i+3, 2),texcolor(i+3, 3),texcolor(i+3, 4)*fk);

            % 그립니다:
            glBegin(GL.QUADS);
            glTexCoord2f(0.0+xo(i), 20.0+yo(i)); glVertex3f(-40.0*fstep, 0.0, -40.0*fstep);     % 왼쪽 위
            glTexCoord2f(20.0+xo(i),20.0+yo(i)); glVertex3f(40.0*fstep, 0.0, -40.0*fstep);  % 오른쪽 위
            glTexCoord2f(20.0+xo(i), 0.0+yo(i)); glVertex3f(40.0*fstep, 0.0, 40.0*fstep);  % 오른쪽 아래
            glTexCoord2f(0.0+xo(i), 0.0+yo(i)); glVertex3f(-40.0*fstep, 0.0, 40.0*fstep);  % 왼쪽 아래
            glEnd;
        end
    end

    % modelview 행렬을 렌더링 전 상태로 되돌립니다:
    glPopMatrix;
    
    % OpenGL 렌더링을 마칩니다:
    Screen('EndOpenGL', win);

    % 활성화되어 있으면 도움말 텍스트를 그립니다:
    if drawhelp
        DrawFormattedText(win, helptext, 'center', 'center');
    end
    
    % retrace에 동기화해 flip을 수행합니다.
    vbl = Screen('Flip', win, vbl + 1.5 * ifi);
    
    % 다음 프레임을 그리기 위해 자체 OpenGL 렌더링 코드를 다시 활성화합니다:
    Screen('BeginOpenGL', win);

end % 애니메이션 루프의 다음 iteration...

% OpenGL 렌더링을 마칩니다:
Screen('EndOpenGL', win);

% 끝났습니다! 창을 닫고 모든 텍스처 리소스를 해제합니다:
sca;

% synctest 설정을 데모 실행 전 상태로 복원합니다:
Screen('Preference', 'SkipSyncTests', oldlevel);

% 종료합니다.
return;
