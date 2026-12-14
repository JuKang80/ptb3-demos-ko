function ImagingStereoDemo(stereoMode, usedatapixx, writeMovie, reduceCrossTalkGain)
% ImagingStereoDemo([stereoMode=8][, usedatapixx = 0][, writeMovie = 0][, reduceCrossTalkGain = 0])
%
% Psychtoolbox 이미징 파이프라인이 활성화된 상태에서 OpenGL-Psychtoolbox로
% 입체 자극을 제시하는 방법을 시연합니다. 이미징 파이프라인을 사용하면
% 더 유연하고 고품질의 스테레오 디스플레이 모드를 사용할 수 있지만,
% 최소한 framebuffer object와 Shadermodel 2.0을 지원하는 그래픽 하드웨어가
% 필요합니다. 최근 그래픽 카드라면 대부분 OpenGL 2.0의 일부로 이런 기능을
% 제공합니다. gfx 하드웨어 권장 사항은 Psychtoolbox Wiki를 참고하세요.
% 이 데모는 파이프라인을 구성해 이미지 처리를 디스플레이의 일부 하위
% 영역으로 제한하는 방법도 보여 줍니다. 예를 들어 저사양 하드웨어에서
% 계산 시간을 절약할 수 있습니다.
%
% ESCape 키를 누르면 데모가 중단되고, space 키를 누르면 특정 알고리즘의
% 모드를 전환합니다.
%
% 선택적 매개변수:
%
% 'stereoMode'는 사용할 스테레오 디스플레이 알고리즘의 종류를 지정합니다:
%
% 0 == 모노 디스플레이 - 스테레오 없음.
%
% 1 == 프레임 플립 스테레오(시간적으로 인터리브) - 운영체제가 지원하는
% 셔터 안경(예: CrystalEyes-Shutterglasses)이 필요합니다. Psychtoolbox는
% 디스플레이 하단에 파란 sync 라인을 자동으로 생성합니다.
%
% 2 == 왼쪽 눈 = 위쪽인 상/하 이미지 스테레오로, 특수한 CrystalEyes 하드웨어에도
% 사용할 수 있습니다. ViewPixx Inc.의 DataPixx 장치에서 셔터 안경을 사용하는
% 프레임 순차 스테레오에도 사용되며, 여러 다른 제품에도 사용됩니다.
%
% 3 == 위와 같지만 왼쪽 눈 = 아래쪽.
%
% 4 == 자유 융합(왼쪽 눈 = 왼쪽, 오른쪽 눈 = 오른쪽): 왼쪽 눈 뷰는 창의
% 왼쪽 절반에, 오른쪽 눈 뷰는 오른쪽 절반에 표시됩니다. 듀얼 디스플레이
% 설정(쌍안 비디오 고글, haploscope, 편광 스테레오 설정 등)에 사용합니다.
%
% 5 == 교차 융합(왼쪽 눈 = 오른쪽 ...): 모드 4와 같지만 뷰가 바뀝니다.
%
% 6-9 == 컬러 필터 안경용 아나글리프 스테레오의 여러 모드:
%
% 6 == 적-녹(Red-Green)
% 7 == 녹-적(Green-Red)
% 8 == 적-청(Red-Blue)
% 9 == 청-적(Blue-Red)
%
% 빨강-자홍처럼 다른 필터 안경 세트가 있다면, 위 모드 중 하나를 선택한 뒤
% SetAnaglyphStereoParameters() 명령으로 색 이득 설정을 변경해 다른
% 아나글리프 색 조합을 구현할 수 있습니다.
%
% 10 == 모드 4와 같지만 Mac OS/X의 듀얼헤드 디스플레이 설정용입니다.
%
% 11 == 모드 1(프레임 순차)과 같지만, 그래픽 카드가 지원하는 기본
% 방식 대신 Screen의 내장 방식을 사용합니다.
%
% 100 == 인터리브 스캔라인 스테레오: 왼쪽 눈 이미지는 짝수 스캔라인에,
% 오른쪽 눈 이미지는 홀수 스캔라인에 표시됩니다.
%
% 101 == 인터리브 컬럼 스테레오: 왼쪽 눈 이미지는 짝수 컬럼에,
% 오른쪽 눈 이미지는 홀수 컬럼에 표시됩니다. 렌티큘러 시트나 패럴랙스
% 배리어 디스플레이 같은 무안경식(auto-stereoscopic) 디스플레이에 주로
% 사용됩니다.
%
% 102 == PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo');
% 좌우 압축(사이드-바이-사이드) 스테레오로, HDMI 스테레오 디스플레이
% 장치에서 널리 사용됩니다.
%
% 103 == VR HMD에서 스테레오 디스플레이를 설정합니다.
%
% 'usedatapixx'가 제공되고 0이 아닌 값이면, 연결된 VPixx DataPixx 장치를
% 스테레오 디스플레이용으로 설정합니다.
%
% 'writeMovie'가 제공되고 0이 아닌 값이면, 이 데모의 전체 실행을 녹화한
% 동영상 파일 'MyTestMovie.mov'를 현재 작업 디렉토리에 작성합니다. 값이
% 1이면 비디오만 작성하고, 값이 2이면 1초 길이의 비프 톤 10개가 연속으로
% 담긴 오디오 트랙도 함께 작성합니다.
%
% 'reduceCrossTalkGain'이 제공되고 0보다 큰 값이면, 배경을 50% 회색으로
% 만들고 크로스토크 감소 shader를 시연합니다.
%
% Authors:
% Finnegan Calabro  - fcalabro@bu.edu
% Mario Kleiner  - mario.kleiner.de at gmail.com
%

