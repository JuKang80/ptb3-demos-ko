function ImagingStereoMoviePlayer(moviefile, stereoMode, imaging, anaglyphmode, screenid, hdr, topBottom)
% 사용법: ImagingStereoMoviePlayer(moviefile [, stereoMode=8][, imaging=1][, anaglyphmode=0][, screenid=max][, hdr=0][, topBottom=0])
%
% 스테레오 영화를 재생하는 최소한의 동영상 플레이어입니다. 'moviefile' 파일에서
% 영화를 읽습니다. 각 영화 프레임의 왼쪽 절반은 왼쪽 눈 이미지여야 하고, 오른쪽
% 절반은 오른쪽 눈 이미지여야 합니다.
%
% 'stereoMode'는 표시 방식이며 기본값은 모드 8(빨강-파랑 Anaglyph)입니다.
% 'imaging'을 1로 설정하면 스테레오 표시에 Psychtoolbox imaging pipeline을
% 사용하므로, anaglyph 스테레오의 gain을 설정하거나 더 발전된 anaglyph 알고리즘을
% 활용할 수 있습니다.
%
% stereoMode 103은 VR HMD에서 스테레오 표시를 활성화합니다.
%
% 'anaglyphmode'는 imaging이 활성화된 상태에서 anaglyph 알고리즘 종류를
% 선택할 수 있게 합니다:
%
% 0 = 표준 anaglyphs.
% 1 = 회색(Gray) anaglyphs.
% 2 = 반색(Half-color) anaglyphs.
% 3 = 최적화 색상(Optimized color) anaglyphs.
% 4 = 전체 색상(Full color) anaglyphs.
%
% 더 자세한 설명과 참고 자료는 "help SetAnaglyphStereoParameters"를 보십시오.
%
% 'screenid'는 대상 디스플레이 화면의 Screen id입니다(멀티 디스플레이 환경).
% 기본적으로 id가 가장 큰 화면을 사용합니다.
%
% 선택 플래그 'hdr'을 0이 아닌 값으로 지정하면, 이 데모는 온스크린 창이
% HDR-10을 지원하는 디스플레이 장치와 시스템에 표시된다고 가정하고 HDR 모드
% 전환을 시도합니다. 운영체제+gpu 드라이버+gpu+디스플레이 조합이 HDR을
% 지원하지 않으면 데모는 오류와 함께 중단됩니다. 그렇지 않으면 영화가 HDR-10
% 인코딩이라고 가정하고 적절히 표시하려고 합니다. 플래그 1은 이 동작만 수행합니다.
% 플래그 2는 영화의 EOTF를 수동으로 PQ 타입으로 강제합니다. 즉, 영화가 일반적인
% Perceptual Quantizer 인코딩을 사용한 HDR-10 영화라고 가정합니다. 이는 GStreamer
% 1.18.0보다 오래된 버전이 설치된 시스템에서 HDR 콘텐츠를 재생할 때 유용합니다.
% 해당 GStreamer는 HDR을 완전히 지원하지 않지만 이 해킹으로 어느 정도 재생이
% 가능할 수 있습니다. 또 다른 제약은 반환되는 HDR 메타데이터가 없다는 점이므로,
% HDR 디스플레이가 이를 기대한다면 최상의 품질을 얻지 못할 수 있습니다.
% HDR 재생에는 GStreamer 1.18 이상으로 업그레이드하는 것이 권장됩니다.
% 'stereoMode'가 4 또는 5이면 Linux/X11에서만 제공되는 대체 HDR 표시 방식을
% 사용해 듀얼 디스플레이 HDR을 재생합니다. 현재 다른 운영체제에서는 지원되지
% 않으며, HDR 재생을 위한 단일 디스플레이 스테레오만 사용할 수 있습니다.
%
% 'topBottom' 선택 플래그를 1로 설정하면 영화가 상하(top-bottom) 인코딩이라고
% 가정하고 그에 맞게 처리합니다. 그렇지 않으면 좌우(left-right) 인코딩이라고
% 가정합니다.
%
%
% 왼쪽 이미지는 화면 중앙에 고정되며, 오른쪽 이미지의 위치는 마우스 커서를
% 움직여 양눈 간 거리(inter-eye distance)에 맞게 정렬할 수 있습니다.
%
% 아무 키나 누르면 플레이어가 종료됩니다.

% History:
% 11.11.2007 Written (MK)
% 17.06.2013 Cleaned up (MK)
% 30.09.2015 Add VR HMD support. (MK)
% 18.12.2020 Add HDR support. (MK)
% 18.04.2024 Add handling of top-bottom encoded movies. (MK)

