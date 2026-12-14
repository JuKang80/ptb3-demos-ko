function VideoRecordingDemo(moviename, codec, withsound, showit, windowed, deviceId)
% VideoRecordingDemo(moviename [, codec=0][, withsound=1][, showit=1][, windowed=1][, deviceId=0])
%
% 간단한 비디오 캡처와 동영상 파일 녹화를 시연합니다.
%
% 모든 시스템에서 GStreamer를 지원하며, Linux와 OSX에서는 DC1394 엔진도
% 지원합니다.
%
% 이 데모의 소스 코드를 주의 깊게 살펴보세요! MacOSX와 MS-Windows는 코덱과
% 매개변수를 제대로 선택하지 않으면 안정적으로 동작하지 않는(솔직히 말해
% 아예 동작하지 않는) 경우가 많아 특별한 처리가 필요합니다.
%
% 이 데모는 비디오 캡처 엔진을 시작해 기본 비디오 소스에서 비디오를,
% 그리고 (선택적으로) 기본 오디오 소스에서 소리를 녹음합니다. 선택한 'codec'으로
% 비디오+오디오 데이터를 인코딩해 'moviename' 동영상 파일에 기록합니다.
% 선택적으로 녹화 중인 비디오를 화면에 미리 보여 줍니다(안정적인 녹음을 위해
% 시스템 부하를 낮게 유지하려면 보통 훨씬 낮은 프레임레이트로 표시됩니다).
% 키보드에서 아무 키나 누르면 녹음이 끝납니다.
%
% 인수와 그 의미:
%
% 'moviename' 출력 동영상 파일의 이름입니다. 녹음 시작 시점에 파일이
% 존재하지 않아야 하며, 존재하면 덮어씁니다.
%
% 'codec' 사용할 비디오 코덱의 종류를 지정합니다. 기본값은 "시스템 기본값"입니다.
% 어떤 코덱은 매우 빨라서(즉, 높은 프레임레이트와 낮은 시스템 부하) 유용하고,
% 어떤 코덱은 높은 압축률(즉, 좋은 품질의 작은 동영상 파일)을 제공합니다.
% 보통 인코딩 속도, 품질, 압축률 사이에 절충이 필요하므로, 용도에 맞는
% 코덱을 찾으려면 여러 가지를 직접 시험해 봐야 합니다. 일부 코덱은 특정
% 프레임레이트나 특정 이미지 크기에서만 동작합니다.
%
% GStreamer에서 지원되는 코덱과 설정은 코드에서 확인할 수 있으며
% 'help VideoRecording'에 설명되어 있습니다.
%
% 경험상 MPEG-4나 H264 코덱이 품질, 압축률, 속도, CPU 부하 사이에서 좋은
% 절충안을 제공하는 것 같습니다. 이 코덱들은 640x480 픽셀 해상도, 초당 30프레임으로
% 프레임 손실 없는 사운드와 비디오를 안정적으로 녹화할 수 있습니다.
%
% H.264는 품질과 압축률이 더 좋지만 MacBookPro를 거의 포화시킬 수 있어서,
% 30 fps로 안정적으로 녹화하기가 어렵거나 더 강력한 기기가 필요할 수 있습니다.
%
% 다른 코덱 중 일부는 최고의 이미지 품질과 가장 낮은 CPU 부하를 제공하지만
% 파일이 매우 커집니다. 예를 들어 PAL 및 NTSC 비디오 캡처용 DVxxx 코덱
% 전부와 컴포넌트 비디오 코덱이 그렇습니다.
%
% 'withsound' 0이 아니면 소리도 함께 녹음합니다. 기본값은 녹음입니다.
%
% 'showit' 0이 아니면 녹화 중에 비디오를 화면에 표시합니다(기본값: 표시).
% 녹화 중 비디오를 표시하지 않으면 시스템 부하가 크게 줄어들므로, 저사양
% 기기에서 끊김 없는 녹화를 유지하는 데 도움이 될 수 있습니다.
%
% 'windowed' 0이 아니면 캡처한 비디오를 전체 화면 대신 화면 왼쪽 위 구석에
% 위치한 창에 표시합니다. 기본값은 창 모드 표시입니다.
%
% 'deviceId' 비디오 캡처 장치의 선택적 deviceIndex입니다. 기본 비디오 캡처
% 장치의 경우 기본값은 0입니다.
%
% Linux 팁: 비표준 비디오 형식으로만 영상을 전달하는 특이한 카메라를
% 사용하는데 Psychtoolbox가 이를 자동으로 처리하지 못하고 "source crop failed"나
% "negotiation error" 같은 GStreamer 오류로 중단된다면, "clear all"이나 새로
% 시작한 뒤 다음 명령을 추가해 문제를 우회할 수 있습니다:
% setenv('GST_V4L2_USE_LIBV4L2','1');
% 이 명령은 GStreamer나 Psychtoolbox가 아직 자동으로 처리하지 못하는 일부
% 비디오 형식을 변환해 주는 보조 라이브러리를 사용하게 합니다. 어쨌든
% 문제가 발생하면 Psychtoolbox 사용자 포럼에 보고해 주세요. 그래야 향후
% Psychtoolbox 버전에 해당 카메라 모델의 자동 처리가 추가될 수 있습니다.
%
% Microsoft Surface Pro 6 태블릿 및 유사 기기 팁: 내장 카메라는
% Screen('OpenVideoCapture')에서 'pixeldepth' 매개변수를 YUV-I420 인코딩용
% 값 6으로 명시적으로 지정해야만 동작합니다. 2020년 12월 기준 Windows-10
% (20H2)에서 내장 카메라의 특이한 동작으로 보입니다.
%

