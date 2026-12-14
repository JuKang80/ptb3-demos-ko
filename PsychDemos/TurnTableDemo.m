function TurnTableDemo(wavfilename, wavfilenames)
% TurnTableDemo - 내 안의 DJ를 키워 주는 가상 턴테이블.
%
% 사용법:
%
% TurnTableDemo([wavfilename][, wavfilenames])
%
% 무료 샘플 루프는 다음에서 다운로드할 수 있습니다:
%
% http://www.musicradar.com/news/tech/free-music-samples-download-loops-hits-and-multis-217833/66/1
%
% 해당 파일들을 홈 디렉터리 아래 'Music/'이라는 하위 폴더에 설치하세요. 또는 이
% 데모의 두 번째 호출 매개변수 'wavfilenames'로 .wav 오디오 파일 이름 셀 배열을
% 지정해 키보드의 여러 이펙트 키에 사용할 오디오 샘플 루프로 쓸 수 있습니다.
%
% 선택적 첫 번째 매개변수 'wavfilename'은 가상 턴테이블에서 재생할 .wav 오디오
% 파일의 이름을 정의합니다.
%
% 키와 기능:
%
% ESCape = 데모 종료.
% space  = 턴테이블 음소거/음소거 해제.
% 왼쪽 SHIFT = 키를 누르고 있는 동안 턴테이블을 일시적으로 음소거.
% 'r' = 턴테이블의 회전식(rotational) 스크래치 제어와 선형(linear) 제어 전환.
% 아무 키 = 연결된 사운드 샘플 루프를 한 번 재생(one-shot).
% 아무 키 + 왼쪽 ALT = 연결된 샘플 루프를 연속 반복 재생.
% 아무 키 + 오른쪽 SHIFT = 해당 샘플 루프의 연속 반복 재생 중지.
%
% 턴테이블 안에 마우스 커서를 둔 채 마우스 버튼을 누르거나(터치 태블릿 포함),
% 터치스크린에서 턴테이블 안의 화면을 손가락으로 터치하면 턴테이블을 수동으로
% "스크래치" 제어합니다. 그렇지 않으면 턴테이블이 스스로 회전합니다.
%
% Griffin PowerMate 노브나 호환 입력 장치가 연결되어 있다면 그 다이얼로 가상
% 턴테이블을 움직여 더 만족스러운 스크래치 경험을 할 수 있습니다!
%
% 내 안의 DJ를 깨우세요!
%

% History:
% 18-Oct-2013  mk  Written, but not released.
% 10-Apr-2016  mk  Revamped, tweaked, PowerMate support added.
% 14-Apr-2016  mk  Bug fixes.

% 가상 턴테이블의 모의 RPM:
rpm = 30;

% 사용자 입력을 실제 턴테이블처럼 회전식으로 처리할까요? 아니면 선형으로.
rotational = 1;

% 통합 키코드, 시작 검사, 정규화된 색공간:
PsychDefaultSetup(2);

escape = KbName('ESCAPE');
rotateToggle = KbName('r');
leftmuteButton = KbName('LeftShift');
togglemuteButton = KbName('space');
repeatOnKey = KbName('LeftAlt');
repeatOffKey = KbName('RightShift');

%% 사운드 샘플 루프에 키 매핑 정의:

% F1-F10 기능 키:
for i=1:10
    key(i) = KbName(sprintf('F%i', i));
end

% 키 a - z:
for i=11:11+25
    key(i) = KbName(sprintf('%s', char('a' + i - 11)));
end

% 키 1 - 9:
for i=11+25+1:11+25+1+8
    key(i) = KbName(sprintf('%s', char('1' + i - 11 - 25 - 1)));
end

%% 디스플레이 초기화:

% 검은 "투명" 배경으로 창을 엽니다:
win = PsychImaging('OpenWindow', 0, [0, 0, 0, 0]); %, [0, 0, 1024, 1024], [], [], [], [], []); %, kPsychGUIWindow);