% 비반전 디스플레이로 시작합니다:
inverted = 0;

% 기본값은 stereoMode 8 -- 적-녹(Red-Green) 스테레오:
if nargin < 1
    stereoMode = [];
end

if isempty(stereoMode)
    stereoMode = 8;
end

if nargin < 2
    usedatapixx = [];
end

if isempty(usedatapixx)
    usedatapixx = 0;
end

if nargin < 3
    writeMovie = [];
end

if isempty(writeMovie)
    writeMovie = 0;
end

if nargin < 4
    reduceCrossTalkGain = [];
end

% Psychtoolbox가 제대로 설치되었는지 확인하고, 운영체제 전반에서 통합된
% KbName을 사용하며, 색 범위를 0 - 1 정규화 범위로 전환합니다:
PsychDefaultSetup(2);

% 응답 키 매핑 정의:
space = KbName('space');
escape = KbName('ESCAPE');

%try
% Screen 목록을 가져와 화면 번호가 가장 높은 화면을 선택합니다.
% 정의상 Screen 0은 메뉴 바가 있는 디스플레이입니다. 보통 모니터가 두 대
% 연결되어 있으면 메뉴 바가 없는 쪽을 자극 제시 화면으로 사용합니다.
% 디스플레이 번호가 가장 높은 화면을 고르는 것이 자극을 어디에 제시하고
% 싶은지에 대한 최선의 추측입니다.
scrnNum = max(Screen('Screens'));

% 디버그 목적으로 verbosity 수준을 높입니다:
%Screen('Preference', 'Verbosity', 6);

% Windows 핵(Hack): 모드 4 또는 5가 요청되면 대상 화면으로 screen 0을
% 선택합니다. 이렇게 하면 멀티 디스플레이 설정에서 여러 모니터에 걸친 창이
% 열리는데, 보통 이 모드에서 원하는 동작입니다.
if IsWin && (stereoMode==4 || stereoMode==5)
    scrnNum = 0;
end

% 듀얼 디스플레이 듀얼 윈도우 스테레오가 요청되었습니까?
if stereoMode == 10
    % 예. 양쪽 뷰를 위한 별도의 디스플레이가 최소 두 개 있습니까?
    if length(Screen('Screens')) < 2
        error('Sorry, for stereoMode 10 you''ll need at least 2 separate display screens in non-mirrored mode.');
    end
    
    if ~IsWin
        % 왼쪽 눈 뷰(마스터 창)를 주 디스플레이에 할당:
        scrnNum = 0;
    else
        % 왼쪽 눈 뷰(마스터 창)를 주 디스플레이에 할당:
        scrnNum = 1;
    end
end