% History:
% 11.2.2007   Written (MK).
%  5.6.2011   Updated for GStreamer support on Linux and Windows (MK).
%  3.9.2012   Updated to handle both legacy Quicktime and modern GStreamer (MK).
% 19.11.2013  Drop Quicktime support, add dc1394 support, update help text (MK).
% 29.12.2013  Make less broken on OSX and Windows (MK).
% 26.08.2014  Adapt to new GStreamer-1 based engine (MK).
% 02.12.2021  Change codec for macOS 10.15 to avenc_h263p, default H264 hangs (MK).
% 22.08.2024  Remove Windows special path. Cleanups (MK).

% PTB-3에서 실행 중인지 확인하고, 아니면 중단합니다:
AssertOpenGL;

% KbCheck로는 ESCape 키 입력만 보고하게 합니다:
KbName('UnifyKeyNames');
RestrictKeysForKbCheck(KbName('ESCAPE'));

% 보조 디스플레이가 있으면 그곳에 창을 엽니다:
screen=max(Screen('Screens'));

if nargin < 1
    error('You must provide a output movie name as first argument!');
end
fprintf('Recording to movie file %s ...\n', moviename);

if exist(moviename, 'file')
    delete(moviename);
    warning('Moviefile %s existed already! Will overwrite it...', moviename); %#ok<WNTAG>
end

% 코덱이 지정되지 않았으면 기본값을 할당합니다:
if nargin < 2
    codec = [];
end

if nargin < 3 || isempty(withsound)
    withsound = 2;
end

if withsound > 0
    % 값이 '2'라는 것은(즉 2번째 비트가 설정됨) 사운드 녹음을 활성화한다는 뜻입니다.
    withsound = 2;
else
    withsound = 0;
end

