function ARToolkitDemo(multiMarker)
% ARToolkit을 사용해 라이브 비디오 영상에서 3D 객체를 추적하고 시각화합니다.
%
% 사용법: ARToolkitDemo([multiMarker = 2])
%
% 비디오 데이터를 캡처하고 ARToolkit으로 마커의 강체 위치(rigid position)와
% 방향(orientation)을 검출·추적한 뒤, OpenGL로 비디오 위에 대응하는 3D 객체를
% 시각화하는 최소한의 데모입니다.
%
% ARToolkit은 Psychtoolbox를 GNU/Octave에서 실행할 때만 지원되며, Matlab에서는
% 지원되지 않습니다. 따라서 이 데모는 Matlab에서 동작하지 않습니다.
%
% 매개변수:
%
% multiMarker = 기본값인 2로 설정하면 단일 마커를 추적합니다. 1로 설정하면
% 단일 마커가 가려졌을 때(occlusion) 더 강건한 소위 멀티 마커(multi marker)
% 또는 복합 마커(composite marker)를 추적합니다. 3(=1+2)으로 설정하면 두 유형의
% 마커를 동시에 추적해야 하지만, 아직 잘 동작하지 않는 것 같습니다.
%

% History:
% 19.04.2009  mk  First prototype written.

% PTB-3에서 실행 중인가? 아마도...
AssertOpenGL;

if ~IsOctave
    error('Sorry, ARToolkit support (= the PsychCV mex file) is currently only available on GNU/Octave, not on Matlab.');
end

% 렌더링할 객체의 크기(밀리미터):
sizeMM = 80;