% 요청한 스테레오 모드로 더블 버퍼링 온스크린 창을 열고,
% 추가 실시간 처리를 위해 이미징 파이프라인을 설정합니다:

% 구성을 위해 파이프라인을 준비합니다. 이는 파이프라인에서 충족/실행해야 할
% 요구사항/작업 목록의 시작을 표시합니다:
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'UseRetinaResolution');

if usedatapixx
    % PTB에 DataPixx 장치로 표시하고 싶다고 알립니다:
    PsychImaging('AddTask', 'General', 'UseDataPixx');
end

% 자극 처리를 디스플레이의 일부 하위 영역(ROI)으로 제한하도록 요청합니다.
% 그러면 선택한 ROI에만 자극을 생성하고 나머지 영역에는 배경색을 표시하므로
% 픽셀 처리에 필요한 계산 시간을 줄일 수 있습니다. 화면 중앙의 512x512 픽셀
% 영역을 선택합니다:
%
% 업데이트: 일부 디스플레이 구성에서는 이 데모에서 이점보다 폐해가 커서
%         비활성화했습니다. 그래픽 카드가 약하거나 작업 요구가 매우 높다면
%         자신의 코드에서는 여전히 유용합니다.
%
%if ~ismember(stereoMode, [100, 101, 102]) && isempty(reduceCrossTalkGain)
%    PsychImaging('AddTask', 'AllViews', 'RestrictProcessing', CenterRect([0 0 512 512], Screen('Rect', scrnNum)));
%end

% stereoMode 100은 스캔라인 인터리브 디스플레이를 활성화합니다:
if stereoMode == 100
    PsychImaging('AddTask', 'General', 'InterleavedLineStereo', 0);
end

% stereoMode 101은 컬럼 인터리브 디스플레이를 활성화합니다:
if stereoMode == 101
    PsychImaging('AddTask', 'General', 'InterleavedColumnStereo', 0);
end

% stereoMode 102는 좌우 압축(사이드-바이-사이드) HDMI 프레임 패킹
% 디스플레이를 활성화합니다:
if stereoMode == 102
    PsychImaging('AddTask', 'General', 'SideBySideCompressedStereo');
end

% 감지된 첫 번째 VR HMD를 기본 렌더링 매개변수로
% 자동 설정하도록 트리거합니다:
if stereoMode == 103
    PsychVRHMD('AutoSetupHMD', 'Stereoscopic', 'NoTimingSupport TimestampingSupport');
    stereoMode = 0;
end

if stereoMode == 10
    % 듀얼 윈도우, 듀얼 디스플레이 모드에서는 보조 화면에
    % 슬레이브 창을 엽니다:
    if IsWin
        slaveScreen = 2;
    else
        slaveScreen = 1;
    end
    
    % 오른쪽 눈 뷰 출력용 두 번째 창을 'slaveScreen'에 열도록
    % PsychImaging에 알립니다:
    PsychImaging('AddTask', 'General', 'DualWindowStereo', slaveScreen);
end

% 실험적인 스테레오 크로스토크 감소가 요청되었습니까?
if ~isempty(reduceCrossTalkGain)
    % 예. reduceCrossTalk을 첫 번째 매개변수로 사용해 두 뷰 채널 모두에
    % 감소를 설정합니다. 두 번째 매개변수는 배경 휘도 수준을 설정합니다.
    PsychImaging('AddTask', 'LeftView', 'StereoCrosstalkReduction', 'SubtractOther', reduceCrossTalkGain);
    PsychImaging('AddTask', 'RightView', 'StereoCrosstalkReduction', 'SubtractOther', reduceCrossTalkGain);
    bgColor = GrayIndex(scrnNum);
else
    bgColor = BlackIndex(scrnNum);
end

% 요구사항 목록을 통합하고(오류 검사 등), 적절한 온스크린 창을 연 뒤
% 우리가 지정한 사양에 따라 해당 창의 이미징 파이프라인을 구성합니다.
% 구문은 Screen('OpenWindow')와 같습니다:
[windowPtr, windowRect] = PsychImaging('OpenWindow', scrnNum, bgColor, [], [], [], stereoMode);

