function BlurredMipmapDemo(deviceIndexOrMoviename, gazeRadius, customMipmap)
% BlurredMipmapDemo - adaptive mipmapping으로 라이브 비디오나 영화를
% 흐리게(blur) 보여 주는 방법을 시연합니다.
%
% 이 데모는 연결된 카메라에서 캡처한 라이브 비디오 스트림이나 재생 중인
% 영화의 일부 영역을 선택적으로 흐리게 만드는 방법을 보여 줍니다. 여기서
% 사용하는 방법은 GLSL shader로 출력 픽셀마다 개별 blur level을 선택하는
% 것입니다. 마우스 커서에 가까운 픽셀(시선 위치를 시뮬레이션하며, 예를
% 들어 eyetracker로 얻은 값)은 선명하게 그리고, 방사형 거리가 멀어질수록
% low-pass filtering으로 점점 더 흐릿하게 그립니다.
%
% 여기서 사용하는 blur 방식은 계산적으로 효율적이고 빠릅니다. 이미지
% 해상도 피라미드를 만들어 서로 다른 해상도의 비디오 이미지 버전들을
% 미리 계산해 두고, shader는 출력 픽셀마다 low-pass filtered 이미지
% 피라미드에서 적절한 "level of detail"의 색 정보를 조회하기만 하기
% 때문입니다. 이 해상도 피라미드는 OpenGL "mip-mapping"을 사용해 각
% 이미지에 대해 빠르게 GPU 가속으로 자동 생성됩니다. 이 방법은
% downsampling에 고정된 low-pass filter를 사용하는데 보통은 box
% filter이지만, 사용되는 filter의 정확한 종류는 시스템에 따라 다르며
% 그래픽 카드, 그래픽 드라이버 버전, 운영체제에 따라 달라질 수 있습니다.
%
% 이 데모는 최신 그래픽 하드웨어가 필요하며 오래된 그래픽 카드에서는
% 동작하지 않습니다.
%
% 사용법:
%
% BlurredMipmapDemo([deviceIndexOrMoviename=0][, gazeRadius=25][, customMipmap=0])
%
% 'gazeRadius' 커서 위치로부터의 거리에 따른 falloff 반경(픽셀 단위).
% 커서 위치에서 멀어질수록 해상도가 얼마나 빠르게 떨어지는지 결정합니다.
% 값이 작을수록 시뮬레이션되는 "foveal area"가 작아집니다.
%
% 'deviceIndexOrMoviename' = 선택 사항: 비디오 캡처 장치의 인덱스 또는
% 영화 파일의 전체 경로. 기본값은 자동 선택된 기본 비디오 소스입니다.
%
% 'customMipmap' 선택 사항: 0이 아니면 GPU의 비교적 단순한 내장 filter
% 대신, mipmap 생성 중 downsampling에 custom shader를 사용합니다.
%
% 아무 키나 누르면 데모가 끝납니다.
%

% History:
% 28.08.2012  mk  Written.

% Child protection (초기 안전 점검):
AssertOpenGL;

% 출력에 사용할 최대 display id를 선택합니다:
screenId = max(Screen('Screens'));

if nargin < 1 || isempty(deviceIndexOrMoviename)
    deviceIndexOrMoviename = [];
end

if nargin < 2 || isempty(gazeRadius)
    gazeRadius = 25;
end

if nargin < 3 || isempty(customMipmap)
    customMipmap = 0;
end

% 영화 파일 이름인가요?
if ischar(deviceIndexOrMoviename)
    % 예: 영화를 재생합니다.
    moviename = deviceIndexOrMoviename;
    ismovie = 1;
else
    % 아니오: 아무것도 없거나 숫자형 비디오 캡처 deviceindex입니다.
    % 비디오 캡처를 수행합니다.
    ismovie = 0;
end

if customMipmap == 0
    % GPU 드라이버 내장 방식으로 mipmap을 자동 생성합니다:
    dontautomip = 0;
else
    % mipmap을 자동으로 생성하지 않고 자체 downsampling을 사용합니다:
    if ismovie
        % 'GetMovieImage'에 맞는 올바른 flag입니다:
        dontautomip = 8; 
    else
        % 'GetCapturedImage'에 맞는 올바른 flag입니다:
        dontautomip = 16;
    end
end

