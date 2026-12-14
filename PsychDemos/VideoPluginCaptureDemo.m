function VideoPluginCaptureDemo(deviceIds, syncmode, movieName)
% 내장 비디오 마커 추적 엔진의 간단한 사용법을 시연합니다.
%
% 실험적 코드 - 일반적인 Psychtoolbox 사용자에게는 유용하지 않습니다.
%
% VideoPluginCaptureDemo([deviceIds=all][, syncmode=0][, movieName])
%
% VideoPluginCaptureDemo는 컴퓨터에 연결된 모든 카메라(또는 선택적 벡터
% 'deviceIds'로 지정한 일부 카메라)에서 동시에 캡처한 뒤, 각 카메라의
% 비디오 피드를 별도의 Psychtoolbox 창에 표시합니다.
%
% 선택적 'syncmode' 플래그는 멀티 카메라 캡처의 동기화 전략을 선택합니다:
% 0 = 없음(모든 카메라 자유 실행), 4 = 소프트웨어 동기화,
% 8 = Firewire 버스 동기화, 16 = 하드웨어(TTL) 트리거 동기화.
%
% 선택적 'movieName' 문자열을 지정하면 각 카메라의 비디오를 전용 동영상
% 파일로 녹화합니다. 파일 이름은 movieName과 고유한 카메라 번호로
% 구성됩니다.
%
% 기본값으로 640 x 480 픽셀 해상도, 초당 30프레임의 캡처 속도를 요청하며,
% 캡처된 각 이미지의 timecode와 프레임 간 간격을 각 창의 왼쪽 위
% 구석에 표시합니다. ESCape 키를 누르면 데모가 끝나고, 10분의 제한
% 시간이 지나도 자동으로 종료됩니다.
%
% 이 데모에는 다양한 하드코딩된 매개변수가 있어, 카메라에서 Bayer 필터링을
% 할지, 호스트 CPU에서 할지, 아니면 녹화된 비디오를 나중에 재생하면서
% 오프라인으로 할지 등을 조정하며 품질, CPU 부하, 속도, 버스 대역폭
% 사용량 사이의 절충을 선택할 수 있습니다. 또한 8 bpc보다 높은 비트
% 심도의 색상 및 휘도 형식, 무손실 비디오 녹화 등의 기능도 다룰 수
% 있습니다. 필요에 따라 변수를 바꾸고 소스를 주의 깊게 읽어 보세요.
%

% History:
% 04-Nov-2013	mk  Written.

if IsWin
    error('Sorry, this demo is not supported on MS-Windows, as it needs the DC1394 video capture engine.');
end

% 기본 초기화 및 설정:
PsychDefaultSetup(2);

escape = KbName('ESCAPE');
backKey = KbName('LeftArrow');
forwardKey = KbName('RightArrow');

if nargin < 1
    deviceIds=[];
end

if nargin < 2 || isempty(syncmode)
    syncmode = 0;
else
    if ~ismember(syncmode, [0,4,8,16])
        error('Invalid syncmode! Must be 0, 4, 8 or 16!');
    end
end

if nargin < 3 || isempty(movieName)
    doVideoRecording = 0;
else
    doVideoRecording = 1;
end

roi = [0 0 1280 960];
depth = []; % 원시 센서 데이터를 원하면 색 농도(depth)를 1로 선택하세요(물론 그레이스케일). RGB는 3입니다.
% Basler 카메라에서 원시 센서 -> RGB Bayer 변환을 하려면 Mode 4가 올바른 모드입니다.
% Mode 3은 대신 원시 센서 데이터를 그대로 전달합니다.
convMode = 4;
bayerPattern = 0; % Basler 컬러 카메라에 맞는 올바른 Bayer 패턴입니다.
debayerMethod = 3; % Debayer 알고리즘: 0 = 가장 빠름, ..., 3 = 고품질, 4-7 = 동작할 수도 있고 안 될 수도 있음.

% 카메라에서 요청할 비트 심도: 8 bpc가 표준입니다. 16 bpc는 9 bpc에서 16 bpc 사이를 요청합니다:
bitdepth = 8;

% 동기화 타이밍 검사를 위해 여러 프레임을 녹화하려면 dropframes = 0, 그렇지 않으면 1로 설정:
dropframes = 1;