if ismember(stereoMode, [4, 5])
    % 이 주석을 해제한 코드는 SetStereoSideBySideParameters() 함수를
    % 실행해 볼 수 있게 합니다. 이 함수로 듀얼 디스플레이/사이드-바이-사이드
    % 스테레오 모드 4와 5의 제시 매개변수를 변경할 수 있습니다:
    % "디스플레이를 중앙으로 약간 축소": SetStereoSideBySideParameters(windowPtr, [0.25, 0.25], [0.75, 0.5], [1, 0.25], [0.75, 0.5]);
    % 기본값 복원: SetStereoSideBySideParameters(windowPtr, [0, 0], [1, 1], [1, 0], [1, 1]);
end

% 자극 설정:
numDots = 1000;
vel = 1;   % 픽셀/프레임
dotSize = 8;
dots = zeros(3, numDots);

xmax = RectWidth(windowRect)/2;
ymax = RectHeight(windowRect)/2;
if stereoMode == 100
    xmax = xmax/4;
    ymax = ymax/2;
else
    xmax = min(xmax, ymax) / 2;
    ymax = xmax;
end

amp = 16;

dots(1, :) = 2*(xmax)*rand(1, numDots) - xmax;
dots(2, :) = 2*(ymax)*rand(1, numDots) - ymax;

% 색 이득(gain)을 설정합니다. 선택한 아나글리프 모드에 따라 달라집니다.
% 여기서 기본값으로 설정한 값은 디스플레이 장치, 컬러 필터 안경, 그리고
% (아마도) 조명 조건과 피험자 조합에 맞게 미세 조정해야 합니다.
% 현재 설정은 MacBookPro 평면 패널에서 괜찮게 동작합니다.
switch stereoMode
    case 6
        SetAnaglyphStereoParameters('LeftGains', windowPtr,  [1.0 0.0 0.0]);
        SetAnaglyphStereoParameters('RightGains', windowPtr, [0.0 0.6 0.0]);
    case 7
        SetAnaglyphStereoParameters('LeftGains', windowPtr,  [0.0 0.6 0.0]);
        SetAnaglyphStereoParameters('RightGains', windowPtr, [1.0 0.0 0.0]);
    case 8
        SetAnaglyphStereoParameters('LeftGains', windowPtr, [0.4 0.0 0.0]);
        SetAnaglyphStereoParameters('RightGains', windowPtr, [0.0 0.2 0.7]);
    case 9
        SetAnaglyphStereoParameters('LeftGains', windowPtr, [0.0 0.2 0.7]);
        SetAnaglyphStereoParameters('RightGains', windowPtr, [0.4 0.0 0.0]);
    otherwise
        %error('Unknown stereoMode specified.');
end

% 점을 매끄럽게(안티앨리어싱) 그리기 위해 alpha-blending을 설정합니다:
Screen('BlendFunction', windowPtr, 'GL_SRC_ALPHA', 'GL_ONE_MINUS_SRC_ALPHA');

col1 = WhiteIndex(scrnNum);
col2 = col1;
center = [0 0];
sigma = 50;
xvel = 2*vel*rand(1,1)-vel;
yvel = 2*vel*rand(1,1)-vel;

Screen('Flip', windowPtr);

% 표시할 최대 애니메이션 프레임 수:
nmax = 100000;