try
    % 이 간단한 데모에서는 싱크 테스트를 하지 않습니다:
    olsync = Screen('Preference', 'SkipSyncTests', 2);
    
    InitializeMatlabOpenGL;
    
    % 표시용 온스크린 창을 엽니다:
    screenid = max(Screen('Screens'));
    
    % 창 크기: 기본은 전체 화면입니다:
    roi = CenterRect([0 0 640 480], Screen('Rect',screenid));
    roi = [];
    
    % 거울처럼 보이는 좌우 반전 화면 때문에 시청자가 혼란스럽지 않도록
    % imaging pipeline으로 이미지를 수평 반전합니다:
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'AllViews', 'FlipHorizontal');
    win = PsychImaging('OpenWindow', screenid, 0, roi);

    imgFormat = [];
 
    grabber = Screen('OpenVideoCapture', win, 0, [0 0 640 480], 3);
    
    % 요청한 30 fps로 캡처를 시작합니다:
    Screen('StartVideoCapture', grabber, 30, 1);

    % 이미지 형식을 조회할 수 있는 텍스처 하나를 가져옵니다:
    tex = Screen('GetCapturedImage', win, grabber);
    [w, h] = Screen('WindowSize', tex)
    channels = Screen('PixelSize', tex) / 8
    
    % 조회 후 텍스처를 해제합니다:
    Screen('Close', tex);
    tex = [];

    % 추적기(tracker)의 디버그 상세 수준:
    PsychCV('Verbosity', 3);
    
    % ARToolkit 초기화: 카메라 캘리브레이션 데이터를 불러오고, 원본 비디오 입력
    % 이미지의 크기와 속성을 지정합니다:
    ardata = [ PsychtoolboxRoot 'PsychDemos/ARToolkitDemoData/' ];
    PsychCV('ARRenderSettings', [], [], 2000);
    
    [imgbuffer, projectionMatrix, debugimagebuffer] = PsychCV('ARInitialize', [ardata 'camera_para.dat'], w, h, channels, imgFormat);
    [templateMatchingInColor, imageProcessingFullSized, imageProcessingIdeal, trackingWithPCA] = PsychCV('ARTrackerSettings')

    % 기본값은 단일 마커입니다:
    if nargin < 1
        multiMarker = 2;
    end
    
    % (멀티)마커를 불러옵니다:
    % 마커 설정 파일 안의 일부 경로가 작업 디렉터리 기준의 상대 경로로
    % 코딩되어 있어서, 마커 디렉터리로 cd() 해야 합니다 :-(
    olddir = pwd;
    try
        marker = [];
                
        if bitand(multiMarker, 2)
            cd(ardata);
            marker(end+1) = PsychCV('ARLoadMarker', 'patt.hiro', 0);
            marker(end+1) = PsychCV('ARLoadMarker', 'patt.kanji', 0);
        end
        
        if bitand(multiMarker, 1)
            cd([ ardata 'multi/' ]);
            marker(end+1) = PsychCV('ARLoadMarker', 'marker.dat', 1);
        end        
    catch
    end
    cd(olddir);

    % 이 간단한 테스트용 OpenGL 3D 렌더링을 설정합니다:
    Screen('BeginOpenGL', win);

    % 조명과 깊이 테스트(depth-test)를 활성화합니다:
    glColor3f(1,1,0);
    glEnable(GL.LIGHTING);
    glEnable(GL.LIGHT0);
    glEnable(GL.DEPTH_TEST);

    % 투영 행렬(projection matrix)을 ARToolkit이 제공한 것으로 설정합니다:
    glMatrixMode(GL.PROJECTION);
    glLoadIdentity;
    glLoadMatrixd(projectionMatrix);
    
    % 모델뷰 행렬(modelview matrix)을 단위 행렬로 초기화합니다. 각 객체를 그릴 때마다
    % ARToolkit의 모델뷰 행렬로 덮어쓰고 다시 불러옵니다:
    glMatrixMode(GL.MODELVIEW);
    glLoadIdentity;

    % 광원 위치를 지정합니다:
    glLightfv(GL.LIGHT0,GL.POSITION,[ 1 2 3 0 ]);

    % 배경 clear color 등을 정의합니다:
    glClearColor(0,0,0,0);
    glClear;
    
    % OpenGL 3D 설정 완료:
    Screen('EndOpenGL', win);
        
    % 세그멘테이션 gain을 평균 이미지 밝기의 50%로 초기화합니다:
    gain = 0.5;
    SetMouse(gain * Screen('WindowSize', win)/2, 100);
    
    count = 0;
    t=GetSecs;
    KbReleaseWait;

    % 키를 누를 때까지 추적 및 시각화 루프를 실행합니다:
    while ~KbCheck 
        % 마우스의 가로 위치로부터 이미지 세그멘테이션 gain을 갱신합니다:
        gain = 2 * GetMouse / Screen('WindowSize', win);
        
        % 다음으로 캡처된 이미지를 가져옵니다. 'waitforImage=2'는 새 이미지를
        % 기다리지만 텍스처 생성을 비활성화하므로, 'dummy'는 실제로 빈 핸들입니다.
        % 'specialMode'=4 플래그는 비디오 데이터를 'imgbuffer'가 가리키는
        % PsychCV() 메모리 버퍼에 넣으라고 요청합니다. 'imgIntensity'는 평균 이미지
        % 밝기를 반환하며, 적응형 이미지 세그멘테이션 임계값을 계산하는 데 유용합니다:
        [dummy pts nrdropped imgIntensity] = Screen('GetCapturedImage', win, grabber, 2, [], 4, imgbuffer);
                
        % 이미지 세그멘테이션을 위한 동적 임계값을 정의합니다:
        thresh = max(min(imgIntensity * gain, 254), 1);

        %tic;
        
        % ARToolkit 처리:
        detectedMarkers = PsychCV('ARDetectMarkers', [], thresh);

        %cpudur = toc * 1000
        
        % PsychCV('ARRenderImage'); 로도 같은 일을 할 수 있습니다!
        % 단점은 그러면 이미지 렌더링을 직접 제어할 수 없다는 것이고,
        % 장점은 AR이 텍스처 형식 등을 알아서 처리해 준다는 것입니다.
        %
        % imgbuffer에서 이미지를 가져와 표시합니다: 이미지 버퍼 내용이
        % 거꾸로(upside down) 되어 있다고 표시하고, OS/X에서 색상이 제대로 나오도록
        % 저수준 텍스처 데이터 인코딩을 제공합니다:
        %         tex = Screen('SetOpenGLTextureFromMemPointer', win, tex, debugimagebuffer, w, h, channels, 1, [], GL.RGBA8, GL.BGRA, GL.UNSIGNED_INT_8_8_8_8);
        %         Screen('DrawTexture', win, tex);
        
        
        % 검출된 객체를 3D 모드로 시각화합니다:
        Screen('BeginOpenGL', win);

        % 올바른 가림(occlusion) 처리를 위해 z-buffer를 지웁니다:
        glClear(GL.DEPTH_BUFFER_BIT);
         
        % 현재 비디오 이미지를 배경으로 렌더링합니다:
        PsychCV('ARRenderImage');
        
        % 각 후보 마커에 대해...
        for i=1:length(detectedMarkers)
            % i번째 후보가 신뢰성 있게 검출되었는가?
            merr = detectedMarkers(i).MatchError;

            if merr < realmax
                % 예: i번째 패턴에 대응하는 3D 객체를 그립니다:
                mpos = detectedMarkers(i).ModelViewMatrix(1:3, 4);
                
                statusTxt = sprintf('POS X = %04f  Y = %04f  Z = %04f', mpos(1), mpos(2), mpos(3));
                DrawFormattedText(win, statusTxt, 'center', 0, [255 0 0], [], 1);
                
                % 4x4 변환 행렬로 강체 위치와 방향을 설정합니다:
                glLoadMatrixd(detectedMarkers(i).ModelViewMatrix);

                % markerId에 따라 그릴 객체를 바꿉니다:
                switch detectedMarkers(i).Id
                    case marker(1),
                        glutSolidTeapot(sizeMM);
                    case marker(2),
                        glutSolidCube(sizeMM);
                    case marker(2),
                        glutSolidSphere(sizeMM, 50, 50);
                end;                
            end
        end
        
        % 객체 그리기 완료:
        Screen('EndOpenGL', win);

        % 다음 수직 동기화(retrace)에서 갱신된 이미지를 표시합니다:
        Screen('Flip', win, 0, 0, 1);
        
        % 다음 추적 루프 반복...
        count = count + 1;
    end;
    
    telapsed = GetSecs - t;
    
    % 캡처를 중지하고 엔진과 온스크린 창을 닫습니다:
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
