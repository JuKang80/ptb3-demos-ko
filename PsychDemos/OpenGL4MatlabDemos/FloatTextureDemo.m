function FloatTextureDemo(singlefbo, trials)

if nargin < 1
    singlefbo=1;
end;

if nargin < 2
    trials = 1;
end;

% 스크립트가 OpenGL Psychtoolbox에서 실행 중인지 확인합니다?
AssertOpenGL;

% 표시에 사용할 화면을 찾습니다:
screenid=max(Screen('Screens'));

% OpenGL 3D 렌더링 지원을 위해 Psychtoolbox를 설정하고
% mogl OpenGL for Matlab 래퍼를 초기화합니다:
InitializeMatlabOpenGL(1);

% 주 디스플레이 화면에 더블 버퍼링되는 전체 화면 창을 엽니다.
[win , winRect] = Screen('OpenWindow', screenid);

% 테스트 입력 이미지를 읽습니다...
impath = [PsychtoolboxRoot '/PsychDemos/konijntjes1024x768.jpg']
%impath = [PsychtoolboxRoot '/PsychDemos/OpenGL4MatlabDemos/earth_512by256.jpg']
inputimage = imread(impath);
% ...회색조 이미지로 변환합니다...
inputimage = rgb2gray(inputimage);
% inputimage = inputimage(1:256,1:256);
% 정사각형이고 2의 거듭제곱 크기가 되도록 패딩합니다:
msize = pow2(ceil(log2(max(size(inputimage)))))
tmpimage = zeros(msize, msize);
tmpimage(1:size(inputimage,1), 1:size(inputimage,2)) = inputimage(:,:);
inputimage = tmpimage;

% ...그리고 Texture로 변환합니다:
inputtex = Screen('MakeTexture', win, inputimage);

% 여기에 대한 OpenGL 핸들을 가져옵니다:
texin = Screen('GetOpenGLTexture', win, inputtex);

% OpenGL 래퍼가 사용할 수 있도록 onscreen 창의 OpenGL 렌더링 컨텍스트를
% 설정합니다. 이 명령 이후의 모든 OpenGL 명령은 onscreen 창 'win'에
% 그려집니다:
Screen('BeginOpenGL', win);

% 사용
if glGetIntegerv(GL.MAX_COLOR_ATTACHMENTS_EXT)<2 || singlefbo==0
    singlefbo=0;
else
    singlefbo=1;
end;

% 프레임버퍼 객체(FBO)와 컬러 버퍼 Texture를 만듭니다:
if singlefbo==0
    % 하드웨어가 FBO당 컬러 첨부를 하나만 지원합니다. 핑퐁을 위해
    % FBO를 두 개 만들어야 합니다:
    [fbos(1), tex(1)]=moglCreateFBO(msize, msize);
    [fbos(2), tex(2)]=moglCreateFBO(msize, msize);
else
    % 컬러 첨부가 두 개인 FBO 하나를 사용합니다:
    [fbos(1), tex ]=moglCreateFBO(msize, msize, 2);
    % fbo(2)를 사용하지 않음을 알리기 위해 fbos(2) = 0으로 설정합니다.
    fbos(2)=0;
end;

% bias와 rescale 셰이더를 불러옵니다:
glslnormalizer = LoadGLSLProgramFromFiles('ScaleAndBiasShader');
prebias = glGetUniformLocation(glslnormalizer, 'prescaleoffset');
postbias = glGetUniformLocation(glslnormalizer, 'postscaleoffset');
scalefactor = glGetUniformLocation(glslnormalizer, 'scalefactor');

% 다음 blit 작업에 사용할 수 있도록 활성화합니다:
glUseProgram(glslnormalizer);

% bias를 적용하지 않도록 설정합니다:
glUniform1f(prebias, 0.0);
glUniform1f(postbias, 0.0);

% 0-1 범위 대신 일반적인 0-255 범위가 되도록 모든 휘도 값을
% 255로 곱합니다:
glUniform1f(scalefactor, 255.0);

% FBO 1, colorbuffer 1을 바인딩합니다:
moglChooseFBO(fbos(1), 1);

% 입력 이미지를 여기에 blit하며 0-1에서 0-255로 크기를 조정합니다:
moglBlitTexture(texin);

% 셰이더를 비활성화합니다:
glUseProgram(0);

