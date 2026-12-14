function PlayMoviesDemo(moviename, hdr, backgroundMaskOut, tolerance, pixelFormat, maxThreads)
% PlayMoviesDemo(moviename [, hdr=0][, backgroundMaskOut][, tolerance][, pixelFormat=4][, maxThreads=-1])
%
% 이 데모는 유효한 moviename 패턴을 받습니다. 예를 들어 moviename=`*.mpg`
% 라고 지정하면 현재 작업 디렉터리에서 이름이 그 패턴과 일치하는 모든
% 동영상을 재생합니다. 예를 들어 `*.mpg` 패턴은 현재 디렉터리의 모든 MPEG
% 파일을 재생합니다.
%
% moviename을 지정하지 않으면 데모가 기본 DualDiscs.mov 데모 동영상을 재생할지,
% 아니면 인터넷에서 스트리밍하는 재생 목록의 여러 동영상을 차례로 재생할지
% 물어봅니다. 이 '멋진'(c) 동영상들은 일상 업무에 유용한 정보를 제공해 줄 수도
% 있습니다.
%
% 이 데모는 영상과 소리를 동기화해 재생하기 위해 자동 비동기 재생을
% 사용합니다. 각 동영상은 끝까지 재생된 뒤 되감아 처음부터 다시 재생됩니다.
% Cursor-Up/Down 키를 누르면 동영상을 일시정지/재개하고 재생 속도를
% 높이거나 낮춥니다. 'c' 키는 마우스 커서 위치 바로 아래 픽셀의 색상 값을
% 알려 주는 마우스 색상 피커를 토글합니다.
%
% 왼쪽/오른쪽 화살표 키는 1초 단위로 건너뜁니다. SPACE 키는 목록의 다음
% 동영상으로 넘어갑니다. ESC 키는 데모를 종료합니다.
%
% 선택적 플래그 'hdr'을 0이 아닌 값으로 지정하면 데모는 온스크린 창이
% HDR-10을 지원하는 디스플레이 장치와 시스템에서 표시된다고 가정하고 HDR
% 모드로 전환하려고 시도합니다. 운영체제+GPU 드라이버+GPU+디스플레이 조합이
% HDR을 지원하지 않으면 데모는 오류와 함께 중단됩니다. 지원하면 동영상이
% HDR-10로 인코딩되었다고 가정하고 적절히 표시하려고 시도합니다. 플래그 1은
% 바로 그 일을 합니다. 플래그 2는 동영상의 EOTF를 수동으로 PQ 유형으로
% 강제합니다. 즉 동영상이 일반적인 Perceptual Quantizer 인코딩을 사용하는
% HDR-10 동영상이라고 가정합니다. 이는 GStreamer 1.18.0보다 오래된 버전이
% 설치되어 GStreamer가 HDR을 완전히 지원하지 못하는 시스템에서 HDR 콘텐츠를
% 재생하고 싶을 때 유용하며, 이 핵(hack)으로 그럭저럭 돌아가게 만들 수
% 있습니다. 또 다른 제약은 반환되는 HDR 메타데이터가 없다는 점이므로, HDR
% 디스플레이가 이를 기대한다면 최상의 품질을 얻지 못합니다. HDR 재생에는
% GStreamer 1.18 이상으로 업그레이드하는 것을 권장합니다.
% 플래그 3 또는 4는 Linux/X11에서만 사용 가능한 대체 HDR 표시 방법을
% 사용하며, 4는 2와 마찬가지로 오래된 GStreamer 버전에 대응하는 같은 핵을
% 적용합니다.
%
%
% 선택적 RGB 색상 벡터 backgroundMaskOut을 지정하면 동영상에서
% backgroundMaskOut과 같거나 가까운 색상의 픽셀을 그릴 때 버립니다. 예를
% 들어 backgroundMaskOut = [1 1 1]은 모든 흰색 픽셀을 버리고,
% backgroundMaskOut = [0 0 0]은 모든 검은색 픽셀을 버리는 식입니다. 선택적
% tolerance 매개변수는 약간의 여유를 허용합니다. 예를 들어 tolerance = 0.01은
% RGB 색 공간에서 backgroundMaskOut 색상까지의 유클리드 거리가 0.01 단위보다
% 작은 모든 픽셀을 버립니다. 배경색 마스킹에는 프래그먼트 셰이더를 지원하는
% 그래픽 카드가 필요하며, 그렇지 않으면 실패합니다.
%
% 선택적 `pixelFormat`을 지정하면 특정 콘텐츠에 최적화된 동영상 재생 방법을
% 선택하는 데 사용됩니다. 유효한 값은 그레이스케일 동영상 재생의 경우 1 또는
% 2이고, GLSL 셰이딩을 지원하는 최신 GPU에서 최적화된 그레이스케일 동영상
% 재생의 경우 7 또는 8입니다. 값 3, 4, 5, 6은 컬러 동영상을 재생합니다. 4가
% 기본값이며, 5 또는 6은 최신 GPU에서 재생 성능을 크게 향상시킬 수 있습니다.
%
% 선택적 `maxThreads`를 지정하면 멀티스레드 비디오 코덱이 재생에 사용할 병렬
% 처리 스레드의 최대 개수를 정의합니다. n으로 설정하면 n개의 스레드를
% 선택하고, 0으로 설정하면 주어진 컴퓨터에 최적의 스레드 수를 자동으로
% 선택하도록 요청합니다. 기본값으로는 코덱별 기본 스레드 수(보통 1개)가
% 사용됩니다.
%