AssertOpenGL;

if nargin < 1
    error('You must at least provide the name of the movie file for stereo pair.');
end

if nargin < 2
    stereoMode = [];
end

if isempty(stereoMode)
    stereoMode = 8;
end

if nargin < 3
    imaging = [];
end

if isempty(imaging)
    imaging = 1;
end

if nargin < 4
    anaglyphmode = [];
end

if isempty(anaglyphmode)
    anaglyphmode = 0;
end

if nargin < 5
    screenid = [];
end

if isempty(screenid)
    screenid = max(Screen('Screens'));
end

if nargin < 6 || isempty(hdr)
    hdr = 0;
end

if nargin < 7 || isempty(topBottom)
    topBottom = 0;
end

% 기본적으로 특별한 movieOptions는 없습니다:
movieOptions = [];

if imaging
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');

    if stereoMode == 103
        PsychVRHMD('AutoSetupHMD', 'Stereoscopic', 'NoTimingSupport NoTimestampingSupport DebugDisplay');
        stereoMode = -1;
    end

    % 사용자가 요청하면 HDR-10 모드로 HDR 표시를 활성화합니다:
    if hdr
        PsychImaging('AddTask', 'General', 'EnableHDR');

        if ismember(stereoMode, [4, 5])
            if IsLinux && ~IsWayland
                PsychImaging('AddTask', 'General', 'UseStaticHDRHack');
            else
                warning('HDR stereoMode 4/5 for dual-display HDR unsupported on non-Linux. Ignored.');
            end
        end

        % GStreamer 1.18.0보다 오래된 버전에서 HDR 동영상을 재생하기 위한 특별한 해킹입니다.
        % 해당 버전은 HDR-10 영상의 EOTF 전달 함수를 감지하지 못합니다(타입 14 PQ, 타입 15 HLG 모두).
        % 사용자가 hdr == 2 플래그를 넘기면 자동 EOTF 감지를 무시하고 항상 타입 14 EOTF로
        % 가정합니다. 타입 14는 SMPTE ST-2084 PQ "Perceptual Quantizer"이며, 일반적인
        % HDR-10 영화 콘텐츠에서 가장 흔히 쓰이는 EOTF입니다.
        % (물론 이 override를 켠 상태로 SDR 콘텐츠를 재생하면 매우 이상하게 보이므로
        % 시청자의 재량이 필요합니다 ;)):
        if hdr == 2
            movieOptions = 'OverrideEOTF=14';
        end
    end

    [win, winRect] = PsychImaging('OpenWindow', screenid, 0, [], [], [], stereoMode);
else
    [win, winRect] = Screen('OpenWindow', screenid, 0, [], [], [], stereoMode);
end
modestr = [];

if imaging
    % 색상 gain을 설정합니다. 선택한 anaglyph 모드에 따라 달라집니다:
    switch stereoMode
        case 6,
            SetAnaglyphStereoParameters('LeftGains', win,  [1.0 0.0 0.0]);
            SetAnaglyphStereoParameters('RightGains', win, [0.0 0.6 0.0]);
        case 7,
            SetAnaglyphStereoParameters('LeftGains', win,  [0.0 0.6 0.0]);
            SetAnaglyphStereoParameters('RightGains', win, [1.0 0.0 0.0]);
        case 8,
            SetAnaglyphStereoParameters('LeftGains', win, [0.4 0.0 0.0]);
            SetAnaglyphStereoParameters('RightGains', win, [0.0 0.2 0.7]);
        case 9,
            SetAnaglyphStereoParameters('LeftGains', win, [0.0 0.2 0.7]);
            SetAnaglyphStereoParameters('RightGains', win, [0.4 0.0 0.0]);
        otherwise
            %error('Unknown stereoMode specified.');
    end

    if stereoMode > 5 && stereoMode < 10
        switch anaglyphmode
            case 0,
                % 기본 anaglyph이므로 할 일이 없습니다...
                modestr = 'Standard anaglyphs';
            case 1,
                SetAnaglyphStereoParameters('GrayAnaglyphMode', win);
                modestr = 'Gray anaglyph rendering';
            case 2,
                SetAnaglyphStereoParameters('HalfColorAnaglyphMode', win);
                modestr = 'Half color anaglyph rendering';
            case 3,
                SetAnaglyphStereoParameters('OptimizedColorAnaglyphMode', win);
                modestr = 'Optimized color anaglyph rendering';
            case 4,
                SetAnaglyphStereoParameters('FullColorAnaglyphMode', win);
                modestr = 'Full color anaglyph rendering';
            otherwise
                error('Invalid anaglyphmode specified!');
        end

        overlay = SetAnaglyphStereoParameters('CreateMonoOverlay', win);
        Screen('TextSize', overlay, 24);
        DrawFormattedText(overlay, ['Loading file: ' moviefile ], 0, 25, [255 255 0]);
    end