% 오디오 스크래칭이 시각 피드백과 동기화되도록 기본 오디오 업데이트 타이밍을
% 비디오 리프레시 타이밍에 고정합니다:
prefetchSecs = Screen('GetFlipInterval', win);

% 턴테이블의 활성 영역을 계산합니다:
[xc, yc] = RectCenter(Screen('Rect', win));
turntableradius = min(xc, yc);

% 'tabletex'에 멋진 "회전하는 턴테이블" 이미지를 설정합니다:
tabletex = Screen('OpenOffscreenwindow', win, [0,0,0,0], [0, 0, 2*turntableradius, 2*turntableradius]);
Screen('FillOval', tabletex, [0.1,0.1,0.1]);
Screen('FillOval', tabletex, [1,1,0], CenterRect([0 0 200 200], Screen('Rect', tabletex)));
Screen('TextSize', tabletex, 24);
DrawFormattedText(tabletex, 'FUNK  +  BABY!\nScratch Me!', 'center', 'center', [1 0 0]);
Screen('FillOval', tabletex, [1,1,1], CenterRect([0 0 20 20], Screen('Rect', tabletex)));

% 입력이 없으면 기본 사운드 파일을 사용합니다:
if nargin < 1 || isempty(wavfilename)
    wavfilename = [ PsychtoolboxRoot 'PsychDemos' filesep 'SoundFiles' filesep 'funk.wav'];
end

% 파일 시스템에서 WAV 파일을 읽습니다:
[y, freq] = psychwavread(wavfilename);
wavedata = y';
nrchannels = size(wavedata,1); % 행 수 == 채널 수.

% 항상 2채널 스테레오 출력을 보장합니다. 왜냐하면 일부 저가형 및 임베디드
% 사운드카드는 1채널이 아니라 2채널만 지원하고, 데모에서 견고하게 동작해야 하기
% 때문입니다.
if nrchannels < 2
    wavedata = [wavedata ; wavedata];
end

numSamples = size(wavedata, 2);

% 파일 이름이 주어졌나요?
if nargin < 2
    wavfilenames = [];
end

if isempty(wavfilenames)
    % 소리 파일이 주어지지 않았습니다. 기본 사운드를 불러옵니다:
    samplesassigned = 0;
    
    % 좋은 샘플 루프 세트가 있나요?
    baseSampleDir = [PsychHomeDir 'Music/musicradar-funk-samples/'];
    if exist([baseSampleDir '80bpm loops/Guitar/'], 'dir')
        sounddir = [ baseSampleDir '80bpm loops/Guitar/' ];
        wavfilenames = appendNewWavFileNames(wavfilenames, sounddir);
        samplesassigned = 1;
    end
    
    if exist([baseSampleDir '80bpm loops/Bass/'], 'dir')
        sounddir = [ baseSampleDir '80bpm loops/Bass/' ];
        wavfilenames = appendNewWavFileNames(wavfilenames, sounddir);
        samplesassigned = 1;
    end

    if exist([baseSampleDir 'BonusBeats/80BPM/'], 'dir')
        sounddir = [ baseSampleDir 'BonusBeats/80BPM/' ];
        wavfilenames = appendNewWavFileNames(wavfilenames, sounddir);
        samplesassigned = 1;
    end
    
    % 이런 용도로는 거의 쓸모없는 지루한 기본 세트로 폴백합니다:
    if ~samplesassigned
        sounddir = [ PsychtoolboxRoot 'PsychDemos' filesep 'SoundFiles' filesep ];
        wavfilenames = appendNewWavFileNames(wavfilenames, sounddir);
        warning('Could not find a dedicated set of suitable sound sample loops for this demo. Using default samples - This will suck!'); %#ok<WNTAG>
    end
end

nfiles = length(wavfilenames);

% 단순함을 위해 항상 2채널로 초기화합니다:
nrchannels = 2;

% 리샘플링 함수가 있나요?
if exist('resample') %#ok<EXIST>
    % 있음: 목표 샘플링 주파수를 44100 Hz로 선택하고 필요하면 리샘플링합니다:
    freq = 44100;
    doresample = 1;
