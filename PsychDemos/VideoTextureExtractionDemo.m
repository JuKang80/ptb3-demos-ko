function VideoTextureExtractionDemo(lightson, objtype, multiMarker)
% ARToolkit을 사용해 라이브 비디오 영상 속 3D 객체를 추적하고 시각화합니다.
%
% 사용법: ARToolkitDemo([lightson = 0][, objtype = 3][, multiMarker = 2])
%
% 비디오 데이터를 캡처하고 ARToolkit으로 마커의 강체 위치(rigid position)와
% 방향(orientation)을 검출·추적한 다음, OpenGL을 통해 비디오 위에 대응하는
% 3D 객체를 시각화하는 최소한의 데모입니다.
%
% 매개변수:
%
% multiMarker = 2(기본값)로 설정하면 단일 마커를 추적합니다. 1로 설정하면
% 단일 마커가 가려졌을 때(occlusion) 더 강건한 이른바 멀티 마커(multi marker)
% 또는 복합 마커(composite marker)를 추적합니다. 3(=1+2)으로 설정하면 두 유형의
% 마커를 동시에 추적해야 하지만, 아직 잘 동작하지 않는 것 같습니다.
%

% History:
% 19.04.2009  mk  First prototype written.

global GL;
global sizeMM;

% PTB-3에서 실행 중인가? 아마도...
AssertOpenGL;

% 렌더링할 객체의 크기(밀리미터):
sizeMM = 40; %#ok<NASGU>

if nargin < 1
    lightson = [];
end

if isempty(lightson)
    lightson = 0;
end

if nargin < 2
    objtype = [];
end

if isempty(objtype)
    objtype = 3;
end

try
    % 이 간단한 데모에서는 싱크 테스트를 하지 않습니다:
    olsync = Screen('Preference', 'SkipSyncTests', 2);
    
    InitializeMatlabOpenGL;
    
    % 표시용 온스크린 창을 엽니다:
    screenid = max(Screen('Screens'));
    
    % 창 크기: 기본은 전체 화면입니다:
    if objtype ~= 3
        roi = CenterRect(1.5 * [0 0 640 480], Screen('Rect',screenid));
    else
        roi = [];
    end
    
    % 거울처럼 보이는 화면 때문에 시청자가 혼란스럽지 않도록
    % imaging pipeline으로 이미지를 수평 반전합니다:
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'UseFastOffscreenWindows');
    PsychImaging('AddTask', 'AllViews', 'FlipHorizontal');
    win = PsychImaging('OpenWindow', screenid, 0, roi);

    % 비디오 캡처 장치를 엽니다: 지금은 호환성 문제를 단순화하기 위해
    % 엔진 2(ARVideo 엔진)를 사용합니다...
    imgFormat = [];
    engineId = 0;
    
    switch engineId
        case 2,
            grabber = Screen('OpenVideoCapture', win, 0, [], 5, [], [], [], [], engineId);
        case 0,
            devid = PsychGetCamIdForSpec('Eye');
            grabber = Screen('OpenVideoCapture', win, devid, [], 1, [], [], [], [], engineId);