% History:
% 10/30/05  mk  Wrote it.
% 07/17/11  mk  Add support for background pixel color removal via shaders.
%               Code cleanup, dead code removal.
% 04/14/12  mk  Code cleanup, refinements for network video streams.
%               Add useful videos to playlist which are less pathetic than
%               the fairy-tales of the iPhone company.
% 06/30/12  mk  Add 'pixelFormat' parameter, disable pathetic Apple PR
%               videos. Enable cool videos on OSX-64Bit as well.
% 08/03/12  mk  Add 'maxThreads' parameter.
% 06/17/13  mk  Add new (c)ool movies, remove Apple PRopaganda videos, cleanup.

theanswer = [];

if nargin < 1 || isempty(moviename)
    moviename = [];
    theanswer = input('Serious or cool? Type s or c [s/c]? ', 's');
end

if isempty(moviename)
    moviename = '*.mov';
end

if nargin < 2 || isempty(hdr)
    hdr = 0;
end

% 통합 키 이름과 정규화된 색 공간으로 초기화합니다:
PsychDefaultSetup(2);

% 키 매핑을 설정합니다:
space=KbName('SPACE');
esc=KbName('ESCAPE');
right=KbName('RightArrow');
left=KbName('LeftArrow');
up=KbName('UpArrow');
down=KbName('DownArrow');
shift=KbName('RightShift');
colorPicker=KbName('c');