else
    % 없음. 실제 재생에는 주파수가 가장 높은 wav 파일의 주파수를 선택합니다.
    % 주파수가 다른 wav 파일은 리샘플링할 수 없으므로 너무 빠르게 또는 느리게
    % 재생됩니다:
    % freq 초기화:
    freq = 0;
    doresample = 0;
end

% 사운드 드라이버의 기본 초기화를 수행합니다:
InitializePsychSound;

% 모든 사운드 파일을 읽고, 읽은 사운드파일마다 동적 오디오 버퍼를 하나씩
% 만들어 채웁니다:
buffer = [];
j = 0;

for i=1:nfiles
    try
        % 읽을 수 없는 사운드 파일을 만나도 중단하지 않도록 합니다. 이는
        % try-catch 절로 처리됩니다...
        [audiodata, infreq] = psychwavread(char(wavfilenames(i)));
        dontskip = 1;
    catch
        fprintf('Failed to read and add file %s. Skipped.\n', char(wavfilenames(i)));
        dontskip = 0;
        psychlasterror
        psychlasterror('reset');
    end
    
    if dontskip
        j = j + 1;
        
        if doresample
            % 리샘플링 지원. 필요한지 확인합니다:
            if infreq ~= freq
                % 목표 주파수 'freq'로 리샘플링해야 합니다:
                fprintf('Resampling from %i Hz to %i Hz... ', infreq, freq);
                audiodata = resample(audiodata, freq, infreq);
            end
        else
            % Matlab/Octave 버전이 리샘플링을 지원하지 않음:
            % 최종 재생 주파수를 찾은 최대 주파수에 맞추고 모든 파일이
            % 일치하기를 바랍니다...
            freq = max(infreq, freq);
        end
        
        [samplecount, ninchannels] = size(audiodata); %#ok<*ASGLU>
        audiodata = repmat(transpose(audiodata), nrchannels / ninchannels, 1);
        
        buffer(end+1) = PsychPortAudio('CreateBuffer', [], audiodata); 
        [fpath, fname] = fileparts(char(wavfilenames(j)));
        fprintf('Filling audiobuffer handle %i with soundfile %s ...\n', buffer(j), fname);
    end
end

% 사용 가능한 사운드 수를 다시 계산합니다:
nfiles = length(buffer);

% 기본 오디오 장치 []를 기본 모드 [](== 재생 전용), 지연 클래스 0(0 == 저지연 모드
% 아님), 주파수 freq, nrchannels 사운드 채널로 엽니다. 오디오 장치의 핸들을
% 반환합니다:
try
    % 원하는 'freq' 주파수로 시도합니다:
    pamaster = PsychPortAudio('Open', [], 1+8, 0, freq, nrchannels);
catch %#ok<*CTCH>
    % 실패. 장치가 제안하는 기본 주파수로 재시도합니다:
    fprintf('\nCould not open device at wanted playback frequency of %i Hz. Will retry with device default frequency.\n', freq);
    fprintf('Sound may sound a bit out of tune, ...\n\n');
    
    psychlasterror('reset');
    pamaster = PsychPortAudio('Open', [], 1+8, 0, [], nrchannels);
end

% 마스터의 masterVolume을 설정합니다. 이 볼륨 설정은 연결된 모든 사운드 장치에
% 적용됩니다. 듣는 사람의 귀를 터뜨리지 않도록 0.5로 설정합니다...
PsychPortAudio('Volume', pamaster, 0.5);

% 사운드 재생용 슬레이브 오디오 장치(+1)를 마스터와 같은 주파수, 채널 수 등으로
% 두 개 만듭니다. 마스터에 연결합니다. 마스터의 같은 사운드 채널(실제로는 같은
% 단일 채널)에 연결되므로 두 장치의 오디오 출력이 서로 섞입니다:
patable1 = PsychPortAudio('OpenSlave', pamaster);