try
    % 검은색 배경으로 onscreen window를 엽니다:
    win = Screen('OpenWindow', screenId, 0);
    [w, h] = Screen('WindowSize', win); %#ok<*ASGLU>
    
    % adaptive mipmap 조회용 GLSL shader를 불러와 생성합니다:
    shaderpath = fileparts(mfilename('fullpath'));
    shader = LoadGLSLProgramFromFiles([shaderpath filesep 'BlurredMipmapDemoShader'], 1);
    
    % mip-mapped 비디오 이미지의 입력 소스로 texture unit 0을 shader에
    % 바인딩합니다:
    glUseProgram(shader);
    glUniform1i(glGetUniformLocation(shader, 'Image'), 0);
    glUseProgram(0);

    % MipMap 피라미드 생성 중 downsampling용 GLSL shader를 불러와
    % 생성합니다. 이 예제 shader는 표준편차 1.0인 3x3 gaussian filter
    % kernel을 사용합니다:
    mipmapshader = LoadGLSLProgramFromFiles([shaderpath filesep 'MipMapDownsamplingShader.frag.txt'], 1);
    
    if ismovie
        % 영화를 열고 재생을 시작합니다:
        movie = Screen('OpenMovie', win, moviename);
        Screen('PlayMovie', movie, 1, 1, 1);
    else
        % 비디오 캡처 장치 'deviceIndex'를 엽니다:
        grabber = Screen('OpenVideoCapture', win, deviceIndexOrMoviename);
        
        % 비디오 캡처를 시작합니다:
        Screen('StartVideoCapture', grabber, realmax, 1);
    end
    
    % 커서를 cross-hair로 바꿉니다:
    ShowCursor('CrossHair');
    
    tex = [];
    count = 0;
    t=GetSecs;
    
    % 키를 누르거나 10분이 지날 때까지 반복합니다:
    while ((GetSecs - t) < 600) && ~KbCheck
        % 다음 비디오 이미지나 영화 프레임을 기다립니다. 첫 번째 '1'은 폴링
        % 대신 다음 이미지를 blocking으로 기다리라고 요청합니다. 'tex'는
        % 효율을 높이기 위해 재활용하도록 반환됩니다. specialMode flag
        % '1'은 Screen()이 Texture를 GL_TEXTURE_2D Texture로 반환하도록
        % 요청합니다. 자동 mip-mapping에 의한 low-pass filtering이 동작하려면
        % 이것이 필요합니다:
        if ismovie
            % 다음 영화 프레임을 가져옵니다:
            tex = Screen('GetMovieImage', win, movie, 1, [], 1 + dontautomip);
        else
            % 다음 비디오 프레임을 가져옵니다:
            tex = Screen('GetCapturedImage', win, grabber, 1, tex, 1 + dontautomip);
        end
        
        % 새 비디오 프레임이 담긴 유효한 'tex'ture가 반환되었나요?
        if tex > 0
            % 예. 현재 마우스 커서 위치로 시뮬레이션되는 "center of gaze"를
            % 가져옵니다:
            [gazeX, gazeY] = GetMouse(win);
            
            % y축 방향을 뒤집습니다. Shader의 원점은 왼쪽 아래이지,
            % GetMouse()처럼 왼쪽 위가 아닙니다:
            gazeY = h - gazeY;
            
            % mipmap을 직접 생성해야 하나요?
            if dontautomip
                % 예: 더 세밀한 제어를 제공하지만 성능은 낮은, shader 기반
                % mipmap 생성용 PTB 유틸리티 함수를 사용합니다. downsampling
                % shader로 'mipmapshader'를 사용하고, '1'로 shader의
                % bilinear filtering을 활성화합니다:
                CreateResolutionPyramid(tex, mipmapshader, 1);
            end
            
            % framegrabber에서 가져온 새 비디오 Texture를 그립니다. 그리는
            % 동안 GLSL 'shader'를 적용합니다. filterMode 3을 사용합니다.
            % 이렇게 하면 mipmap 이미지 해상도 피라미드가 자동으로 생성된 뒤,
            % 'shader'가 이미지 피라미드의 서로 다른 blur level에서 lowpass
            % filtered 픽셀을 적응적으로 조회해 중심 고정점(center of
            % fixation)에서 멀어질수록 해상도가 낮아지는 전형적인 foveation
            % 효과를 시뮬레이션합니다. 시선 중심 (gazeX, gazeY)과 foveation
            % 반경 'gazeRadius'를 auxParameters로 전달합니다. auxParameters는
            % 항상 4의 배수 개수 성분을 가져야 하므로, 길이 4에 맞추기 위해
            % 0 값을 padding으로 추가합니다:
            Screen('DrawTexture', win, tex, [], [], [], 3, [], [], shader, [], [gazeX, gazeY, gazeRadius, 0]);
            
            % 영화를 재생하는 경우 Texture를 닫아야 합니다:
            if ismovie
                Screen('Close', tex);
            end
            
            % 다음 비디오 refresh에 표시합니다:
            Screen('Flip', win);
        end
        
        % 프레임 카운터를 증가시킵니다:
        count = count + 1;
    end
    
    % 몇 가지 타이밍 통계를 표시합니다:
    telapsed = GetSecs - t;
    avgfps = count / telapsed;
    fprintf('Average frames per second: %f.\n', avgfps);
    
    if ismovie
        % 영화를 멈추고 닫습니다:
        Screen('PlayMovie', movie, 0);
        Screen('CloseMovie', movie);
    else
        % 비디오 소스를 멈추고 닫습니다:
        Screen('StopVideoCapture', grabber);
        Screen('CloseVideoCapture', grabber);
    end
    
    % 나머지 모든 것을 닫습니다:
    sca;
    
catch %#ok<*CTCH>
    % 오류 처리, 비상 종료:
    sca;
    psychrethrow(psychlasterror);
end