%            imgFormat = 4;
        case 1,
            grabber = Screen('OpenVideoCapture', win, 0, [0 0 640 480], [], [], [], [], [], engineId);
        otherwise
            error('Unknown video capture engineId');
    end
    
    % 요청한 30 fps로 캡처를 시작합니다:
    Screen('StartVideoCapture', grabber, 30, 1);

    % 이미지 형식을 조회할 수 있는 텍스처 하나를 가져옵니다:
    tex = Screen('GetCapturedImage', win, grabber);
    [w, h] = Screen('WindowSize', tex) %#ok<NOPRT>
    channels = Screen('PixelSize', tex) / 8 %#ok<NOPRT>
    
    % 조회 후 텍스처를 해제합니다:
    Screen('Close', tex);
    tex = []; %#ok<NASGU>
    
    % 추적기(tracker)의 디버그 상세 수준:
    PsychCV('Verbosity', 3);
    
    % ARToolkit 초기화: 카메라 캘리브레이션 데이터를 불러오고, 원본 비디오 입력
    % 이미지의 크기와 속성을 지정합니다:
    ardata = [ PsychtoolboxRoot 'PsychDemos/ARToolkitDemoData/' ];
    PsychCV('ARRenderSettings', [], [], 2000);
    
    % OS/X에서:
    %
    % imgFormat == 4은 Quicktime 0, 4채널 또는 ARVideo 0, 4채널용입니다.
    % imgFormat == [] 또는 7은 ARVideo 5채널(4채널 swizzled)용입니다.
    % imgFormat == [] 또는 1은 Quicktime 또는 ARVideo 3채널용입니다.
    % imgFormat == [] 또는 6은 Quicktime 1, 2채널용입니다.
    % imgFormat == []은 Firewire 0, 1, 2, 3, 4채널용입니다.
    [imgbuffer, projectionMatrix, debugimagebuffer] = PsychCV('ARInitialize', [ardata 'camera_para.dat'], w, h, channels, imgFormat); %#ok<NASGU>
    
    % [templateMatchingInColor, imageProcessingFullSized, imageProcessingIdeal, trackingWithPCA] = PsychCV('ARTrackerSettings') % ARToolkit 추적기 설정을 조회합니다(주석 처리됨)

    % 기본값은 단일 마커입니다:
    if nargin < 3
        multiMarker = 2;
    end
    
    % (멀티)마커를 로드합니다:
    % 마커 설정 파일 안의 일부 경로가 작업 디렉터리 기준의 상대 경로로
    % 코딩되어 있어서 마커 디렉터리로 cd()를 해야 합니다 :-(
    olddir = pwd;
    try
        marker = [];
                
        if bitand(multiMarker, 2)
            cd(ardata);
%            marker(end+1) = PsychCV('ARLoadMarker', 'patt.sample2', 0, 40);
%            marker(end+1) = PsychCV('ARLoadMarker', 'patt.hiro', 0);
            marker(end+1) = PsychCV('ARLoadMarker', 'patt.kanji', 0, 40);
        end
        
        if bitand(multiMarker, 1)
            cd([ ardata 'multi/' ]);
            marker(end+1) = PsychCV('ARLoadMarker', 'marker.dat', 1); %#ok<NASGU>
        end        
    catch
    end
    cd(olddir);

    if objtype == 3
        % 거울 반사를 위한 3D 고밀도 OpenGL 머리 모델을 설정합니다 -- 우리의 "Avatar":
        MFHeadmodel('Initialize', win);

        % 머리 렌더링에 조명 모델을 활성화합니다:
        MFHeadmodel('SetLighting', 0);

        % OBJ 파일을 불러오고 모프(morph) 및 렌더 엔진을 초기화합니다:
        CGHeadModelFile = 'CGHeadModels/TwentySevenCGKeyExpressions/TwentySevenCGKeyExpressions.mat';
        ExpressionsCount = MFHeadmodel('LoadModels', sprintf('%s%s', MFData, CGHeadModelFile)); %#ok<NASGU>
        
        % 이 프레임의 비강체(nonrigid) 표정 모프를 계산합니다:
        morphWeights = 1;
        MFHeadmodel('MorphHead', morphWeights);
        
        texprops = MFHeadmodel('GetModelTextureProperties') %#ok<NOPRT>
        texResolution = texprops.texResolution;
        texSize = max(texResolution);
        texCoordMin = texprops.texCoordMin;
        texCoordMax = texprops.texCoordMax;
        texSize = 512;
        texScale = texSize / max(texResolution);
        texCoordMin = [0, 0];
        texCoordMax = [texSize, texSize];
        texResolution = [texSize, texSize];
        
    else
        texSize = 512;
        texCoordMin = [0, 0];
        texCoordMax = [texSize, texSize];
        texResolution = [texSize, texSize];
    end
    
    % zThreshold는 객체의 깊이 범위에 맞게 조정해야 할 수 있습니다:
    zThreshold = 0.000001;
    callbackEvalString = 'glCallList(gld);';
    
    context = moglExtractTexture('CreateContext', win, [0 0 w h], texCoordMin, texCoordMax, texResolution, zThreshold);
    context = moglExtractTexture('SetRenderCallback', context, callbackEvalString);
    
    % 간단한 테스트용 OpenGL 3D 렌더링을 설정합니다:
    Screen('BeginOpenGL', win);

    % 조명과 깊이 테스트(depth-test)를 활성화합니다:
    glColor3f(1,1,1);
    if lightson
        glEnable(GL.LIGHTING);
    end
    glEnable(GL.LIGHT0);
    glEnable(GL.DEPTH_TEST);

    % 투영 행렬을 ARToolkit이 제공한 것으로 설정합니다:
    glMatrixMode(GL.PROJECTION);
    glLoadIdentity;
    glLoadMatrixd(projectionMatrix);
    
    % 모델뷰 행렬을 단위 행렬로 초기화합니다: 이후 각 객체 그리기 작업마다
    % ARToolkit의 모델뷰 행렬로 덮어쓰고 다시 로드됩니다:
    glMatrixMode(GL.MODELVIEW);
    glLoadIdentity;

    % 광원 위치를 지정합니다:
    glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

    % 배경 지우기 색(clear color) 등을 정의합니다:
    glClearColor(0,0,0,0);
    glClear;

    % 알파 블렌딩(alpha blending)이 "꺼져 있는 것"이 절대적으로 중요합니다!
    glDisable(GL.BLEND);

    % 정적 텍스처 추출 3D 객체로 표시 목록(display list)을 만듭니다:
    gld = glGenLists(1);
    glNewList(gld, GL.COMPILE);
    texmin = 0.00;
    texmax = 1.00;
    glPushMatrix;

    switch(objtype)
        case 1,
            glTranslated(-sizeMM/2, -sizeMM/2, 0);
            glTranslated(0, -sizeMM, 0);
            glBegin(GL.QUADS);
            glTexCoord2f(texmin, texmin);
            glVertex2f(0.0, 0.0);
            glTexCoord2f(texmin, texmax);
            glVertex2f(0.0, 1.0 * sizeMM);
            glTexCoord2f(texmax, texmax);
            glVertex2f(1.0 * sizeMM, 1.0 * sizeMM);
            glTexCoord2f(texmax, texmin);
            glVertex2f(1.0 * sizeMM, 0.0);
            glEnd;

        case 2,
            glTranslated(-sizeMM/2, -sizeMM/2, 0);
            mysphere = gluNewQuadric;
            gluQuadricTexture(mysphere, GL.TRUE);
            glMatrixMode(GL.TEXTURE);
            glPushMatrix;
            glLoadIdentity;
            glScaled(texSize, texSize, 1);
            gluSphere(mysphere, sizeMM, 100, 100);
            glPopMatrix;
            glMatrixMode(GL.MODELVIEW);
            gluDeleteQuadric(mysphere);

        case 3,
            glTranslated(0, 1*sizeMM, 0);
            glRotated(180, 0, 0, 1);
            glMatrixMode(GL.TEXTURE);
            glPushMatrix;
            glLoadIdentity;
            glScaled(texScale, texScale, 1);
            moglmorpher('render');
            glPopMatrix;
            glMatrixMode(GL.MODELVIEW);
    end

    glPopMatrix;
    glEndList;

    % OpenGL 3D 설정 완료:
    Screen('EndOpenGL', win);
    
    % 머리 렌더러를 종료합니다: 위에서 편리하게 GL display list에 저장해 둔
    % 정적 "중립 표정" 모양 하나만 필요하므로, 이제 MFHeadmodel 리소스를
    % 여기서 바로 해제할 수 있습니다 :-)
    MFHeadmodel('Shutdown');
    
    % 분할 gain을 평균 이미지 강도의 50%로 초기화합니다:
    gain = 0.5;
    SetMouse(gain * Screen('WindowSize', win)/2, 100);
    
    count = 0;
    t=GetSecs;
    KbReleaseWait;

    inImage = [];
    texBuffer = [];
    doExtract = 0;
    buttons = [0 0 0];
    
    % 키를 누를 때까지 추적 및 시각화 루프를 실행합니다:
    
    while ~buttons(2) 
        % 수평 마우스 위치로부터 이미지 분할 gain을 갱신합니다:
        [xm, ym, buttons] = GetMouse;
        gain = 2 * xm / Screen('WindowSize', win);
        
        if xm == 0 && ym == 0
            break;
        end
        
        if buttons(1) && ~oldbuttons
            doExtract = 1 - doExtract;
        end

        oldbuttons = buttons(1);
        
        % 다음 캡처 이미지를 가져옵니다. 'waitforImage=2'는 새 이미지를 기다리지만
        % 텍스처 생성을 비활성화하므로 'dummy'는 실제로 빈 핸들입니다.
        % 'specialMode'=4 플래그는 비디오 데이터를 'imgbuffer'가 참조하는
        % PsychCV() 메모리 버퍼에 넣도록 요청합니다. 'imgIntensity'는 평균 이미지
        % 강도를 반환하며, 적응형 이미지 분할 임계값을 계산할 때 유용합니다:
        [inImage pts nrdropped imgIntensity] = Screen('GetCapturedImage', win, grabber, 1, inImage, 4, imgbuffer);
                
        % 이미지 분할을 위한 동적 임계값을 정의합니다:
        thresh = max(min(imgIntensity * gain, 254), 1);

        % ARToolkit 처리:
        detectedMarkers = PsychCV('ARDetectMarkers', [], thresh);
        
        % 검출된 객체를 3D 모드로 시각화합니다:
        Screen('BeginOpenGL', win);

        % 올바른 가림(occlusion) 처리를 위해 z-buffer를 지웁니다:
        glClear(GL.DEPTH_BUFFER_BIT);
         
        % 현재 비디오 이미지를 배경으로 렌더링합니다:
        PsychCV('ARRenderImage');
        
        % 각 후보 마커에 대해...
        for i=1:length(detectedMarkers)
            % i번째 후보가 신뢰성 있게 검출되었나요?
            merr = detectedMarkers(i).MatchError;

            if merr < realmax
                % 예: i번째 패턴에 대응하는 3D 객체를 그립니다:
                mpos = detectedMarkers(i).ModelViewMatrix(1:3, 4);

                statusTxt = sprintf('POS X = %04f  Y = %04f  Z = %04f', mpos(1), mpos(2), mpos(3));
                DrawFormattedText(win, statusTxt, 'center', 0, [255 0 0], [], 1);

                % 4x4 변환 행렬로 강체 위치와 방향을 설정합니다:
                glLoadMatrixd(detectedMarkers(i).ModelViewMatrix);

                if doExtract                    
                    % 입력 비디오 이미지에서 텍스처 추출 패스를 수행합니다:
                    [texBuffer, texId, texTarget] = moglExtractTexture('Extract', context, inImage, 0);
                else
                    % 일반 렌더 패스를 수행합니다:
                    if isempty(texBuffer)
                        glCallList(gld);
                    end
                end
                
                % 다시 렌더링합니다:
                if ~isempty(texBuffer)
                    if objtype ~= 3
                        glTranslatef(2.2*sizeMM, 0, 0);
                    end
                    glEnable(texTarget);
                    glBindTexture(texTarget, texId);
                    glCallList(gld);
                    glBindTexture(texTarget, 0);
                    glDisable(texTarget);
                end                
            end
        end
        
        % 객체 작업 완료:
        Screen('EndOpenGL', win);

        if doExtract && ~isempty(texBuffer)
            % 추출된 텍스처를 그립니다:
%            Screen('DrawTexture', win, texBuffer);
        end

%         if ~isempty(texBuffer)
%             % 이전에 추출한 텍스처를 닫습니다:
%             Screen('Close', texBuffer);
%             texBuffer = [];
%         end

        % 다음 retrace에서 갱신된 이미지를 표시합니다:
        Screen('Flip', win, 0, 0, 1);
        
        % 다음 추적 루프 반복...
        count = count + 1;
    end;
    
    telapsed = GetSecs - t;
    
    moglExtractTexture('DestroyContext', context);
    
    % 머리 렌더러를 종료합니다:
    MFHeadmodel('Shutdown');
    
    % 캡처를 멈추고 엔진과 온스크린 창을 닫습니다:
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    sca;

    % 추적기를 종료합니다:
    PsychCV('ARShutdown');

    % 통계...
    avgfps = count / telapsed %#ok<NOPRT,NASGU>
catch
   sca;
   PsychCV('ARShutdown');
end;

% 싱크 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', olsync);

return
end

function MCalib = computeRigidXForm(MTarget, MHandle) 
    TTarget = MTarget(1:3, 4);
    RTarget = MTarget(1:3, 1:3);
    
    % Tinverse는 추적 대상(target)의 이동 벡터 T를 부호 반전(역변환)한 4x4
    % 이동 행렬입니다:
    Tinverse = diag([1 1 1 1]);
    Tinverse(1:3, 4) = -TTarget;

    % Rinverse는 추적 대상의 회전 행렬 RTarget의 전치(==역행렬)를 4x4
    % 행렬로 확장한 것입니다:
    Rinverse = diag([1 1 1 1]);
    Rinverse(1:3, 1:3) = transpose(RTarget);

    % 최종 역변환을 만듭니다:
    MTargetInverse = Rinverse * Tinverse;
    
    % 결합된 순방향 변환을 만듭니다:
    MCalib = MTargetInverse * MHandle;

    return;
end
