function SimpleHDRLinuxStereoDemo(imfilename)
% SimpleHDRLinuxStereoDemo([imfilename]) - 호환되는 HDR 스테레오 디스플레이
% 환경에서 HDR 이미지를 불러와 표시합니다.
%
% 아무 키나 누르면 데모가 종료됩니다.
%
% 'imfilename' - 불러올 HDR 이미지 파일 이름(선택). 생략하면 Matlab에
% 기본으로 포함된 표준 HDR 데모 이미지를 불러오며, 기본 데모 이미지가
% 없으면 중단합니다. 현재는 '.hdr' RGBE 이미지만 지원합니다.
%
% 설명은 SimpleHDRDemo를 참고하세요. 같은 데모이지만, Linux 전용
% PsychImaging task로 활성화되는 특별한 Linux hack을 통해
% Linux + X11에서 스테레오(입체)로 표시합니다.
%
% PsychImaging('AddTask', 'General', 'UseStaticHDRHack', hdrMeta);
%
% 자세한 설명, 배경 정보, 설정 방법은 PsychImaging 도움말의
% 'UseStaticHDRHack' 항목을 참고하세요.
%

% History:
%
% 18-Dec-2020   mk  Written. Derived from SimpleHDRDemo.

if ~IsLinux || IsWayland
    fprintf('Sorry, this demo only works on Linux/X11, not under Wayland or other operating systems.\n');
    return;
end

% Psychtoolbox-3에서 실행 중인지 확인합니다. 그렇지 않으면 중단합니다.
% 지원되는 모든 운영체제에서 키보드 입력에 통일된 키 이름을 사용합니다.
% 예전 0-255 8비트 색상 관례가 아닌 정규화된 색상 범위를 사용합니다:
PsychDefaultSetup(2);

% imfilename이 제공되었나요?
if nargin < 1 || isempty(imfilename)
    % 아니면: 기본으로 포함된 OpenEXR 샘플 이미지 중 하나를 시도합니다:
    imfilename = [PsychtoolboxRoot 'PsychDemos/OpenEXRImages/Desk.exr'];
end

% imfilename이 존재하나요?
if ~exist(imfilename, 'file')
    error('Specified HDR image file does not exist under path %s.', imfilename);
end

% HDR 파일을 읽고 오류가 나면 중단합니다. HDRRead가 인식하는 파일
% 형식이어야 합니다:
[img, info] = HDRRead(imfilename);

% 메타데이터를 표시합니다:
disp(info);

% 표시할 화면을 찾습니다. 번호가 가장 큰 화면을 HDR 디스플레이라고
% 가정하고 선택합니다:
screenid = max(Screen('Screens'));

% 정리(cleanup) 함수를 설정합니다. 스크립트 종료(오류 또는 사용자 중단)
% 때문에 변수 'canary'가 스코프를 벗어나면 디스플레이를 닫는 "sca"가
% 호출됩니다:
canary = onCleanup(@sca);

% 이 데모 세션 전체 동안 사용할 정적 HDR 메타데이터를 정의합니다:
hdrMeta.MetadataType = 0;
hdrMeta.MinLuminance = 0.050;
hdrMeta.MaxLuminance = 600;
hdrMeta.ColorGamut = [0.6400, 0.3000, 0.1500, 0.3127 ; 0.3300, 0.6000, 0.0600, 0.3290];

% img를 원본 색공간(source colorspace)에서 마스터링 디스플레이용으로
% 정의된 디스플레이 색공간으로 변환합니다. info.ColorGamut은 이미지
% 파일에서 파싱한 색 영역(color gamut)이거나, 이미지 파일 형식
% 명세에서 요구하는 기본 색 영역입니다:
[foo, img] = ConvertRGBSourceToRGBTargetColorSpace(info.ColorGamut, hdrMeta.ColorGamut, img);

switch info.format
    case 'rgbe'
        % HACK: Radiance 단위를 nits로 근사하기 위해 179.0을 곱합니다.
        % 엄밀히 정확하지는 않지만 데모용으로 충분히 괜찮은 그림을
        % 얻을 수 있습니다. Radiance 이미지에서 179를 곱하는 이유는
        % 'help HDRRead'를 참고하세요.
        % 이 형식은 항상 RGB이며 처리할 alpha channel이 없습니다.
        img = img * 179;

    case 'openexr'
        % pixel 값을 nits 단위로 바꾸는 알려진 배율이 있을까요?
        % 그렇지 않으면 그냥 그대로 두는 것이 가장 좋습니다.
        if info.sampleToNits > 0
            % alpha channel이 아니라 RGB channel만 배율을 적용합니다.
            img(:,:,1:3) = img(:,:,1:3) * info.sampleToNits;
        end

    otherwise
        error('Unknown image format. Do not know how to convert into units of Nits.');