% 선택적으로 현재 디렉토리에 'MyTestMovie.mov' 동영상 파일을 만듭니다.
% 이 파일은 512 x 512 픽셀 크기의 비디오 프레임과 30 fps 프레임레이트로
% 이 데모의 전체 실행을 녹화합니다.
if writeMovie
    if writeMovie > 1
        % 동영상에 사운드 트랙 추가: 2채널 스테레오, 48 kHz:
        %
        % 보기 좋은 동영상을 위해 비디오 품질을 50%로 올립니다.
        % Videoquality 설정은 꼭 필요하지는 않습니다. 기본 설정의 기본
        % 인코더가 보기 좋은 비디오를 만들기 때문이지만, 설정 방법을
        % 보여 주기 위해 설정합니다.
        %
        % 또한 H264 인코딩에 Profile 2를 선택합니다. Profile 2는 "Main Profile"이며,
        % Apple Quicktime player처럼 부족한 재생 소프트웨어가 처리할 수 있는 대략
        % 최대치입니다. 이 설정이 없으면 인코딩이 "High Profile"로 진행되어 멍청한
        % Quicktime이 동영상을 재생하지 못합니다. VLC 같은 다른 고품질 오픈 소스
        % 플레이어는 물론 이런 동영상도 문제없이 처리합니다.
        %
        % 더 많은 선택적 설정과 선택적 'movieOptions' 문자열의 구문 설명은
        % "help VideoRecording"을 참고하세요.
        movie = Screen('CreateMovie', windowPtr, 'MyTestMovie.mov', 512, 512, 30, ':CodecSettings=AddAudioTrack=2@48000 Videoquality=0.5 Profile=2');
        
        % 1초 길이의 톤 10개를 연속으로 만들고, 각 톤은 이전 톤보다 100 Hz 높습니다.
        % 두 스테레오 채널에는 각각 조금씩 다른 소리가 들어갑니다:
        for freq=200:100:1100
            Screen('AddAudioBufferToMovie', movie, [0.8 * MakeBeep(freq, 1, 48000); 0.8 * MakeBeep(freq*1.2, 1, 48000)]);
        end
        nmax = 300;
    else
        % 비디오만, 소리는 없음:
        % 보기 좋은 동영상을 위해 비디오 품질을 50%로 올립니다. 코덱 설정에 대한
        % 자세한 내용은 if 분기의 주석을 참고하세요.
        movie = Screen('CreateMovie', windowPtr, 'MyTestMovie.mov', 512, 512, 30, ':CodecSettings=Videoquality=0.5 Profile=2');
    end
    
    % 프로세스를 더 세밀하게 제어할 수 있는 유효하고 좀 더 저수준의
    % 코덱 설정 예:
    %
    %        % Schroedinger 코덱 'schroenc'과 'qtmux' QuickTime Multiplexer로 16 bpc Dirac 비디오 스트림 인코딩: (하지만 GStreamer-1.4.0에서 디코딩이 크래시됨):
    %        movie = Screen('CreateMovie', windowPtr, 'MyTestMovie.mov', 512, 512, 30, ':CodecType=VideoCodec=schroenc gop-structure=1 ::: Muxer=qtmux', 4, 16);
    %
    %        movie = Screen('CreateMovie', windowPtr, 'WinXPTest.avi', 640, 480, 30, ':CodecType=VideoCodec=x264enc speed-preset=5 key-int-max=30 bitrate=20000 profile=3');
    %        movie = Screen('CreateMovie', windowPtr, 'WinXPTest.avi', 640, 480, 30, ':CodecType=VideoCodec=x264enc speed-preset=5 bitrate=20000 profile=3');
    %        movie = Screen('CreateMovie', windowPtr, 'WinXPTest.avi', 640, 480, 30, ':CodecType=theoraenc');
    %        movie = Screen('CreateMovie', windowPtr, 'WinXPTest.avi', 640, 480, 30, ':CodecType=theoraenc AddAudioTrack');
    %        movie = Screen('CreateMovie', windowPtr, 'WinXPTest.avi', 320, 240, 30, ':CodecType=VideoCodec=xvidenc profile=244 max-key-interval=10 bitrate=9708400 quant-type=1');
    
    %        GStreamer-1.x에서는 재평가가 필요할 수 있으며, 0.10에서만 테스트했습니다:
    %        인코딩은 되지만 디코딩은 안 됨: 8bpc 콘텐츠용 무손실 JPEG:
    %        movie = Screen('CreateMovie', windowPtr, ['MyTestMovie.flv'], 512, 512, 30, 'gst-launch appsrc name=ptbvideoappsrc do-timestamp=0 stream-type=0 max-bytes=0 block=1 is-live=0 emit-signals=0 ! capsfilter caps="video/x-raw-rgb, bpp=(int)32, depth=(int)32, endianess=(int)4321, alpha_mask=(int)-16777216, red_mask=(int)16711680, green_mask=(int)65280, blue_mask=(int)255, width=(int)512, height=(int)512, framerate=30/1" ! videorate ! ffmpegcolorspace ! ffenc_ljpeg ! avimux ! filesink name=ptbfilesink async=0 location="MyTestMovie.mov"');
    %        무손실 RGB8 인코딩은 동작하지만 A8 alpha 채널을 잃음:
    %        movie = Screen('CreateMovie', windowPtr, ['MyTestMovie.flv'], 512, 512, 30, 'gst-launch appsrc name=ptbvideoappsrc do-timestamp=0 stream-type=0 max-bytes=0 block=1 is-live=0 emit-signals=0 ! capsfilter caps="video/x-raw-rgb, bpp=(int)32, depth=(int)32, endianess=(int)4321, alpha_mask=(int)-16777216, red_mask=(int)16711680, green_mask=(int)65280, blue_mask=(int)255, width=(int)512, height=(int)512, framerate=30/1" ! videorate ! ffmpegcolorspace ! ffenc_huffyuv ! avimux ! filesink name=ptbfilesink async=0 location="MyTestMovie.mov"');
    %
    %        동영상 쓰기를 제어하는 가장 저수준이고 가장 유연한 방법은
    %        소위 "gst-launch line"을 지정하는 것입니다. gst-launch 라인
    %        예시는 인터넷에서 검색하면 찾을 수 있습니다. Screen('Preference','Verbosity', 5)로
    %        실행하면 Screen의 디버그 출력에 시스템이 사용한 launch 라인도
    %        함께 출력되므로, 이 함수에 유효한 launch 라인을 만드는 방법을
    %        배우고, 이를 동작하는 기준 예제로 삼아 필요에 맞게 수정할 수
    %        있습니다. 다만 launch 라인에서는 오류 검사와 오류 처리가 최소한일
    %        뿐입니다. 문제가 생겼을 때 종종 얻는 것은 다소 알기 어려운 오류
    %        메시지, 망가진 동영상 파일, 또는 Matlab/Octave의 멈춤입니다.
    %
    %        모든 것을 수동으로 제어하는 전체 gst-launch 스타일의
    %        GStreamer launch 라인입니다. Flash 비디오 인코딩(.flv)용:
    %        movie = Screen('CreateMovie', windowPtr, ['MyTestMovie.flv'], 512, 512, 30, 'gst-launch appsrc name=ptbvideoappsrc do-timestamp=0 stream-type=0 max-bytes=0 block=1 is-live=0 emit-signals=0 ! capsfilter caps="video/x-raw-rgb, bpp=(int)32, depth=(int)32, endianess=(int)4321, alpha_mask=(int)-16777216, red_mask=(int)16711680, green_mask=(int)65280, blue_mask=(int)255, width=(int)512, height=(int)512, framerate=30/1" ! videorate ! ffmpegcolorspace ! ffenc_flv ! ffmux_flv ! filesink name=ptbfilesink async=0 location="MyTestMovie.flv"');