end

% 초기 Flip:
Screen('Flip', win);

% 영화 파일을 열고 재생을 시작합니다:
[movie, movieduration, fps, imgw, imgh, ~, ~, hdrStaticMetaData] = Screen('OpenMovie', win, moviefile, [], [], [], [], [], movieOptions);
fprintf('Movie: %s  : %f seconds duration, %f fps, w x h = %i x %i...\n', moviefile, movieduration, fps, imgw, imgh);

if hdrStaticMetaData.Valid
    fprintf('Static HDR metadata is:\n');
    disp(hdrStaticMetaData);
    ColorGamut = hdrStaticMetaData.ColorGamut %#ok<NOPRT,NASGU>
    fprintf('\n');
    if hdr
        % HDR 모드가 활성화되어 있고 영화에 HDR-10 정적 메타데이터가 첨부되어
        % 있으면, 이를 HDR 디스플레이에도 전달해 영상 재현 품질이 어느 정도
        % 개선되기를 기대합니다:
        PsychHDR('HDRMetadata', win, hdrStaticMetaData);
    end
end

Screen('PlayMovie', movie, 1, 1, 1);

% 마우스를 디스플레이 중앙에 위치시킵니다:
[x , y] = RectCenter(winRect);
SetMouse(x, y, win);

% 마우스 커서를 숨깁니다:
HideCursor(screenid);

% 변수를 초기화합니다:
tex = 0;
imgrect = [];

if ~isempty(modestr)
    Screen('FillRect', overlay, [0 0 0 0]);
    DrawFormattedText(overlay, ['File: ' moviefile '\nOpmode: ' modestr], 0, 25, [255 255 0]);
end

try
    % 재생 루프: 키를 누르거나 오류가 날 때까지 실행합니다:
    while ~KbCheck && tex~=-1
        % 영화에서 다음 이미지를 가져옵니다:
        tex = Screen('GetMovieImage', win, movie, 1);

        % 그릴 유효한 이미지인가요?
        if tex>0
            % 마우스 위치를 조회합니다:
            x = GetMouse(win);

            % 첫 프레임 크기를 기준으로 그리기 영역을 설정합니다:
            if isempty(imgrect)
                imgrect = Screen('Rect', tex);
                if topBottom
                    imglrect = [0, 0, RectWidth(imgrect), RectHeight(imgrect)/2];
                    imgrrect = [0, RectHeight(imgrect)/2, RectWidth(imgrect), RectHeight(imgrect)];
                else
                    imglrect = [0, 0, RectWidth(imgrect)/2, RectHeight(imgrect)];
                    imgrrect = [RectWidth(imgrect)/2, 0, RectWidth(imgrect), RectHeight(imgrect)];
                end
                sf = min([RectWidth(winRect)/RectWidth(imglrect) , RectHeight(winRect)/RectHeight(imglrect)]);
                dstrect = ScaleRect(imglrect,sf,sf);
            end

            % 왼쪽 눈 이미지는 영화 텍스처의 왼쪽 절반입니다:
            Screen('SelectStereoDrawBuffer', win, 0);
            Screen('DrawTexture', win, tex, imglrect, CenterRect(dstrect, winRect));

            Screen('SelectStereoDrawBuffer', win, 1);
            % 오른쪽 이미지는 마우스 위치를 중심으로 그립니다. 마우스가 이미지
            % 오프셋을 제어합니다:
            Screen('DrawTexture', win, tex, imgrrect, CenterRectOnPoint(dstrect, x, y));

            % 다음 retrace에 표시합니다:
            Screen('Flip', win);

            % 이전 이미지 텍스처를 해제합니다:
            Screen('Close', tex);
            tex = 0;
        end
        % 다음 프레임...
    end

    % 재생이 끝났습니다:

    % 마우스 커서를 표시합니다:
    ShowCursor(screenid);

    % 영화를 중지하고 닫습니다:
    Screen('PlayMovie', movie, 0);
    Screen('CloseMovie', movie);

    % 화면을 닫습니다:
    sca;

    return;
catch %#ok<CTCH>
    sca;
    psychrethrow(psychlasterror);
end