end

% 이미지의 최대 휘도와 최대 평균 휘도를 계산해 할당합니다:
[maxFALL, maxCLL] = ComputeHDRStaticMetadataType1ContentLightLevels(img);
hdrMeta.MaxFrameAverageLightLevel = maxFALL;
hdrMeta.MaxContentLightLevel = maxCLL;

% HDR 디스플레이에서 HDR 모드의 double-buffered 전체 화면 onscreen
% 스테레오 창을 검은 배경색으로 엽니다. 색상 값은 nits 단위로
% 지정합니다. 표시는 HDR10 표준을 따르므로, 색공간은 BT2020이고
% SMPTE ST-2084 PQ encoding으로 디스플레이를 구동하며, 출력 색 신호는
% 10bpc 정밀도입니다. 듀얼 디스플레이 또는 side-by-side 단일 디스플레이
% 스테레오 구성을 사용합니다:
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'EnableHDR', 'Nits', 'HDR10'); %, 'Dummy');
PsychImaging('AddTask', 'General', 'UseStaticHDRHack', hdrMeta);
win = PsychImaging('OpenWindow', screenid, 0, [], [], [], 4);
HideCursor(win);

% (선택적) 'floatprecision' 플래그를 2로 설정해 이미지 배열에서
% 32bpc 단일 정밀도 부동소수점 Texture를 만듭니다.
% texid = Screen('MakeTexture', win, img, [], [], 2);
%
% 아니면 HDR 표시 모드에서는 'floatprecision' 플래그를 생략해도
% 기본값이 2이므로 그냥 이렇게만 해도 됩니다:
texid = Screen('MakeTexture', win, img);

% 간단한 애니메이션을 위한 이미지의 가변 회전 각도:
rotAngle = 0;

% 통계용 프레임 카운터:
framecounter = 0;

% retrace에 동기화하기 위한 초기 Flip:
vbl = Screen('Flip', win);
tstart = vbl;

% 애니메이션 루프: 키를 누를 때까지 회전하는 HDR 이미지를 표시합니다:
while ~KbCheck
    % 왼쪽 눈 자극을 그립니다:
    Screen('SelectStereoDrawBuffer', win, 0);

    % 지정한 회전 각도로 HDR texture를 창 중앙에 그립니다:
    Screen('DrawTexture', win, texid, [], [], rotAngle);

    % bounding box가 [left,top,right,bottom] = [500 500 600 600]이고
    % 색상 값이 [R, G, B] = [300 nits, 300 nits, 0 nits]인 2D 채워진
    % 타원을 그립니다. 즉 300 nits의 노란색 타원입니다:
    Screen('FillOval', win, [300 300 0], [500 500 600 600]);

    % 오른쪽 눈 자극을 그립니다:
    Screen('SelectStereoDrawBuffer', win, 1);

    % 지정한 회전 각도로 HDR texture를 창 중앙에 그립니다:
    Screen('DrawTexture', win, texid, [], [], rotAngle);

    % bounding box가 [left,top,right,bottom] = [520 500 620 600]이고
    % 색상 값이 [R, G, B] = [300 nits, 300 nits, 0 nits]인 2D 채워진
    % 타원을 그립니다. 즉 300 nits의 노란색 타원입니다. 아주 약간의
    % 스테레오 효과를 주기 위해, 그 외에는 동일한 왼쪽 눈 자극보다
    % 왼쪽으로 40pixel 이동했습니다:
    Screen('FillOval', win, [300 300 0], [460 500 560 600]);

    % 다음 수직 retrace에 갱신된 HDR framebuffer를 표시합니다:
    vbl = Screen('Flip', win, vbl);

    % 조금 더 흥미롭게 보이도록 회전 각도를 늘립니다:
    rotAngle = rotAngle + 0.1;

    % 프레임 수를 셉니다:
    framecounter = framecounter + 1;
end

% 끝났습니다. 모든 texture를 해제하고 창을 모두 닫고 종료합니다:
sca;

% 통계를 출력합니다:
duration = vbl - tstart;
averagefps = framecounter / duration;
fprintf('Displayed %i stereo-frames in %f seconds, for an average framerate of %f fps.\n', framecounter, duration, averagefps);
fprintf('Bye bye!\n');