end

% 속도를 위해 타이밍 배열을 미리 할당:
t = zeros(1, nmax);
count = 1;

% Flip을 수행해 VBL에 동기화하고 시작 타임스탬프를 t에 기록:
t(count) = Screen('Flip', windowPtr);
buttons = 0;

% 키가 눌리거나 nmax번 반복할 때까지 실행:
while (count < nmax) && ~any(buttons)
    
    % 마우스 커서 위치(또는 실제 디스플레이 위의 다른 물리적 포인팅 장치
    % 위치)를 그 위치에 해당하는 스테레오 프레임버퍼 위치로 다시 매핑하는
    % 방법을 시연합니다. "물리적" 마우스 커서 위치를 질의한 뒤 스테레오
    % 프레임버퍼 위치로 다시 매핑하고, 아래에서 Screen('DrawDots')로 그
    % 위치에 작은 마커 사각형을 그립니다. 사각형 중 적어도 하나는 마우스 커서
    % 이미지 위치와 일치해야 합니다:
    [x,y, buttons] = GetMouse(windowPtr);
    [x,y] = RemapMouse(windowPtr, 'AllViews', x, y);
    
    % 그리기용 왼쪽 눈 이미지 버퍼 선택:
    Screen('SelectStereoDrawBuffer', windowPtr, 0);
    
    % 왼쪽 자극 그리기:
    Screen('DrawDots', windowPtr, dots(1:2, :) + [dots(3, :)/2; zeros(1, numDots)], dotSize, col1, windowRect(3:4)/2, 1);
    Screen('FrameRect', windowPtr, [1 0 0], [], 5);
    Screen('DrawDots', windowPtr, [x ; y], 8, [1 0 0]);
    
    % 그리기용 오른쪽 눈 이미지 버퍼 선택:
    Screen('SelectStereoDrawBuffer', windowPtr, 1);
    
    % 오른쪽 자극 그리기:
    Screen('DrawDots', windowPtr, dots(1:2, :) - [dots(3, :)/2; zeros(1, numDots)], dotSize, col2, windowRect(3:4)/2, 1);
    Screen('FrameRect', windowPtr, [0 1 0], [], 5);
    Screen('DrawDots', windowPtr, [x ; y], 8, [0 1 0]);
    
    % 이 프레임의 그리기가 끝났다고 PTB에 알림:
    Screen('DrawingFinished', windowPtr);
    
    % 이제 모든 비그리기 작업:
    
    % 다음 프레임용 점 위치와 오프셋 계산:
    center = center + [xvel yvel];
    if center(1) > xmax || center(1) < -xmax
        xvel = -xvel;
    end
    
    if center(2) > ymax || center(2) < -ymax
        yvel = -yvel;
    end
    
    dots(3, :) = -amp.*exp(-(dots(1, :) - center(1)).^2 / (2*sigma*sigma)).*exp(-(dots(2, :) - center(2)).^2 / (2*sigma*sigma));
    
    % 키보드 질의 및 키 처리:
    [pressed, dummy, keycode] = KbCheck; %#ok<ASGLU>
    if pressed
        % SPACE 키로 비반전/반전 디스플레이 전환:
        if keycode(space) && ismember(stereoMode, [6 7 8 9])
            KbReleaseWait;
            inverted = 1 - inverted;
            if inverted
                % 반전 모드 설정:
                SetAnaglyphStereoParameters('InvertedMode', windowPtr);
            else
                % 표준 모드 설정:
                SetAnaglyphStereoParameters('StandardMode', windowPtr);
            end
        end
        
        % ESCape 키로 데모 종료:
        if keycode(escape)
            break;
        end
    end
    
    % 동영상 파일이 있으면 중앙 512 x 512 픽셀의 스크린샷을 새 비디오 프레임으로 추가:
    if writeMovie
        % 'backBuffer'에서 이미지를 캡처하는 것이 더 좋지만, Windows-7 VM을
        % 실행할 때 VirtualBox Virtual Machine 소프트웨어의 버그를 우회하기
        % 위해 'frontBuffer'에서 캡처합니다. 이 특이한 설정은 PTB 테스트에
        % 사용되며, 여러분의 시스템에서는 이 우회 방법이 필요 없을 것입니다.
        Screen('AddFrameToMovie', windowPtr, CenterRect([0 0 512 512], Screen('Rect', windowPtr)), 'frontBuffer');
    end
    
    % 자극을 화면에 Flip하고 새 자극을 표시한 뒤의 자극 시작 타임스탬프를
    % 구해 벡터 t에 기록합니다:
    onset = Screen('Flip', windowPtr);
    
    % 타임스탬프 기록:
    count = count + 1;
    t(count) = onset;
end

% 마지막 Flip:
Screen('Flip', windowPtr);

% 동영상 파일이 있으면 마무리하고 닫기:
if writeMovie
    Screen('FinalizeMovie', movie);
end

% 완료. 온스크린 창 닫기:
Screen('CloseAll')

% 타이밍 통계 계산 및 표시:
t = t(1:count);
dt = t(2:end) - t(1:end-1);
disp(sprintf('N.Dots\tMean (s)\tMax (s)\t%%>20ms\t%%>30ms\n')); %#ok<DSPS>
disp(sprintf('%d\t%5.3f\t%5.3f\t%5.0f\t%5.0f\n', numDots, mean(dt), max(dt), sum(dt > 0.020)/length(dt)*100, sum(dt > 0.030)/length(dt)*100)); %#ok<DSPS>

% 끝났습니다.
return;