% 다시 읽어 옵니다(RED 채널만 읽습니다. 회색조 이미지이므로 빨강, 초록,
% 파랑 채널의 내용이 같습니다. MATLAB 결과와 GPU 결과를 비교할 수 있는지
% 확인하기 위해 다시 읽어 옵니다:
inputimage = glReadPixels(0, 0, msize, msize, GL_RED, GL_FLOAT);

% FBO 바인딩을 풀고 일반 프레임버퍼로 되돌립니다:
moglChooseFBO(0);

% Texture 속성을 계산하기 위해 reduce 작업을 수행합니다:
[minv, maxv, meanv] = moglComputeMinMaxMeanOfTexture(moglGetTexForFBO(fbos(1), 1), fbos(1), fbos(2), 1);
glFinish;
tic;
for c=1:trials
    % 첫 번째 반복에서는 fbo-1이 그리기 대상으로 사용되지 않으므로
    % fbo(1)의 Texture를 입력 이미지로 사용합니다. 반복적인 reduce 작업을
    % 위해 fbo(1)과 fbo(2)를 핑퐁 버퍼로 제공합니다:
    [dminv, dmaxv, dmeanv] = moglComputeMinMaxMeanOfTexture(moglGetTexForFBO(fbos(1), 1), fbos(1), fbos(2), 1);
end;
durationgpu = toc / trials;

minc=min(min(inputimage));
maxc=max(max(inputimage));
meanc=mean(mean(inputimage));

tic;
minc=min(min(inputimage));
maxc=max(max(inputimage));
meanc=mean(mean(inputimage));
durationcpu = toc;

fprintf('Minimum   CPU = %f  , OpenGL = %f\n', minc, minv);
fprintf('Maximum   CPU = %f  , OpenGL = %f\n', maxc, maxv);
fprintf('Mean      CPU = %f  , OpenGL = %f\n', meanc, meanv);
fprintf('Time/pass CPU = %f ms, OpenGL = %f ms\n', durationcpu * 1000, durationgpu * 1000);

% FBO를 비활성화합니다:
moglChooseFBO(0);

% PTB 창으로의 OpenGL 렌더링을 마치고 OpenGL 오류를 확인합니다.
Screen('EndOpenGL', win);

% 간섭이 있는지 확인하기 위해 보이는 프레임버퍼에 무언가를 렌더링합니다...
glClearColor(1,1,0,0);
glClear(GL.COLOR_BUFFER_BIT);
glColor4f(1,0,0,1);
glBegin(GL.TRIANGLES)
glVertex2d(0,0);
glVertex2d(256,0);
glVertex2d(128,256);
glEnd;
% 다음 수직 귀선(VBL)에 렌더링된 영상을 표시합니다:
Screen('Flip', win);

Screen('BeginOpenGL', win);

% 이제 이미지를 FBO에 다시 그리되, 이번에는 [min ; max] 범위가
% [0 ; 1] 구간으로 매핑되도록 정규화합니다:

% FBO 1에 그립니다:
moglChooseFBO(fbos(1), 1);

% 다음 blit 작업을 위해 remap 셰이더를 활성화합니다:
glUseProgram(glslnormalizer);

minv = minv / 255;
maxv = maxv / 255;
sf = 1.0 / (maxv - minv);

% 적용할 bias를 설정합니다. 최솟값을 0으로 매핑합니다:
glUniform1f(prebias, -minv);
% 후단 스케일 bias는 없습니다:
glUniform1f(postbias, 0.0);
% 모든 값을 0.0 - 1.0 범위로 펼치는 스케일 계수입니다:
glUniform1f(scalefactor, sf);

% 입력 이미지를 여기에 blit하며 0.0 - 1.0 범위로 재매핑/정규화합니다:
moglBlitTexture(texin);

% 셰이더를 비활성화합니다:
glUseProgram(0);

% FBO에서 blit된 Texture를 다시 읽어 옵니다:
% 정규화된 0-1 엣지 맵을 보여 줍니다:
moglChooseFBO(fbos(1), 1);
img = glReadPixels(0, 0, msize, msize, GL_RGB, GL_FLOAT);

if singlefbo==0
    % FBO 두 개를 쓰는 경우:
    moglChooseFBO(fbos(2), 1);
else
    % FBO 하나에 컬러 버퍼 두 개를 쓰는 경우:
    moglChooseFBO(fbos(1), 2);
end;

img2 = glReadPixels(0, 0, msize, msize, GL_RGB, GL_FLOAT);

% FBO 바인딩을 풀고 일반 프레임버퍼로 되돌립니다:
moglChooseFBO(0);

% 모든 FBO를 삭제합니다:
for i=1:length(fbos)
    moglDeleteFBO(fbos(i));
end;

% OpenGL 렌더링을 종료합니다:
Screen('EndOpenGL', win);

% onscreen 창을 닫고 다른 모든 리소스를 해제합니다:
sca;

imshow(img);
figure
imshow(img2, [0 255]);
figure

imshow(inputimage, [0 255]);

% 잘 끝났습니다!
return