% 마스터의 모든 채널에 연결된 실제 슬레이브 장치 1개를 엽니다:
for i=1:1
    pahandle(i) = PsychPortAudio('OpenSlave', pamaster);
end

% 오디오 데이터 'wavedata'로 오디오 재생 버퍼를 채웁니다:
prefetchCnt = ceil(prefetchSecs * freq * 10);
PsychPortAudio('FillBuffer', patable1, wavedata(:, 1:prefetchCnt));

% 키 매핑과 변수를 설정합니다:
playhead = prefetchCnt + 1;
oldangle = [];
visangle = 0;
oldkc = [];
KbReleaseWait;
GetMouse(win);

% 진짜 실시간으로!
Priority(MaxPriority(win));
ListenChar(-1);

% 마스터를 시작하고 시작될 때까지 기다립니다. 세션이 끝날 때까지 마스터를
% 중지하지 않습니다.
PsychPortAudio('Start', pamaster, 0, 0, 1);

% PowerMate가 있나요? 있으면 턴테이블용으로 사용합니다.
powermate = PsychPowerMate('Open');

% 오디오 재생을 즉시 시작합니다. 무한 반복:
oldsecs = GetSecs;
PsychPortAudio('Start', patable1, 0);
muteTurntable1 = 0;
oldTableVolume = PsychPortAudio('Volume', patable1);