% 사용자가 코덱을 지정하지 않았으면 다음 중 하나를 선택합니다:
if isempty(codec)
    % 다음은 아직 동작하지 않습니다:
    %codec = ':CodecType=huffyuv'  % Huffmann encoded YUV + MPEG-4 audio: FAIL!
    %codec = ':CodecType=avenc_h263p'  % H263 video + MPEG-4 audio: FAIL!
    %codec = ':CodecType=yuvraw' % Raw YUV + MPEG-4 audio: FAIL!
    %codec = ':CodecType=xvidenc Keyframe=60 Videobitrate=8192 'Missing!
    
    % 다음은 너무 느려서 실시간 녹음에는 사실상 쓸모가 없습니다:
    %codec = ':CodecType=theoraenc'% Theoravideo + Ogg vorbis audio: Gut @ 320 x 240
    %codec = ':CodecType=vp8enc_webm'   % VP-8/WebM  + Ogg vorbis audio: Ok @ 320 x 240, miserabel higher.
    %codec = ':CodecType=vp8enc_matroska'   % VP-8/Matroska  + Ogg vorbis audio: Gut @ 320 x 240
    
    % 괜찮은 것들...
    %codec = ':CodecType=avenc_mpeg4' % % MPEG-4 video + audio: Ok @ 640 x 480.
    %codec = ':CodecType=x264enc Keyframe=1 Videobitrate=8192 AudioCodec=alawenc ::: AudioSource=pulsesrc ::: Muxer=qtmux'  % H264 video + MPEG-4 audio: Tut seshr gut @ 640 x 480
    %codec = ':CodecType=VideoCodec=x264enc speed-preset=1 noise-reduction=100000 ::: AudioCodec=faac ::: Muxer=avimux'
    %codec = ':CodecSettings=Keyframe=60 Videobitrate=8192 '
    
    if IsLinux
        % Linux에서는 모든 것이 "그냥 잘 동작(tm)"합니다: 자동 선택 기본 코덱을 할당합니다:
        codec = ':CodecType=DEFAULTencoder';
    end
    
    if IsOSX
        % macOS 10.15.7 + GStreamer 1.18. 기본 H264 코덱은 멈춤이나 녹화 실패를
        % 일으킵니다. 하지만 H263p는 오디오와 함께도 동작합니다:
        codec = ':CodecType=avenc_h263p';
    end
    
    if IsWin
        % Windows: H264 인코더는 기기에 과부하를 주지 않으면 대개 기본적으로
        % 동작하지 않습니다. 대신 theora 인코더를 선택합니다. 이 인코더가 더
        % 순하고 최신 기기에서 충분히 빠른 것 같습니다.
        % 또한 제 테스트 기기에서는 최소한 오디오 소스를 명시적으로 지정해야
        % 했습니다. Windows-7 PC에서는 autoaudiosrc가 어떤 음원도 찾지
        % 못했거든요 :-(
        if withsound
            codec = ':CodecType=DEFAULTencoder ::: AudioSource=directsoundsrc';
        else
            codec = ':CodecType=DEFAULTencoder';
        end
    end
else
    % 사용자가 선택한 특정 코덱을 할당합니다:
    codec = [':CodecType=' codec];
end

fprintf('Using codec: %s\n', codec);

if nargin < 4
    showit = 1;
end

if showit > 0
    % 새 이미지를 기다릴 때 블로킹 대기를 합니다:
    waitforimage = 1;
else
    % 캡처 엔진에 처리 시간만 주고, 데이터가 반환될 것을 기대하지 않으며
    % 프레임도 기다리지 않습니다:
    waitforimage = 4;
    
    % 'withsound'의 3번째 비트를 설정하면(= 4를 더하면) 순수 디스크 녹음에
    % 필요 없는 일부 내부 처리가 꺼집니다. 이렇게 하면 프로세서 부하를 크게
    % 절약할 수 있어 저사양 하드웨어에서 녹음이 더 안정적이 됩니다.
    % 5번째 비트(비트 4), 즉 +16을 더하면 녹음을 별도의 처리 스레드로
    % 넘깁니다. 그러면 순수 녹음이 완전히 자동으로 이루어지고 멀티코어
    % 프로세서 기기를 더 잘 활용합니다.
    withsound = withsound + 4 + 16;
end

% 동영상 녹화 시간(GetSecs() 시간이 아닌) 기준 타임스탬프를 항상 요청합니다:
withsound = withsound + 64;

if nargin < 5
    windowed = [];
end

if isempty(windowed)
    windowed = 1;
end

if nargin < 6
    deviceId = [];
end

try
    if windowed > 0
        % 화면 왼쪽 위 구석에 창을 엽니다. OS/X의 창 모드에서 가끔
        % 비디오 동기화 문제가 생기므로, 이 데모에서는 정확한 시각적
        % 자극 시작 시점(onset)이 필요 없기도 하니 PTB에 동기화 문제가
        % 있어도 계속 진행하도록 요청합니다:
        oldsynclevel = Screen('Preference', 'SkipSyncTests', 1);
        
        % 'screen'의 왼쪽 위 구석에 검은 배경색으로 800x600 픽셀 창을 엽니다:
        win=Screen('OpenWindow', screen, 0, [0 0 800 600]);
    else
        % 'screen'에 검은 배경색으로 전체 화면 창을 엽니다:
        oldsynclevel = Screen('Preference', 'SkipSyncTests');
        win=Screen('OpenWindow', screen, 0);
    end
    
    % 빈 화면으로 첫 Flip을 수행합니다:
    Screen('Flip',win);
    
    % 안내 텍스트의 글자 크기를 설정합니다. 24픽셀은 Linux에서도 괜찮습니다.
    Screen('TextSize', win, 24);
    
    % 비디오 + 오디오를 캡처해 디스크에 녹음합니다: 'deviceId'는 캡처 장치입니다.
    % 특수 플래그는 'withsound'에, 녹음용 코덱 설정은 'codec'에 지정합니다.
    % 나머지는 자동 감지 기본값 그대로 둡니다:
    grabber = Screen('OpenVideoCapture', win, deviceId, [], [], [], [], codec, withsound);

    % 아래 캡처 시작과 'OpenVideoCapture' 사이에 약간 기다립니다.
    % 엔진이 가동할 시간을 조금 주어 Octave/Matlab 시작 후 첫 반복에서
    % 녹음이 끊기는 것을 줄이는 데 도움이 됩니다.
    % 이후 반복 녹음에서는 이 과정이 더 이상 필요 없습니다:
    WaitSecs('YieldSecs', 2);
    
    for nreps = 1:1
        KbReleaseWait;
        
        % 녹화할 동영상 파일의 이름을 선택합니다:
        mname = sprintf('SetNewMoviename=%s_%i.mov', moviename, nreps);
        Screen('SetVideoCaptureParameter', grabber, mname);
        
        % 캡처를 시작하고 30 fps를 요청합니다. 지원되지 않으면 캡처 하드웨어가
        % 지원하는 가장 빠른 프레임레이트로 대체할 것입니다(아마도).
        % 일부 하드웨어는 프레임레이트 매개변수를 무시합니다. 특히 최신 Intel
        % Macintosh 컴퓨터의 내장 iSight 카메라는 어떤 프레임레이트 설정도
        % 완전히 무시하는 것 같습니다. 조명 조건에 따라 스스로 프레임레이트를
        % 고릅니다. 밝은 장면에서는 30 fps로 돌고, 조명이 어두우면 15 fps로,
        % 그다음 7.5 fps로 낮춥니다.
        Screen('StartVideoCapture', grabber, realmax, 1)
        
        oldtex = 0;
        oldpts = 0;
        count = 0;
        t=GetSecs;
        
        % 키 입력이 있을 때까지 실행합니다:
        while ~KbCheck
            % 다음 이미지를 블로킹으로 기다립니다. waitforimage == 1이면 이를
            % Texture로 반환하고, waitforimage == 4이면 반환하지 않습니다(미리 보기
            % 없음, 하지만 더 빠름). oldtex에는 이전에 가져온 Texture의 핸들이
            % 들어 있습니다. 재활용은 환경에도 좋지만 속도에도 좋습니다 ;)
            if waitforimage~=4
                % 실시간 미리 보기: 새 프레임을 블로킹으로 기다리고 Texture
                % 핸들과 캡처 타임스탬프를 반환합니다:
                [tex, pts, nrdropped]=Screen('GetCapturedImage', win, grabber, waitforimage, oldtex); %#ok<ASGLU>
                
                % 콘솔에 출력할 내용:
                % fprintf('tex = %i  pts = %f nrdropped = %i\n', tex, pts, nrdropped);
                
                % Texture를 가져왔으면 그리고 화면에 표시합니다.
                if tex > 0
                    % 캡처 시작 이후 초 단위 캡처 타임스탬프를 출력합니다:
                    Screen('DrawText', win, sprintf('Capture time (secs): %.4f', pts), 0, 0, 255);
                    if count>0
                        % 연속 프레임 사이의 간격을 계산합니다:
                        delta = (pts - oldpts) * 1000;
                        oldpts = pts;
                        Screen('DrawText', win, sprintf('Interframe delta (msecs): %.4f', delta), 0, 20, 255);
                    end
                    
                    % 프레임그래버에서 가져온 새 Texture를 그립니다.
                    Screen('DrawTexture', win, tex);
                    
                    % 이 Texture를 재활용합니다 - 더 빠릅니다:
                    oldtex = tex;
                    
                    % 화면에 표시합니다:
                    Screen('Flip', win);
                    count = count + 1;
                else
                    WaitSecs('YieldSecs', 0.005);
                end
            else
                % 녹음만 함: 위에서 플래그 16으로 스레드 오프로딩을 켰기 때문에
                % 모든 처리가 백그라운드에서 자동으로 이루어지므로 여기서 할 일이
                % 없습니다.
                
                % 한 가지는 합니다. 이유 없이 CPU를 혹사하지 않도록
                % 0.1초 동안 쉽니다:
                WaitSecs('YieldSecs', 0.1);
            end
            % 다음 프레임을 받을 준비가 되었습니다:
        end
        
        % 끝났습니다. 종료합니다.
        telapsed = GetSecs - t;
        
        % 캡처 엔진과 녹음을 중지합니다:
        Screen('StopVideoCapture', grabber);
    end
    
    % 엔진을 닫고 녹화된 동영상 파일을 닫습니다:
    Screen('CloseVideoCapture', grabber);
    
    % 디스플레이를 닫고 남은 리소스를 모두 해제합니다:
    sca;
    
    avgfps = count / telapsed; %#ok<NASGU>
catch
    % 오류가 발생하면 'CloseAll' 호출이 적절한 종료와 정리를 수행합니다:
    RestrictKeysForKbCheck([]);
    sca;
end

% KbCheck 등이 모든 키를 조회할 수 있게 허용합니다:
RestrictKeysForKbCheck([]);

% 예전 VBL 동기화 테스트 모드를 복원합니다:
Screen('Preference', 'SkipSyncTests', oldsynclevel);

fprintf('Done. Bye!\n');