% 비디오 녹화에 사용할 플래그. 16 = 멀티스레드 녹화 사용.
if doVideoRecording
    captureFlags = 16;
    codec = ':CodecType=DEFAULTencoder UseVFR'; % 기본 코덱 사용. 가변 프레임레이트 녹화에는 UseVFR 사용.
    
    % huffyuv와 ffenc_sgi 코덱은 무손실 코덱입니다. 무손실 압축을 사용하므로
    % 비디오 이미지가 정확히 저장되지만, 결과 동영상 파일은 상당히 커집니다!
    % 이런 코덱은 민감한 컴퓨터 비전 알고리즘에 자료를 사용하거나, Bayer
    % 필터링 없이 원시 카메라 센서 데이터를 저장한 뒤 재생 중에 원시 센서 ->
    % RGB 변환용 Bayer 필터링을 수행하려는 경우 주로 유용합니다. 이 경우
    % 비디오를 정확히 저장해야 하므로 이런 코덱 중 하나가 필요합니다.
    %codec = ':CodecType=huffyuv UseVFR'; % HuffYUV Huffman 인코딩 무손실 코덱 사용. 가변 프레임레이트 녹화에는 UseVFR 사용.
    %codec = ':CodecType=ffenc_sgi UseVFR'; % SGI-RLE 무손실 코덱 사용. 가변 프레임레이트 녹화에는 UseVFR 사용.
    
    % 8 bpc 초과 녹화에는 자체 독점 비디오 인코딩을 사용해야 합니다:
    % 참고: 16 bpc 모드에서는 무손실 비디오 코덱과 함께 사용해야만 의미가 있습니다.
    % 현재 지원되는 코덱은 huffyuv와 ffenc_sgi입니다.
    if bitdepth > 8
        codec = [codec ' UsePTB16BPC'];
    end
else
    captureFlags = 16;
    codec = [];
end

% dropframes = 0 && captureFlags & 16 캡처/녹화를 위한 선택적 처리 문자열:
processingString = '';

% 이미지 왜곡(warping) 효과를 적용하는 예시 processingString:
%processingString = 'ffmpegcolorspace ! warptv ! ffmpegcolorspace ! capsfilter caps="video/x-raw-rgb, bpp=(int)24, depth=(int)24, endianess=(int)4321, red_mask=(int)16711680, green_mask=(int)65280, blue_mask=(int)255"';

% 모든 카메라가 외부 하드웨어 트리거 슬레이브이면 noMaster = 1, 아니면 0으로 설정:
noMaster = 1;

% 하드웨어 동기화가 아니면 항상 마스터를 사용, 즉 noMaster를 false로 설정.
if syncmode ~= 16
    noMaster = 0;
end

% 버스 대역폭 소비를 제한하기 위해, 카메라가 지원하는 자동 감지 최대값 대신
% 기본 프레임레이트를 30 fps로 제한합니다.
% 그렇지 않으면 여러 카메라를 연결했을 때 대역폭이 부족해질 수 있습니다.
fps = 30;

% 캡처 및 녹화할 최대 프레임 수 설정: 0은 "무제한"
maxTargetFrameCount = 0;

% 지금은 DC1394-Firewire 캡처 엔진만 사용합니다. GStreamer 엔진으로 설정하는 것이
% 불가능하지는 않지만 더 어렵고 오류가 발생하기 쉬우며, 복잡한 카메라 제어와
% 동기화 면에서 유연성이 떨어지기 때문입니다.
Screen('Preference', 'DefaultVideocaptureEngine', 1);

% 또한 시각적 타이밍이 창 모드의 비전체화면 GUI 창에서는 어차피 잘 동작하지
% 않으므로 동기화 테스트도 비활성화합니다:
oldsynctests = Screen('Preference', 'SkipSyncTests', 2);

screenid=max(Screen('Screens'));

if isempty(deviceIds)
    devs = Screen('VideoCaptureDevices');
    for i=1:length(devs)
        % deviceIndex가 0이 아니거나, libdc1394 캡처 엔진이 사용 중이면 열거된 모든 장치를
        % 사용합니다. 다른 엔진에서는 deviceIndex 0이 기본 캡처 장치를 정의하므로 특별합니다.
        % 같은 장치가 별도의 device index로 두 번째로 나타나기 때문에, 같은 카메라를
        % 두 번 열지 않도록 deviceIndex 0을 걸러냅니다:
        if (devs(i).DeviceIndex ~= 0) || (Screen('Preference', 'DefaultVideocaptureEngine') == 1)
            disp(devs(i));
            deviceIds = [deviceIds, devs(i).DeviceIndex]; %#ok<AGROW>
        end
    end