try
    
    % 턴테이블 루프: ESCape 키를 누를 때까지 실행됩니다:
    while 1
        %% 마우스 위치와 키 상태 조회:
        [xm,ym,buttons] = GetMouse(win);
        [isdown, secs, keycode] = KbCheck; %#ok<ASGLU>
        
        %% 턴테이블 처리/에뮬레이션:
        
        % 마지막 오디오 푸시 이후 경과 시간을 계산합니다:
        dT = secs - oldsecs;
        dT = min(dT, prefetchSecs * 2);
        oldsecs = secs;
        
        % ESCape 키가 눌리면 중단합니다:
        if keycode(escape)
            break;
        end
        
        % 'r' 키로 회전식 구동과 선형 구동을 전환합니다:
        if keycode(rotateToggle)
            keycode(rotateToggle) = 0;
            rotational = ~rotational;
            KbReleaseWait;
        end
        
        % 음소거 키는 턴테이블의 오디오 신호를 음소거하거나 해제합니다:
        if keycode(togglemuteButton)
            keycode(togglemuteButton) = 0;
            muteTurntable1 = ~muteTurntable1;
            if muteTurntable1
                oldTableVolume = PsychPortAudio('Volume', patable1, 0);
            else
                PsychPortAudio('Volume', patable1, oldTableVolume);
            end
            
            KbReleaseWait;
        end

        if ~isempty(powermate)
            % PowerMate 버튼 상태와 회전 각도("클릭" 단위)를 조회합니다:
            [pmbutton, angle] = PsychPowerMate('Get', powermate);

            % 첫 번째 버튼은 마우스 첫 번째 버튼과 실제 PowerMate 버튼의 "or"이므로
            % 마우스 버튼을 누르거나 PowerMate 노브를 누르면 "스크래치"가
            % 트리거됩니다:
            buttons(1) = buttons(1) | pmbutton;

            % 클릭을 도로 변환합니다:
            angle = angle * 3.8298;
            radius = 0;
        else
            % "턴테이블" 회전 중심 기준으로 위치를 해석합니다:
            x = xm - xc;
            y = ym - yc;

            % 턴테이블 내 반지름, 즉 중심까지의 거리를 계산합니다:
            radius = norm([x,y]);

            % 진정한 회전식 구동인가요?
            if rotational
                % 예: 턴테이블 기준 손가락 각도, 즉 턴테이블의 회전 각도를
                % 계산합니다:
                angle = (atan2(y,x) * 180 / pi) + 180;
            else
                % 아니요: 세로 y 위치로 "각도"를 가짜로 만듭니다:
                angle = ym;
            end
        end

        % 마우스 커서나 손가락이 턴테이블 안, 즉 반지름 안에 있고 터치패드를
        % 누르고 있나요?
        %if (keycode(leftmuteButton) || any(buttons)) && (radius < turntableradius)
        if (any(buttons)) && (radius < turntableradius)
            % 예: 사용자의 스크래치/움직임에 따라 소리를 구동합니다:
            
            % 이전 샘플링의 유효한 이전 각도가 있나요?
            if ~isempty(oldangle)
                % 있음. 마지막 샘플링 이후 손가락 움직임의 각도 변화량을
                % 계산합니다:
                delta = angle - oldangle;
            else
                % 없음. 턴테이블이 정지해 있다고 가정합니다:
                delta = 0;
            end
            
            % 현재 각도로 oldangle을 갱신합니다:
            oldangle = angle;
            
            % 360도 -> 0도 전환 시 래핑 처리:
            if delta > 180
                delta = delta - 360;
            elseif delta < -180
                delta = delta + 360;
            end
        else
            % 아니요: 턴테이블이 분당 rpm 회전으로 스스로 돕니다:
            oldangle = [];
            delta = 360 * (rpm / 60) * dT;
            
            if 0 && (radius < turntableradius)
                mcx = round(xc + radius * cos((angle + delta - 180) / 180 * pi));
                mcy = round(yc + radius * sin((angle + delta - 180) / 180 * pi));
                SetMouse(mcx, mcy, win);
            end
        end
        
        % 각도 변화량을 회전량으로 바꾼 다음, 초당 freq 샘플과 초당 rpm/60 회전을
        % 기준으로 deltaSamples로 변환합니다:
        deltaSamples = (delta / 360) * (freq / (rpm / 60));
        
        % 샘플링 구간의 시작과 끝을 계산합니다:
        startfetch = playhead;
        endfetch   = playhead + ceil(deltaSamples);
        
        % 적절한 출력 샘플 레이트로 리샘플링할 구간 내 샘플 위치를 계산합니다
        % (대략적으로):
        samplepos  = 1 + mod(floor(linspace(startfetch, endfetch, floor(dT * freq))), numSamples);
        
        % 드라이버에 넣을 'pushdata' 샘플을 만듭니다:
        pushdata = wavedata(:, samplepos);
        
        % 현재 재생 위치를 갱신합니다(다음 루프 반복용):
        playhead = mod(endfetch, numSamples);
        
        % 음소거 키를 누르고 있으면 신호를 무음으로 만듭니다:
        if keycode(leftmuteButton)
            pushdata = zeros(size(pushdata));
        end
        
        % 스트리밍 버퍼 리필을 수행합니다. 버퍼 크기보다 많이 넣지 않는 한 나머지는
        % 드라이버가 알아서 처리합니다. 첫 번째 반환 인자는 버퍼 언더플로 플래그이며,
        % 여기서 if 문에서 확인합니다:
        if PsychPortAudio('FillBuffer', patable1, pushdata, 1)
            % 오, 언더플로 플래그가 0이 아니었군요 -> 언더플로! 좋은 시작점으로
            % 다시 맞춥니다:
            PsychPortAudio('Stop', patable1);
            fprintf('Oops, underflow! Recovering...\n');
            PsychPortAudio('FillBuffer', patable1, zeros(nrchannels, prefetchCnt));
            PsychPortAudio('Start', patable1, 0);
        end
        
        % 사실감을 위한 눈요기:
        visangle = visangle + delta;
        Screen('DrawTexture', win, tabletex, [], [], visangle);
        Screen('Flip', win, [], [], 0);
        
        repeatOff = keycode(repeatOffKey);
        repeatOn  = keycode(repeatOnKey);
        
        keycode(leftmuteButton)  = 0;
        keycode(repeatOffKey) = 0;
        keycode(repeatOnKey) = 0;
        
        %% 키보드 기반 샘플 트리거:
        if isdown
            % 예. 반응합니다:
            
            % 먼저 키보드 디바운싱:
            filterkc = oldkc;
            oldkc = find(keycode);
            keycode(filterkc) = 0;
            
            % 다음 키 매핑:
            kc = find(keycode); %#ok<MXFND>
            kc = min(kc);
            if ~isempty(kc)
                kc = find(key == kc);
            end
            
            if ~isempty(kc)
                % 배열 'key'의 키(F1~F10 또는 문자 키)가 눌렸습니다.
                % 오디오 버퍼 핸들에 매핑합니다:
                kc = mod(kc - 1, nfiles) + 1;
                %fprintf('KEY %s pressed: Playing buffer %i\n', KbName(min(find(keyCode))), buffer(kc)); %#ok<MXFND>
                
                if repeatOff
                    % 반복 재생 중지가 요청되었습니다.
                    stopkc = min(find(activekc == kc)); %#ok<MXFND>
                    if ~isempty(stopkc)
                        PsychPortAudio('Stop', pahandle(stopkc), 3, 0, 1);
                        activekc(stopkc) = 0; %#ok<*AGROW>
                    end
                else
                    % 단일 재생 또는 반복 재생이 요청되었습니다.
                    % 유휴 상태인 첫 번째 오디오 슬레이브 장치를 찾습니다:
                    while 1
                        mydev = [];
                        ac = 0;
                        for i=1:length(pahandle)
                            % 현재 재생 상태를 조회합니다:
                            s = PsychPortAudio('GetStatus', pahandle(i));
                            ac = ac + s.Active;
                            if ~s.Active && isempty(mydev)
                                % 유휴 상태입니다. 이것을 사용합니다!
                                mydev = i;
                            end
                        end
                        
                        %fprintf('Load: %i of %i active.\n', ac, length(pahandle));
                        
                        if ~isempty(mydev)
                            break;
                        end
                        
                        % 모든 장치가 사용 중입니다. 즉석에서 새로 만듭니다:
                        mydev = PsychPortAudio('OpenSlave', pamaster);
                        pahandle(end+1) = mydev; %#ok<AGROW>
                        activekc(end+1) = 0;
                    end
                    
                    PsychPortAudio('FillBuffer', pahandle(mydev), buffer(kc));
                    reps = 1;
                    
                    % 무한 재생을 트리거할까요?
                    if repeatOn
                        reps = 0;
                        activekc(mydev) = kc;
                    end
                    
                    PsychPortAudio('Start', pahandle(mydev), reps);
                end
            end
        else
            oldkc = [];
        end
        
        % 다음 업데이트 루프 반복...
    end
    
    % 표준 스케줄링:
    Priority(0);

    % 애플리케이션에 표준 키보드 입력:
    ListenChar(0);

    % PowerMate가 있으면 닫습니다:
    if ~isempty(powermate)
        PsychPowerMate('Close', powermate);
    end

    % 모든 동적 오디오 버퍼를 삭제합니다:
    PsychPortAudio('DeleteBuffer');
    
    % 엔진을 닫고 종료합니다.
    PsychPortAudio('Close');
    
    % 온스크린 창을 닫습니다:
    sca;
    
    % 완료.
    fprintf('Demo finished, bye!\n\n');
    
    return;
    
catch
    Priority(0);
    ListenChar(0);
    PsychPortAudio('DeleteBuffer');
    PsychPortAudio('Close');
    sca;
    if ~isempty(powermate)
        PsychPowerMate('Close', powermate);
    end
    psychrethrow(psychlasterror);
end

% 메인 함수 끝.
end

% 도우미: 디렉터리 'sounddir'의 모든 .wav 파일을 'wavfilenames'의 .wav 파일
% 이름 목록에 추가합니다:
function wavfilenames = appendNewWavFileNames(wavfilenames, sounddir)
    infilenames = dir( [ sounddir '*.wav' ] );
    infilenames.name;

    for i=1:length(infilenames)
        wavfilenames{end+1} = [ sounddir infilenames(i).name ]; %#ok<AGROW>
    end
end
