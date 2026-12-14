function AudioTunnel3DDemo
% AudioTunnel3DDemo -- 서로 다른 음원이 달린 터널을 걸어 통과하는 듯한 착각을
% OpenAL로 만들어 내는 아주 대략적인 원시 데모입니다.
%
% 이 데모가 제대로 들리려면 잘 설정된 다중 스피커 시스템이나 매우 좋은
% 헤드폰과 매우 좋은 사운드카드가 필요하고, 여기에 운과 주변의 호의까지
% 더해져야 합니다.
%
% Matlab용 OpenAL은 현재 일부 플랫폼에서만 지원되므로, 이 데모는 오류와 함께
% 곧바로 중단될 수도 있습니다.
%


walkthroughduration = 15;
walkspeed = -6;
zcorridorlength = abs( walkspeed * walkthroughduration );
nsources = 5;

% 키 매핑을 설정합니다. ESC 키를 누르면 중단하고, Space 키를 누르면
% 음원의 자동 이동과 사용자 마우스 조작 이동을 전환합니다:
KbName('UnifyKeynames');
space = KbName('space');
esc = KbName('ESCAPE');

% 디버그 레벨 2로 OpenAL 하위 시스템을 기본 출력 장치에서 초기화합니다:
InitializeMatlabOpenAL(2);

% 사운드 buffer 하나를 생성합니다:
buffers = alGenBuffers(nsources);

% 오류가 있는지 확인합니다:
alGetString(alGetError)

% 인상적인 소리를 좀 불러와 봅니다...
sounddir = [PsychtoolboxRoot 'PsychDemos/SoundFiles/'];
soundfiles = dir([sounddir '*.wav']);

% 청취자의 속도: z축을 따라 곧장 걸어갑니다:
alListenerfv(AL.VELOCITY, [0, 0, walkspeed]);

% 청취자의 시작 위치는 복도 맨 앞입니다:
startpos = - 1.5 * zcorridorlength;
if walkspeed < 0
     startpos = -startpos;
end

alListenerfv(AL.POSITION, [0, 0, startpos]);

if IsOSX
    alcASASetListener(ALC.ASA_REVERB_ON, 1);
    alcASASetListener(ALC.ASA_REVERB_QUALITY, ALC.ASA_REVERB_QUALITY_Max);
    alcASASetListener(ALC.ASA_REVERB_ROOM_TYPE, ALC.ASA_REVERB_ROOM_TYPE_Cathedral);
end

% 사운드 source를 생성합니다:
sources = alGenSources(nsources);

perm = randperm(nsources);

for i=1:nsources
    % 다음 사운드 파일 이름을 순서대로(round-robin) 배정합니다:
    soundname = [sounddir soundfiles(mod(perm(i), length(soundfiles))+1).name];
    
    % 불러옵니다...
    [mynoise freq]= psychwavread(soundname);
    
    % 변환합니다...
    mynoise = int16(mynoise * 32767);

    % 사운드 벡터의 데이터로 사운드 buffer를 채웁니다. AL에 이 데이터가
    % 16 bpc 모노 형식이고 전체 길이는 length(mynoise)*2바이트이며, freq Hz의
    % 샘플링 레이트로 재생된다고 알려 줍니다. AL은 buffer를 불러올 때 이
    % 데이터를 장치의 기본 샘플링 레이트와 형식으로 다시 샘플링합니다.
    alBufferData( buffers(i), AL.FORMAT_MONO16, mynoise, length(mynoise)*2, freq);

    % buffer를 source에 연결합니다. 이제 source가 buffer의 소리 데이터를 재생합니다.
    alSourceQueueBuffers(sources(i), 1, buffers(i));

    % source를 반복 재생(looping)으로 전환합니다. 중지할 때까지 buffer를
    % 계속 반복해서 재생합니다.
    alSourcei(sources(i), AL.LOOPING, AL.TRUE);

    % 방출 볼륨을 100%, 즉 gain 1.0으로 설정합니다:
    alSourcef(sources(i), AL.GAIN, 1);

    alSourcef(sources(i), AL.CONE_INNER_ANGLE, 30);
    alSourcef(sources(i), AL.CONE_OUTER_ANGLE, 270);
    alSource3f(sources(i), AL.DIRECTION, 0, 0, 1);

    % 위치를 설정합니다. z 방향으로는 가지런히 줄지어 있고, x,y 방향은
    % +/- 5미터 범위 안에서 무작위로 배치합니다:
    %     theta = rand * 2 * pi;
    %     x = cos(theta) * 2;
    %     y = sin(theta) * 2;

    y = 0;
    x = mod(i,2) * 8 - 4;
    % zcorridorlength미터 길이의 사운드 복도를 따라 nsources개의 음원을
    % 같은 간격으로 배치하며, 첫 번째 음원은 z == 0에 둡니다.
    z = (i-1) * (zcorridorlength / nsources);
    alSource3f(sources(i), AL.POSITION, x, y, z);

    % 음원 자체는 공간에서 정지해 있습니다:
    alSource3f(sources(i), AL.VELOCITY, 0, 0, 0);
    
    if IsOSX
        % 음원이 방 안에서 반향(reverb)되는 소리를 냅니다:
        alcASASetSource(ALC.ASA_REVERB_SEND_LEVEL, sources(i), 0.5);
    end
end

% 이 source들의 재생을 시작합니다:
alSourcePlayv(nsources, sources);

% 3D 사운드 애니메이션 루프입니다. ESC 키를 누를 때까지 실행됩니다:
manual = 0;
tstart = GetSecs;
zposition = startpos;

while 1
    % 키보드를 확인합니다:
    [isdown dummy, keycode]=KbCheck;
    if isdown
        if keycode(esc)
            break;
        end

        if keycode(space)
            % 마우스 조작과 자동 이동을 전환합니다:
            manual=1-manual;
            KbReleaseWait;
        end
    end
    
    if manual
        % 마우스를 확인합니다:
        [xm ym]=GetMouse;
        walkspeed=(ym-500)/100;
    end

    t = GetSecs;
    telapsed = t - tstart;
    tstart = t;
    tdistance = telapsed * walkspeed;
    zposition = zposition + tdistance;
    alListenerfv(AL.POSITION, [0, 0, zposition]);
    fprintf('Z=%f\n', zposition);

    % 다른 프로세스에 CPU를 양보하기 위해 10밀리초 동안 쉽니다:
    WaitSecs(0.01);
end

% 모든 source의 재생을 중지합니다:
alSourceStopv(length(sources), sources);

for i=1:nsources
    % 사운드 buffer를 분리합니다:
    alSourcei(sources(i), AL.BUFFER, 0);
end

% 잠시 기다립니다:
WaitSecs(0.1);

% buffer를 삭제합니다:
alDeleteBuffers(nsources, buffers);

% 잠시 기다립니다:
WaitSecs(0.1);

% source를 삭제합니다:
alDeleteSources(nsources, sources);

% 잠시 기다립니다:
WaitSecs(0.1);

% OpenAL을 종료합니다:
CloseOpenAL;

% 끝났습니다. 안녕히 계세요.
return;