try
    % 회색 배경으로 온스크린 창을 엽니다:
    screen = max(Screen('Screens'));
    PsychImaging('PrepareConfiguration');

    % 기본적으로 특별한 movieOptions는 없습니다:
    movieOptions = [];

    % 사용자가 요청하면 HDR-10 모드로 HDR 디스플레이를 활성화합니다:
    if hdr
        PsychImaging('AddTask', 'General', 'EnableHDR', 'Nits', 'HDR10');

        if hdr == 3 || hdr == 4
            if IsLinux && ~IsWayland
                PsychImaging('AddTask', 'General', 'UseStaticHDRHack');
            else
                warning('hdr settings 3 and 4 unsupported on non-Linux. Ignored.');
            end
        end

        % GStreamer 1.18.0보다 오래된 버전에서 HDR 동영상 재생을 위한 특수
        % 핵입니다. 그 버전들은 HDR-10 영상의 EOTF 전달 함수(14형 PQ, 15형
        % HLG 모두)를 감지하지 못합니다. 사용자가 hdr == 2 플래그를 넘기면
        % 자동 EOTF 감지를 무시하고 항상 14형 EOTF로 가정합니다. 14형은 SMPTE
        % ST-2084 PQ "Perceptual Quantizer"로, 일반적인 HDR-10 동영상
        % 콘텐츠에서 가장 흔히 쓰이는 EOTF입니다.
        % (물론 이 오버라이드를 켜고 SDR 콘텐츠를 재생하면 정말 이상하게
        % 보이므로 시청자 재량껏 사용하세요 ;)):
        if hdr == 2 || hdr == 4
            movieOptions = 'OverrideEOTF=14';
        end
    end

    win = PsychImaging('OpenWindow', screen, [0.5, 0.5, 0.5]);
    [w, h] = Screen('WindowSize', win);
    Screen('Blendfunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
    HideCursor(win);

    shader = [];
    if (nargin > 2) && ~isempty(backgroundMaskOut)
        if nargin < 4
            tolerance = [];
        end
        shader = CreateSinglePassImageProcessingShader(win, 'BackgroundMaskOut', backgroundMaskOut, tolerance);
    end

    % pixelFormat을 지정하지 않으면 기본 pixelFormat을 사용합니다:
    if nargin < 5
        pixelFormat = [];
    end

    % ARM에서는 셰이더 기반 디코딩을 위해 기본 pixelFormat을 6으로 설정합니다.
    % RaspberryPi-4에서 HD 동영상을 재생할 때 느린 2fps와 제대로 된 24fps
    % 재생 사이의 큰 차이를 만들어 줍니다.
    if isempty(pixelFormat) && IsARM && IsLinux
        pixelFormat = 6;
    end

    % maxThreads를 지정하지 않으면 기본 maxThreads를 사용합니다:
    if nargin < 6
        maxThreads = [];
    end

    % 초기 디스플레이를 표시하고 타임스탬프에 동기화합니다:
    Screen('Flip',win);
    iteration = 0;
    abortit = 0;

    % 기본적으로 새 프레임을 기다릴 때 블로킹 대기를 사용합니다:
    blocking = 1;

    % 기본 preload 설정:
    preloadsecs = [];

    if isempty(strfind(moviename, 'http')) %#ok<STREMP>
        % 디렉터리+패턴에서 동영상 파일 전체 목록을 가져옵니다:
        folder = fileparts(moviename);
        if isempty(folder)
            folder = pwd;
        end
        moviefiles = dir(moviename);

        if isempty(moviefiles)
            moviefiles(1).name = [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];
        else
            for i=1:size(moviefiles,1)
                moviefiles(i).name = [ folder filesep moviefiles(i).name ];
            end
        end

        moviecount = size(moviefiles,1);
    else
        moviefiles(1).name = moviename;
        moviecount = 1;
    end

    if strcmpi(theanswer, 'c')
        % 멋진 것들, 웹에서 스트리밍합니다 ;-)
        coolstuff = 1;
        moviefiles = [];

        % 버퍼링용 캐시 디렉터리가 있는지 확인합니다.
        try
            PsychHomeDir('.cache');
        catch
        end

        % Linus Torvalds DebConf 2014 질의응답:
        moviefiles(end+1).name = 'http://meetings-archive.debian.net/pub/debian-meetings/2014/debconf14/webm/QA_with_Linus_Torvalds.webm';
        moviefiles(end).url = 'http://meetings-archive.debian.net/pub/debian-meetings/2014/debconf14/webm/QA_with_Linus_Torvalds.webm';
        moviefiles(end).credits = 'Q & A at DebConf 2014 with Linus Torvalds';

        % MC Hammers의 Can't touch this - 특별 앙상블이 공연:
        moviefiles(end+1).name = 'http://archive.org/download/juniorx3_dancevideo2/juniorx3_dancevideo2.ogv';
        moviefiles(end).url = 'http://archive.org/details/juniorx3_dancevideo2';
        moviefiles(end).credits = 'MC Hammers Can''t touch this - performed by a special ensemble';

        % The Godfather of Soul이 알려 주는 짧은 댄스 수업:
        moviefiles(end+1).name = 'http://archive.org/download/9lines-JamesBrownDancingLessons151/9lines-JamesBrownDancingLessons151.ogv';
        moviefiles(end).url = 'http://archive.org/details/9lines-JamesBrownDancingLessons151';
        moviefiles(end).credits = 'The Godfather of Soul giving quick dance lessons';

        % Randy Pausch의 "마지막 강의":
        moviefiles(end+1).name = 'http://archive.org/download/LastLecturebyRandyPausch/Last_Lecture_by_Randy_Pausch_Sept_2007_MWV.ogv';
        moviefiles(end).url = 'http://archive.org/details/LastLecturebyRandyPausch';
        moviefiles(end).credits = 'Randy Pausch''s Last Lecture "Achieving Your Childhood Dreams"';

        % Linus Torvalds가 핀란드 Aalto 대학교에서 강연:
        moviefiles(end+1).name = 'http://archive.org/download/AaltoTalkWithLinusTorvalds/AaltoTalkWithLinusTorvalds.ogv';
        moviefiles(end).url = 'http://archive.org/details/AaltoTalkWithLinusTorvalds';
        moviefiles(end).credits = 'Linux creator and Millenium prize 2012 winner Linus Torvalds talks at Aalto University Finnland';

        % 재생 목록에 있는 모든 동영상의 수를 셉니다:
        moviecount = size(moviefiles,2);

        if moviecount == 0
            fprintf('Sorry, i do not have any cool movies for your system configuration. Will use boring default movie file.\n');
            moviefiles(1).name = [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];
        end

        % 인터넷에서 동영상을 재생할 때는 새 프레임을 기다리는 데 폴링을
        % 사용합니다. 이렇게 해야 네트워크 연결이 느리거나 지연이 크거나
        % 상태가 나쁠 때 너무 일찍 타임아웃되거나 너무 오래 블록되지 않습니다.
        blocking = 0;
    else
        coolstuff = 0;
    end

    % 재생 속도 기본값은 1입니다:
    rate=1;

    % 기본적으로 마우스 색상 프로버/피커는 없습니다 - 성능에 영향이 있습니다!
    colorprobe = 0;

    % 텍스트 크기를 16픽셀로 선택합니다:
    Screen('TextSize', win, 16);

    % ESC 키를 누를 때까지 실행되는 무한 루프:
    while (abortit<2)
        if coolstuff
            url = moviefiles(mod(iteration, moviecount)+1).url;
            credits = moviefiles(mod(iteration, moviecount)+1).credits;
        end
        moviename = moviefiles(mod(iteration, moviecount)+1).name;
        iteration = iteration + 1;
        fprintf('ITER=%i::', iteration);

        % 동영상이 로딩/프리롤되는 동안 제목을 표시합니다:
        DrawFormattedText(win, ['Loading ...\n' moviename], 'center', 'center', 0, 40);
        Screen('Flip', win);

        % 동영상 파일을 열고 동영상의 기본 정보를 가져옵니다:
        [movie, movieduration, fps, imgw, imgh, ~, ~, hdrStaticMetaData] = Screen('OpenMovie', win, moviename, [], preloadsecs, [], pixelFormat, maxThreads, movieOptions);
        fprintf('Movie: %s  : %f seconds duration, %f fps, w x h = %i x %i...\n', moviename, movieduration, fps, imgw, imgh);
        if imgw > w || imgh > h
            % 비디오 프레임이 창에 들어가기에는 너무 크므로 크기를 창 크기로
            % 정의합니다:
            dstRect = CenterRect((w / imgw) * [0, 0, imgw, imgh], Screen('Rect', win));
        else
            dstRect = [];
        end

        if hdrStaticMetaData.Valid
            fprintf('Static HDR metadata is:\n');
            disp(hdrStaticMetaData);
            ColorGamut = hdrStaticMetaData.ColorGamut %#ok<NOPRT,NASGU>
            fprintf('\n');
            if hdr
                % HDR 모드가 활성화되어 있고 동영상에 HDR-10 정적 메타데이터가
                % 첨부되어 있으면 이를 HDR 디스플레이에도 제공하여, 시각적
                % 동영상 콘텐츠의 재현을 어느 정도 향상시켜 보려는 것입니다:
                PsychHDR('HDRMetadata', win, hdrStaticMetaData);
            end
        end

        i=0;

        % 동영상 재생을 시작합니다. 그러면 실시간 재생 시계와 오디오
        % 트랙(있는 경우)의 재생이 시작됩니다.
        % 'movie'를 재생 속도 = 1, 무한 반복(loop=1), 오디오 음량
        % 1.0 == 100%로 재생합니다.
        Screen('PlayMovie', movie, rate, 1, 1.0);

        t1 = GetSecs;

        % 무한 재생 루프: 비디오 프레임을 가져와 표시합니다...
        while 1
            % 중단을 확인합니다:
            abortit=0;
            [keyIsDown, ~, keyCode] = KbCheck(-1);
            if (keyIsDown==1 && keyCode(esc))
                % 데모 중단 플래그를 설정합니다.
                abortit=2;
                break;
            end

            % 다음 동영상으로 건너뛰기를 확인합니다:
            if (keyIsDown==1 && keyCode(space))
                % while 루프를 빠져나갑니다. 그러면 다음 동영상을 불러옵니다...
                break;
            end

            % 재생이 활성화되어 있고 동영상에 실제 비디오 트랙이 있을 때만
            % (imgw와 imgh > 0) 비디오 이미지를 가져오고 그립니다:
            if ((abs(rate)>0) && (imgw>0) && (imgh>0))
                % 현재 재생 시간과 소리에 맞춰 동영상의 다음 프레임을 가져옵니다.
                % tex는 양수 Texture 핸들이거나, 블로킹 모드가 아닐 때
                % (blocking == 0) 아직 새 프레임이 준비되지 않았으면 0입니다.
                % 무언가 잘못되어 재생을 멈춰야 하면 -1입니다:
                tex = Screen('GetMovieImage', win, movie, blocking);

                % 유효한 Texture가 반환되었나요?
                if tex < 0
                    % 아니요. 그리고 오류 때문에 앞으로도 반환되지 않을
                    % 것입니다. 재생 루프를 중단합니다:
                    break;
                end

                if tex == 0
                    % 폴링 대기 중에는 새 프레임이 없습니다(blocking == 0).
                    % 잠시만 잠들고 다시 시도합니다.
                    WaitSecs('YieldSecs', 0.005);
                    continue;
                end

                % 새 Texture를 화면에 즉시 그립니다:
                Screen('DrawTexture', win, tex, [], dstRect, [], [], [], [], shader);

                % 동영상 정보를 그리지만 필요할 때만 합니다. HDR 모드에서는 첫
                % 프레임에서만 텍스트를 한 번 그리고 나중에는 프레임버퍼를
                % 지우지 않습니다. 왜냐하면 텍스트 그리기는 상당히 비용이 많이
                % 드는 작업이라 높은 fps 재생을 저해할 수 있기 때문입니다.
                if colorprobe || (~hdr && fps < 30) || (i == 0)
                    DrawFormattedText(win, ['Movie: ' moviename ], 'center', 20, 0);
                    if coolstuff
                        DrawFormattedText(win, ['Original URL: ' url '\n\n' credits], 'center', 60, 0);
                    end
                end

                if colorprobe
                    % 마우스 아래의 픽셀을 스크린샷으로 가져옵니다:
                    [xm, ym] = GetMouse(win);
                    mouseposrgb = Screen('GetImage', win, OffsetRect([0 0 1 1], xm, ym), 'drawBuffer', 1);
                    if hdr
                        DrawFormattedText(win, sprintf('RGB at cursor position (%f, %f): (%f, %f, %f) nits.\n', xm, ym, mouseposrgb), 0, 50, [100 100 0]);
                    else
                        DrawFormattedText(win, sprintf('RGB at cursor position (%f, %f): (%f, %f, %f).\n', xm, ym, mouseposrgb), 0, 50, [1 1 0]);
                    end

                    % 작은 노란색 커서 점을 그립니다:
                    [~, mi] = max(mouseposrgb);
                    switch (mi)
                        case 1
                            cursorcolor = [0, 200, 200];
                        case 2
                            cursorcolor = [200, 0, 200];
                        case 3
                            cursorcolor = [200, 200, 0];
                    end
                    Screen('DrawDots', win, [xm, ym], 3, cursorcolor);
                end

                % 화면을 가능한 한 빨리 갱신합니다:
                if hdr
                    % 이미징 파이프라인 - 프레임버퍼 지우기를 건너뛰어 정보
                    % 텍스트를 첫 프레임에서만 그리고 오버헤드를 줄입니다:
                    Screen('Flip', win, [], 1);
                else
                    % 이미징 파이프라인을 실질적으로 사용하지 않는 일반 모드.
                    % flip 완료 대기를 건너뛰어 fps를 좀 더 짜냅니다:
                    Screen('Flip', win, [], [], 1);
                end

                % Texture를 해제합니다:
                Screen('Close', tex);
                
                % 프레임 카운터:
                i=i+1;
            end

            % 추가 키보드 확인...
            if (keyIsDown==1 && keyCode(right))
                % 동영상 시간을 1초 앞으로 이동합니다:
                Screen('SetMovieTimeIndex', movie, Screen('GetMovieTimeIndex', movie) + 1);
            end

            if (keyIsDown==1 && keyCode(left))
                % 동영상 시간을 1초 뒤로 되감습니다:
                Screen('SetMovieTimeIndex', movie, Screen('GetMovieTimeIndex', movie) - 1);
            end

            if (keyIsDown==1 && keyCode(up))
                % 재생 속도를 1만큼 높입니다.
                if (keyCode(shift))
                    rate=rate+0.1;
                else
                    KbReleaseWait;
                    rate=round(rate+1);
                end
                Screen('PlayMovie', movie, rate, 1, 1.0);
            end

            if (keyIsDown==1 && keyCode(down))
                % 재생 속도를 1만큼 낮춥니다.
                if (keyCode(shift))
                    rate=rate-0.1;
                else
                    KbReleaseWait;
                    rate=round(rate-1);
                end
                Screen('PlayMovie', movie, rate, 1, 1.0);
            end

            if (keyIsDown==1 && keyCode(colorPicker))
                % 색상 프로버/피커를 토글합니다:
                colorprobe = 1 - colorprobe;
                % 디바운스:
                KbReleaseWait(-1);
            end
        end

        telapsed = GetSecs - t1;
        fprintf('Elapsed time %f seconds, for %i frames. Average framerate %f fps.\n', telapsed, i, i / telapsed);

        Screen('Flip', win);
        KbReleaseWait;

        % 완료. 재생을 중지합니다:
        Screen('PlayMovie', movie, 0);

        % 동영상 객체를 닫습니다:
        Screen('CloseMovie', movie);
    end

    % 커서를 다시 표시합니다:
    ShowCursor(win);

    % 화면을 닫습니다.
    sca;

    % 완료.
    return;
catch %#ok<*CTCH>
    % 오류 처리: 모든 창과 동영상을 닫고 모든 리소스를 해제합니다.
    sca;
    rethrow(lasterror); %#ok<LERR>
end