end

if isempty(deviceIds)
    fprintf('Sorry, could not detect any suitable video cameras. Bye.\n');
    return;
end

try
    for i=1:length(deviceIds)
        % i번째 카메라용 온스크린 창 열기:
        win(i) = PsychImaging('OpenWindow', screenid, 0, [0, 0, 1290, 1000], [], [], [], [], [], kPsychGUIWindow + kPsychGUIWindowWMPositioned); %#ok<AGROW>
        
        % 안내 텍스트의 글자 크기 설정:
        Screen('TextSize', win(i), 24);
        
        % i번째 카메라 열기:
        grabbers(i) = Screen('OpenVideoCapture', win(i), deviceIds(i), roi, depth, 64, [], codec, captureFlags, [], bitdepth); %#ok<AGROW>
        
        if i == 1
            % 이 카메라의 firewire 버스 초기화:
            % Screen('SetVideoCaptureParameter', grabbers(i), 'ResetBus');
            
            % 이 카메라 초기화:
            %Screen('SetVideoCaptureParameter', grabbers(i), 'ResetCamera');
        end
        
        % 멀티 카메라 동기화 모드가 요청되었습니까?
        if syncmode > 0
            if i == 1
                % 첫 번째 카메라가 동기화 마스터입니다. 단, noMaster == 1이면 슬레이브만 있습니다.
                Screen('SetVideoCaptureParameter', grabbers(1), 'SyncMode', syncmode + 1 + noMaster);
                if Screen('SetVideoCaptureParameter', grabbers(1), 'SyncMode') ~= (syncmode + 1 + noMaster)
                    error('Sync master camera does not support requested sync mode %i! Game over!', syncmode);
                end
            else
                % 나머지는 동기화 슬레이브입니다:
                Screen('SetVideoCaptureParameter', grabbers(i), 'SyncMode', syncmode + 2);
                if Screen('SetVideoCaptureParameter', grabbers(i), 'SyncMode') ~= syncmode + 2
                    % 이 슬레이브가 syncmode를 지원하지 않습니다! 즉, 지원되지 않을 수 있는
                    % 유일한 모드인 하드웨어 동기화 모드여야 합니다. 버스 동기화로 폴백하고
                    % 마스터를 하드웨어 동기화 + 버스 동기화 결합 모드로 전환합니다:
                    fprintf('Sync slave camera %i does not support requested sync mode %i!\n', grabbers(i), syncmode);
                    
                    % 하드웨어 동기화가 요청되었지만 이 슬레이브에서 지원되지 않습니까?
                    if (syncmode == 16) && ~noMaster
                        % 예, 추가 버스 동기화로 우회하고 잘 되기를 바랍니다:
                        fprintf('Switching sync slave camera %i to bus sync as fallback. Master will emit bus-sync signals too.\n', grabbers(i));
                        % 슬레이브를 버스 동기화로 설정:
                        Screen('SetVideoCaptureParameter', grabbers(i), 'SyncMode', 8 + 2);
                        % 마스터를 하드웨어 동기화에 더해 버스 동기화로도 설정:
                        Screen('SetVideoCaptureParameter', grabbers(1), 'SyncMode', 16 + 8 + 1);
                    end
                end
            end
        end
        
        % TriggerMode 0 사용: "노출 시작은 트리거로, 노출 지속시간은 'Shutter' 설정으로".
        % 하강 에지에서 노출을 트리거하고(TriggerPolarity 활성 로우), TriggerSource 0(즉, 포트 0)에서 신호를 받습니다:
        fprintf('Camera %i : OldTriggerMode = %i\n', grabbers(i), Screen('SetVideoCaptureParameter', grabbers(i), 'TriggerMode', 0));
        fprintf('Camera %i : OldTriggerPolarity = %i\n', grabbers(i), Screen('SetVideoCaptureParameter', grabbers(i), 'TriggerPolarity', 0));
        fprintf('Camera %i : OldTriggerSource = %i\n', grabbers(i), Screen('SetVideoCaptureParameter', grabbers(i), 'TriggerSource', 0));
        fprintf('Camera %i : TriggerSources = ', grabbers(i)); disp(Screen('SetVideoCaptureParameter', grabbers(i), 'GetTriggerSources'));
        
        % i번째 카메라 구성:
        %brightness = Screen('SetVideoCaptureParameter',  grabbers(i), 'Brightness',383)
        %exposure = Screen('SetVideoCaptureParameter',  grabbers(i), 'Exposure',130)
        %gain = Screen('SetVideoCaptureParameter',  grabbers(i), 'Gain')
        %gamma = Screen('SetVideoCaptureParameter',  grabbers(i), 'Gamma')
        %shutter = Screen('SetVideoCaptureParameter',  grabbers(i), 'Shutter', 7)
        %vendor = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetVendorname')
        %model  = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetModelname')
        %fps  = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetFramerate')
        %roi  = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetROI')
        
        %bmode = Screen('SetVideoCaptureParameter',  grabbers(i), '1394BModeActive', 0)
        %isospeed = Screen('SetVideoCaptureParameter',  grabbers(i), 'ISOSpeed', 400)
        
        %pio = Screen('SetVideoCaptureParameter',  grabbers(i), 'PIO', 1)
        %pio = Screen('SetVideoCaptureParameter',  grabbers(i), 'PIO')
        
        %[targetTemperature, currentTemperature] = Screen('SetVideoCaptureParameter',  grabbers(i), 'Temperature', 123)
        %[u,v] = Screen('SetVideoCaptureParameter',  grabbers(i), 'WhiteBalance', 161, 116)
        %[u,v] = Screen('SetVideoCaptureParameter',  grabbers(i), 'WhiteBalance')
        
        %[wr, wg, wb] = Screen('SetVideoCaptureParameter',  grabbers(i), 'WhiteShading')
        
        % 재미 삼아 firewire 버스 사이클을 측정합니다 :-)
        [cycleSecs1, cycleSystemTime1, cycleSec, cycleCount, cycleOffset] = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetCycleTimer');
        WaitSecs(0.1);
        [cycleSecs2, cycleSystemTime2] = Screen('SetVideoCaptureParameter',  grabbers(i), 'GetCycleTimer');
        fprintf('Camera %i: Bus runs at %f seconds per second.\n', grabbers(i), (cycleSecs2 - cycleSecs1) / (cycleSystemTime2 - cycleSystemTime1));
        fprintf('Camera %i: Initial bus timestamps were cycleSec %i, cycleCount %i, cycleOffset %i.\n', grabbers(i), cycleSec, cycleCount, cycleOffset);
        
        % Basler 카메라인가요?
        if strfind(Screen('SetVideoCaptureParameter', grabbers(i), 'GetVendorname'), 'Basler')
            % 예. Basler 전용 SFF 기능 몇 가지를 활성화합니다:
            
            % Basler SFF 프레임카운터는 전원을 껐다 켜야만 0으로 초기화되므로
            % 대개 우리에게 쓸모가 없습니다. 소프트웨어로는 카메라 전원을 껐다 켤 수
            % 없고, 물리적으로 플러그를 뽑았다 꽂아야만 합니다 :(.
            % 업데이트: 일부 Basler 카메라는 전원을 껐다 켤 수 있어 해당 모델에서는
            % 동작합니다. 예를 들어 A602f는 되지만 A312fc는 안 됩니다.
            % baslerFrameCounter = Screen('SetVideoCaptureParameter', grabbers(i), 'BaslerFrameCounterEnable')
            
            % Basler SFF CRC 체크섬은 카메라 전자장치, 버스 케이블, 컨트롤러,
            % OS 등의 문제로 손상된 비디오 프레임을 찾아낼 수 있습니다. 하지만
            % 계산량이 매우 많아 프레임당 10 msec가 쉽게 추가되므로, 실제 문제를
            % 진단하거나 초기 설정을 검증할 때만 활성화하는 것이 좋습니다:
            % baslerChecksum = Screen('SetVideoCaptureParameter', grabbers(i), 'BaslerChecksumEnable')
            
            % Basler SFF 타임스탬프는 이론적으로 카메라 센서에서 이미지 노출이
            % 시작된 정확한 시각에 해당하는 캡처 타임스탬프를 제공할 수 있습니다.
            % 카메라는 노출 시작 시점의 firewire 버스 시간으로 프레임에 태그를
            % 붙이고, Screen()이 이를 GetSecs 시간으로 변환할 수 있습니다.
            %
            % 실제로는 테스트한 두 Basler 카메라 모델 모두 동작하지 않았습니다.
            % 타임스탬프로 일정한 가짜 값을 반환해 캡처 타임스탬프가 엉망이
            % 되었습니다. 코드를 Basler SFF 사양 문서와 비교해도 우리 코드나
            % libdc1394 코드에서 버그를 찾을 수 없었습니다.
            % baslerTimestamp = Screen('SetVideoCaptureParameter', grabbers(i), 'BaslerFrameTimestampEnable')
        end
        
        Screen('SetVideoCaptureParameter', grabbers(i), 'PrintParameters')
        
        % 변환 모드로 convMode 선택:
        Screen('SetVideoCaptureParameter', grabbers(i), 'DataConversionMode', convMode);
        
        % 자동 감지에 실패하면 사용할 Bayer 패턴을 덮어쓰기로 설정:
        Screen('SetVideoCaptureParameter', grabbers(i), 'OverrideBayerPattern', bayerPattern);
        
        % Debayer 알고리즘 선택:
        Screen('SetVideoCaptureParameter', grabbers(i), 'DebayerMethod', debayerMethod);
        
        % 엔진이 표준 Non-Format-7 모드보다 Format-7 비디오 캡처 모드를
        % 선호하도록 요청합니다. 보통은 엔진이 최선의 선택을 스스로 결정합니다.
        % 엔진에 Format-7 사용을 강제하면 버스 대역폭을 조금 아껴서 멀티 카메라
        % 캡처 시 더 높은 프레임레이트나 해상도, 또는 한 버스에 더 많은 카메라를
        % 사용할 수 있게 되는 경우가 있습니다.
        %Screen('SetVideoCaptureParameter', grabbers(i), 'PreferFormat7Modes', 1);
        
        if doVideoRecording
            % 비디오 녹화가 요청되면 카메라마다 고유한 동영상 파일 이름을 설정:
            Screen('SetVideoCaptureParameter', grabbers(i), sprintf('SetNewMoviename=%s_Cam%02d.mov', movieName, grabbers(i)));
        end
        
        % 캡처/녹화 종료를 위해 특정 최대 프레임 수가 요청되면,
        % 캡처를 시작하기 전에 여기에서 설정합니다:
        % 슬레이브의 프레임 수는 흔한 시나리오에서 마스터가 자기 제한을
        % 슬레이브로 배포하므로 항상 설정할 필요는 없지만, "안전한 쪽이 낫다"는
        % 생각으로 설정합니다.
        if maxTargetFrameCount > 0
            Screen('SetVideoCaptureParameter', grabbers(i), 'StopAtFramecount', maxTargetFrameCount);
            fprintf('Targetting stop of capture on camera %i at target framecount %i.\n', grabbers(i), maxTargetFrameCount);
        end
        
        % GStreamer 후처리 문자열이 있으면 할당:
        if ~isempty(processingString)
            Screen('SetVideoCaptureParameter', grabbers(i), sprintf('SetGStreamerProcessingPipeline=%s', processingString));
        end
        
        % 마커 추적기(markertracker) 플러그인을 불러와 설정:
        pluginPath = [MFRoot 'MFBasic/Octave3LinuxFiles64/ptbvideomarkertrackerplugin.so'];
        Screen('SetVideoCaptureParameter', grabbers(i), sprintf('LoadMarkerTrackingPlugin=%s', pluginPath));
        Screen('SetVideoCaptureParameter', grabbers(i), sprintf('SendCommandToMarkerTrackingPlugin=CMD_TRACKERCAMID %i', 0));
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_UDPSTREAMTO localhost');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETDRAWMODE 15');

        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETDEBUGLEVEL 1');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMINAREATHRESHOLD 10');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMAXAREATHRESHOLD 1000');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMININTENSITYTHRESHOLD 100');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMAXINTENSITYTHRESHOLD 255');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETREDGREENMARKERGAIN 0.5');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMATCHMETHOD 1');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_GLOBALMATCHINGSIGMA 1');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMINELLIPSEASPECTTHRESHOLD 0.5');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMAXELLIPSEAREATHRESHOLD 1000');
        Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=CMD_SETMARKERFEEDBACKCRITERION 0');
        %Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=');
        %Screen('SetVideoCaptureParameter', grabbers(i), 'SendCommandToMarkerTrackingPlugin=');
        
    end
    
    % 모든 카메라에서 캡처 시작:
    if syncmode == 0
        % 하나씩 차례로 시작:
        for grabber=grabbers
            Screen('StartVideoCapture', grabber, fps, dropframes);
        end
    else
        % 멀티 카메라 동기화 활성화. 먼저 모든 슬레이브를 시작:
        oldverb = Screen('Preference','Verbosity', 4);
        fprintf('Prepare for synced start! Warp 1 ...\n\n');
        for grabber=grabbers(2:end)
            Screen('StartVideoCapture', grabber, fps, dropframes);
        end
        
        % 지정된 마스터가 있을 때만 키 입력을 기다립니다. 슬레이브만 있으면
        % 그 대기는 소용없습니다:
        if ~noMaster
            KbStrokeWait;
        end
        fprintf('Engage! ...\n\n');
        
        % 마스터 시작:
        Screen('StartVideoCapture', grabbers(1), fps, dropframes);
        fprintf('And we are flying!\n\n');
        Screen('Preference','Verbosity', oldverb);
    end
    
    % 캡처/녹화 종료를 위한 특정 최대 프레임 수가 요청되면, 캡처가 이미
    % 시작된 상태에서 여기에서 동적으로 설정합니다:
    if maxTargetFrameCount < 0
        % 최대한 안정적으로 하려면 마스터보다 모든 슬레이브에 먼저 프레임 수를
        % 설정하는 것이 좋습니다. 슬레이브의 프레임 수는 흔한 시나리오에서
        % 마스터가 자기 제한을 슬레이브로 배포하므로 항상 설정할 필요는 없지만,
        % "안전한 쪽이 낫다"는 생각으로 설정합니다.
        for grabber = grabbers(2:end)
            Screen('SetVideoCaptureParameter', grabber, 'StopAtFramecount', abs(maxTargetFrameCount));
        end
        
        % 마지막으로 마스터/첫 번째 grabber 설정:
        Screen('SetVideoCaptureParameter', grabbers(1), 'StopAtFramecount', abs(maxTargetFrameCount));
        fprintf('Targetting stop of capture at target framecount %i.\n', abs(maxTargetFrameCount));
    end
    
    capturestopped = 0;
    dstRect = [];
    count = 0;
    oldpts = zeros(size(grabbers));
    texcount = zeros(size(grabbers));
    camtex = zeros(length(grabbers), fps * 10);
    campts = zeros(size(camtex));
    t=GetSecs;
    
    % 멀티 캡처 및 표시 루프: 마스터 카메라가 없거나 녹화가 요청되지 않은 경우가
    % 아니면 120초 타임아웃 또는 키를 누를 때까지 실행됩니다:
    while dropframes || noMaster || ((GetSecs - t) < 120)
        if KbCheck
            if ~capturestopped
                capturestopped = 1;
                maxTargetFrameCount = Screen('SetVideoCaptureParameter', grabbers(1), 'GetFutureMaxFramecount');
                fprintf('Logically stopping capture on master by setting stop frame count to current maximum framecount %i!\n', maxTargetFrameCount);
                Screen('SetVideoCaptureParameter', grabbers(1), 'StopAtFramecount', maxTargetFrameCount);
                fprintf('Capture on master scheduled to stop.\n');
                KbReleaseWait;
            else
                break;
            end
        end
        
        for i=1:length(grabbers)
            [tex pts nrdropped] = Screen('GetCapturedImage', win(i), grabbers(i), 0); %#ok<NASGU>
            % fprintf('tex = %i  pts = %f nrdropped = %i\n', tex, pts, nrdropped);
            
            if tex > 0
                % 프레임그래버에서 새 텍스처를 그립니다.
                Screen('DrawTexture', win(i), tex, [], dstRect);
                
                % pts 출력:
                Screen('DrawText', win(i), sprintf('%.4f    [%i of %i]', pts - t, Screen('SetVideoCaptureParameter', grabbers(i), 'GetFetchedFramecount'), Screen('SetVideoCaptureParameter', grabbers(i), 'GetCurrentFramecount')), ...
                    0, 0, [1 0 0]);
                if count > 0
                    % 델타 계산:
                    delta = (pts - oldpts(i)) * 1000;
                    Screen('DrawText', win(i), sprintf('%.4f', delta), 0, 20, [1 0 0]);
                end
                oldpts(i) = pts;
                
                % 표시합니다. 창 업데이트 사이의 lockstep 때문에 성능이 저하될 수
                % 있으므로 비디오 리프레시에는 전혀 동기화하지 않습니다.
                Screen('Flip', win(i), [], [], 2);
                if dropframes
                    Screen('Close', tex);
                else
                    texcount(i) = texcount(i) + 1; %#ok<UNRCH>
                    camtex(i, texcount(i)) = tex;
                    campts(i, texcount(i)) = pts;
                end
                tex = 0; %#ok<NASGU>
            end
            count = count + 1;
        end
        % WaitSecs('YieldSecs', 0.030);
    end
    
    telapsed = GetSecs - t;
    fprintf('Elapsed runtime %f seconds.\n', telapsed);
    
    for grabber=grabbers
        fprintf('Camera %i : Bandwidth = %f\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'GetBandwidthUsage'));
        fprintf('Camera %i : UsedTriggerMode = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'TriggerMode'));
        fprintf('Camera %i : UsedTriggerPolarity = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'TriggerPolarity'));
        fprintf('Camera %i : UsedTriggerSource = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'TriggerSource'));
    end
    
    % 모든 카메라 중지:
    if syncmode == 0
        % 비동기 동작: 하나씩 차례로 중지:
        for grabber=grabbers
            Screen('StopVideoCapture', grabber);
        end
    else
        % 멀티 카메라 동기화 활성화.
        
        % 먼저 동기화에 대한 피드백을 출력:
        for grabber=grabbers
            fprintf('Camera %i : Possible max framecount = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'GetFutureMaxFramecount'));
        end
        
        % 마스터를 먼저 중지:
        fprintf('Drop us out of warp!\n');
        Screen('StopVideoCapture', grabbers(1));
        
        % 그다음 모든 슬레이브 중지:
        fprintf('Sublight reached ...\n');
        for grabber=grabbers(2:end)
            Screen('StopVideoCapture', grabber);
        end
        
        fprintf('And quarter impulse ahead.\n');
    end
    
    % 카메라를 닫고 최종 통계를 출력:
    for grabber=grabbers
        fprintf('Camera %i : Final framecount = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'GetCurrentFramecount'));
        fprintf('Camera %i : Possible framecount = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'GetFutureMaxFramecount'));
        fprintf('Camera %i : Corrupted frames count = %i\n', grabber, Screen('SetVideoCaptureParameter', grabber, 'GetCorruptFramecount'));
        Screen('CloseVideoCapture', grabber);
    end
    
    if ~dropframes
        fi = 1;
        while 1
            [secs, keyCode] = KbWait; %#ok<ASGLU>
            if keyCode(escape)
                break;
            end
            
            if keyCode(backKey)
                fi = max(1, fi - 1);
            end
            
            if keyCode(forwardKey)
                fi = min(min(texcount), fi + 1);
            end
            
            for i=1:length(grabbers)
                % 프레임그래버에서 새 텍스처를 그립니다.
                Screen('DrawTexture', win(i), camtex(i, fi), [], dstRect);
                
                % pts 출력:
                Screen('DrawText', win(i), sprintf('%.4f', campts(i, fi) - t), 0, 0, [1 0 0]);
                
                % 표시:
                Screen('Flip', win(i), [], [], 1);
            end
        end
    end
    
    % "many open textures" 경고를 피하려면 모든 텍스처를 명시적으로 닫습니다:
    Screen('Close');
    
    % 모든 창을 닫고 남은 디스플레이 리소스를 해제:
    sca;
    Screen('Preference', 'SkipSyncTests', oldsynctests);
catch %#ok<*CTCH>
    % 비상 종료:
    sca;
    Screen('Preference', 'SkipSyncTests', oldsynctests);
    psychrethrow(psychlasterror);
end
