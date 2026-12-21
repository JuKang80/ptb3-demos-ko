function MinimumMotionExp(writeResult)
% MinimumMotionExp([writeResult=0])
%
% 최소 운동(minimum motion) 휘도 측정(Anstis and Cavanagh). 빠르고 정밀하며
% 1 Hz 또는 1 cpd 정도의 낮은 조건에서도 잘 작동합니다. 선택적인 gamma 파일
% 입력을 지원하거나 기본값을 사용하는 독립 실행 스크립트입니다.
%
% Cavanagh, MacLeod and Anstis (1987)의 사인파 최소 운동 자극을 사용해
% 중심와(foveal) 또는 중심와 밖(extrafoveal)의 적/녹 및 청/녹 등휘도점
% (equiluminance)을 측정하며, 여기서는 바람개비(windmill) 형태로 그립니다.
%
% 테스트 자극의 한 성분은 회전 사인파(rotary sine wave)로, 한 형광체
% (phosphor)의 마루(peak)가 다른 형광체의 골(trough)과 일치합니다. 이는
% 공간과 시간 모두에서 cosine 위상으로 반위상(counterphase) 변조됩니다.
% "휘도 미끼(luminance lure)" 격자는 공간 및 시간 직교 위상(sine phase)으로
% 더해집니다. 자극은 두 형광체의 상대 휘도에 따라 시계 방향 또는 반시계
% 방향 운동으로 보입니다. 두 형광체 강도의 비율은 마우스로 조정합니다.
% 등휘도점은 운동 방향이 바뀌는 정확한 지점이며, 그 지점에서는 운동이
% 반위상 깜박임(counterphase flicker)으로 바뀝니다. 사용자는 적색 형광체
% 휘도를 녹색 기준으로, 청색 형광체 휘도를 녹색 기준으로, 또는 청색 형광체
% 휘도를 적색 기준으로 측정할지 선택합니다. 보고되는 값은 각 형광체가 최대
% 강도일 때의 형광체 휘도 비율입니다. 조정 중에는 자극의 평균 색도와 휘도가
% 일정하게 유지됩니다.
%
% 자극은 CLUT 애니메이션(팔레트 모드)으로 생성됩니다. BPP가 0이 아니면
% DVI 영상 출력이 CRS BitsPlusPlus 장치 또는 DataPixx/ViewPixx 장치를 통해
% 모니터로 전달된다고 가정하여 변조 깊이를 세밀하게 제어하고 그에 따른 휘도
% 추정 정밀도를 얻습니다. 그렇지 않으면 BPP를 0으로 설정합니다. 어느 경우든
% Psychophysics Toolbox 3와 Matlab 7.4 이상(또는 Octave 3.2 이상)이 필요합니다.
%
% 참고: 결과 파일 쓰기는 기본적으로 비활성화되어 있지만, 선택 인자
% 'writeResult'에 1을 넘기면 "프로덕션 환경"에서 활성화할 수 있습니다.
%
% 이 스크립트는 UCSD의 Don MacLeod가 기여했습니다. Mario Kleiner가 지원되는
% 모든 운영체제에서 이식 가능하도록, 그리고 속도를 최적화하도록 수정했습니다.
%

% History:
% 03/03/08  Initial checking by MK on behalf of Don MacLeod.
% 12/20/09  Add support for VPixx DataPixx. (MK)
% 08/19/12  Use PsychImaging CLUT mapping mode instead of moglClutBlit().
%           This simplifies code somewhat. (MK)

clc;

disp('============================ Minimum Motion Windmill ==============================================')
disp('==A fast, precise, versatile and eternally fascinating photometric technique for the computer age==');
fprintf('\n');

% 결과 파일을 실제로 쓰려면 writeResult를 1로 설정합니다.
if nargin < 1 || isempty(writeResult)
    % PTB 데모로 실행할 때 쓰기를 막기 위해 기본값은 == 0입니다.
    writeResult = 0;
end

useBPPString = input('Do you want to use the Bits++ box or DataPixx/ViewPixx for stimulation [y/n]? ', 's');
if strcmpi(useBPPString, 'y')
    BPP = 1;  % CLUT 모드에서 고정밀 디스플레이 장치를 사용합니다.
else
    BPP = 0;  % 일반 8 bpc 그래픽 카드를 사용합니다.
end

if (writeResult > 0) && ~exist('data','dir')
    mkdir(data);  % 하위 디렉터리가 없으면 생성합니다
end

% Psychtoolbox-3에서 실행되지 않으면 스크립트를 중단합니다:
AssertOpenGL;

% 모든 운영체제에서 공통 키 매핑을 사용하고, 종료 키로 escape 키를 정의합니다:
KbName('UnifyKeyNames');
escape = KbName('ESCAPE');

%***************************************************
%           -- Gamma 보정 준비 --
% __________________________________________________
% 역 gamma 테이블을 정의합니다... 참고로 PTB가 gamma 테이블이라고 부르는 것은
% 이 테이블입니다. 항목은 강도(intensity)로 인덱스되는 비디오 신호 레벨입니다.
GAMMA = 2.7;

if BPP
    disp('Using CRS Bits++ in Bits++ CLUT mode or DataPixx/ViewPixx in L48 mode.')
    GTBLENGTH = 65536;
else
    disp('Using standard graphics card with 8 bpc framebuffer.')
    GTBLENGTH = 256;
end

disp('For default gamma compensation (gamma = 2.7), just hit enter at the following prompt: ');
invgammafilename = input...
    (['File with Nx3 InvGammaTablevariable listing the video outputs (0 to'...
    num2str(GTBLENGTH) ') producing r,g,b intensities ~ row index; will  add .mat extension)'...
    '\nOr, for default gamma compensation (gamma = ' num2str(GAMMA) '), just hit enter: '], 's');

if (~isempty(invgammafilename))
    eval(['load ' invgammafilename '.mat -mat']);
else
    if BPP
        InvGammaTable=  repmat(   floor((GTBLENGTH-.01)*(linspace(0,1,GTBLENGTH)'.^(1/GAMMA))), 1,3); % 0:65535 정수 항목
    else
        InvGammaTable=  repmat(   (linspace(0,1,GTBLENGTH)'.^(1/GAMMA)), 1,3); % 0~1로 정규화된 항목
    end
end

%***************************************
%       -- 매개변수 설정 --
% ______________________________________

nblocks =input('Number of settings per condition: ');
subjectsname = input('Name of subject (only internal use!): ','s');
fname = input('File name prefix for storing new data (relative to data subdirectory, will  add .mat and .txt extensions):  ','s');
sectorspercycle = 80;  % 사이클당 섹터 수. 보통 20개 정도면 충분하며, 256항목 Clut에서는 254가 한계입니다(1은 배경, 256은 주시점)
ncycles = 18;   % 바람개비 조각 수. cpd 단위 공간 주파수는 sectorspercycle/(pi*(안쪽/바깥쪽 직경 평균))입니다
% ...또는 공간 주파수를 먼저 정의해 ncycles를 유도하거나, 이 값들과/또는 drift rate를 조건에 따라 다르게 설정할 수도 있습니다.
% 자극을 한 번만 그려 두고 프레임별 색상만 바꿔 반복하려면 ncycles가 정수여야 합니다.
DateOfExperiment = date; %#ok<*NASGU>
MAXCOL = 1; % 팔레트 rgb 강도 값은 0에서 MAXCOL 범위입니다
ADAPTRGB = MAXCOL*[ 0.5000  0.31   0.24 ]
lurecontrast = 0.08; % 미끼의 Michelson 대비. 정밀도에는 .05, 쉽게 포착하려면 더 크게 설정
% CRT용 합리적인 추정값으로, 최대 등에너지 백색의 절반이며 형광체 강도
% 0~1 척도 기준입니다. 또는 입력을 요청하거나 보유한 색 보정값 등을
% 사용할 수 있습니다. 팔레트 항목은 gamma 테이블을 참조하기 전에 아래에서
% 최대 1로 정규화합니다.
% 이 스크립트에서 조건에 따라 달라지는 매개변수는 innerdiameter, outerdiam, whichluminance(r/g:1, b/g:2, b/r:3)입니다
conditionset = [ 11 15 3; 0 2 3]; 
nconds = size(conditionset, 1);
disp('condition-dependent parameters in this script: innerdiameter, outerdiam, whichluminance (r:1, b:2, both:3); values, 1 row per condition  are');
conditionset
VIEWDIST = 40; % cm
SCREENCM = 40; % 모니터에서 전체 화면 이미지의 가로 길이(cm).... Iiyama 모니터는 40
disp('Spatial dimensions displayed and quoted assume that monitor screen width = viewing distance; if not, modify constants in script.')
disp('Move trackball or mouse leftward if motion is clockwise, rightward if anticlockwise, to find the balance point.');
disp('Hit escape to save and quit early; to register a setting, press any other keyboard key or a mouse button. Setting is acknowledged by a beep');
disp('Press any key to continue...'); % PTB 경고/자극 화면으로 덮어쓰지 않도록
pause;

%***************************************************
% -- BitsPlusPlus 초기화 / gamma 테이블 설치, 화면 상수 설정 --
% -- BPP인 경우 실제 gamma 보정은 아래 currentcols를 정의할 때 이루어집니다 --
% __________________________________________________

try
    % 표시할 화면 선택: 보통과 마찬가지로 보조 디스플레이를 자극 표시 화면으로 가정합니다:
    screenid = max(Screen('Screens')); %   일반적인 추정 % 1+BPP; % BPP가 2번 화면에 있는 2화면 구성이라면

    % 현재 그래픽 카드 gammatable을 백업하여 세션 종료 시 복원할 수 있게 합니다:
    BackupCluts(screenid);

    % imaging pipeline을 준비합니다:
    PsychImaging('PrepareConfiguration');
    
    % 자극 표시에 Bits++를 사용할까요?
    if BPP
        % 메인 애니메이션 루프에서 Flip 이후 "dontclear"가 더 효율적이도록
        % 가상 프레임버퍼를 추가합니다:
        PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');

        % Bits++ 또는 DataPixx/Viewpixx 모드용 PTB 내장 설정 코드를 사용합니다:
        % 이 코드는 그래픽 카드에 항등(identity) gammatable을 로드하여 Bits++
        % T-Lock 코드가 변형 없이 통과되도록 합니다. 또한
        % Screen('LoadNormalizedGammatable', ...)로 Bits++ / DataPixx CLUT의
        % 자동 업데이트를 활성화합니다. PTB가 CLUT를 적절한 T-Lock 코드로 자동
        % 변환하여 매 Screen('Flip')마다 프레임 최상단 줄에 그리거나,
        % DataPixx/ViewPixx에 대해 동등한 동작을 수행합니다.
        useDPIXXString = input('Do you want to use the DataPixx box instead of Bits++ box for stimulation [y/n]? ', 's');
        if strcmpi(useDPIXXString, 'y')
            PsychImaging('AddTask', 'General', 'EnableDataPixxL48Output');
        else
            PsychImaging('AddTask', 'General', 'EnableBits++Bits++Output');
        end
    else
        % 8bpc, 256슬롯 clut을 사용하는 CLUT mapping으로 CLUT 애니메이션을 활성화합니다:
        PsychImaging('AddTask', 'AllViews', 'EnableCLUTMapping');        

        % gamma 보정을 위해 InvGammaTable을 그래픽 카드에 즉시 로드합니다:
        Screen('LoadNormalizedGammaTable', screenid, InvGammaTable);
    end

    % Bits+/Datapixx/일반 CLUT 애니메이션에 맞는 기본 배경과 imaging pipeline
    % 설정으로 화면 창을 엽니다:
    wptr = PsychImaging('OpenWindow', screenid);
    
    % "color wheel"의 모습을 정의하는 "index color image"를 그릴
    % 오프스크린 창을 엽니다:
    [offwptr,screenRect] = Screen('OpenOffscreenWindow',wptr, 0); % 오프스크린 창 열기

    % 배경색으로 초기 디스플레이 상태를 명확히 설정하기 위해 첫 Flip을 수행합니다:
    Screen('Flip', wptr);
    
    % 화면 주사율(refresh rate) 간격의 지속 시간을 조회합니다: 엄밀히는 두 Flip 사이의
    % 최소 가능 시간 간격이지만, 몇 가지 특수한 프레임 순차 스테레오 설정을
    % 제외한 모든 설정에서 화면 주사율(refresh rate) 간격의 지속 시간과 같습니다:
    flipinterval = Screen('GetFlipInterval',wptr);
    
    driftratehz = 2      % hz
    ASSUMEDREFRESHRATE = 1/flipinterval %#ok<*NOPRT> % 가정한 refresh rate
    period = 1/driftratehz; % 초
    nframes = round(ASSUMEDREFRESHRATE*period); % 사이클당 프레임(수직 귀선) 수
    if mod(ASSUMEDREFRESHRATE,driftratehz)
        warning('Drift period is not a multiple of monitor refresh interval: rounding'); %#ok<*WNTAG> % 매 프레임을 새로 그리면 피할 수 있음
        fprintf('Stipulated drift rate: %f Hz, actual %f Hz\n', driftratehz, 1/(flipinterval*nframes));
    end
    
    % 마우스 커서를 숨깁니다:
    HideCursor;
    
    % 디스플레이 크기를 계산합니다:
    Width=RectWidth(screenRect);
    Height=RectHeight(screenRect);
    ppd=(Width/2)/(atan(SCREENCM/2/VIEWDIST) * 180.0 / pi); % 화면 가로 기준 평균 픽셀/도. Iiyama 1280x1024 기준 40cm에서 24 ppd
    BACKINDEX = 1;  % 배경용 Clut 인덱스

    %***************************************************
    %           -- 조건을 예약하고 실험 시작 --
    % __________________________________________________
    datalist = [];
    for i=1:nblocks % conditionset 목록에 대한 조건 인덱스 목록을 무작위 순서로 생성합니다
        condindex(:,i)=randperm(nconds)'; %#ok<*AGROW> % =(1:nconds);%
    end
    
    % 나중에 사용할 행렬들을 미리 할당하여 Matlab 처리 속도를 높입니다:
    rphosvals = zeros(nframes, 256);
    gphosvals = zeros(nframes, 256);
    bphosvals = zeros(nframes, 256);
    currentdvivals = zeros(256,3);

    % 실시간 우선순위로 전환합니다:
    Priority(MaxPriority(wptr));
    
    NTrials=nblocks*nconds;
    % nblocks = 조건당 설정 수
    % nconds = 조건 수
    for trial = 1:nblocks*nconds  % 각 'trial'은 하나의 설정으로 끝납니다
        inrad = conditionset(condindex(trial),1)/2; % 첫 번째 조건 의존 매개변수는 안쪽 지름입니다
        outrad = conditionset(condindex(trial),2)/2;
        whichluminance = conditionset(condindex(trial),3);
        keyisdown = 0; keycode=0;
        disp(['Trial ' ,num2str(trial),' of ', num2str(NTrials)]);
        disp(['Outer Radius: ', num2str(outrad), 'degrees,  Mean spatial frequency in cpd: ', num2str(ncycles/(outrad+inrad)/pi)])

        % 테스트 자극용 시공간 cosine, 미끼용 sine을 계산합니다
        sectorindex = 1:sectorspercycle; % 고리(annulus) 안의 섹션 인덱스
        spacesine = sin(2*pi*sectorindex./sectorspercycle);
        spacecosine = cos(2*pi*sectorindex./sectorspercycle);
        frameindex = 1:nframes; % 자극 시간 프레임 인덱스
        timesine = sin(2*pi*frameindex./nframes);
        timecosine = cos(2*pi*frameindex./nframes);
        stsine = timesine'*spacesine;       % 휘도 미끼 진폭, 시공간 정지 사인파
        stcosine = timecosine'*spacecosine; % 테스트 진폭, 시공간 정지 cosine 파
        luredeltas(:,:,1) = (lurecontrast*stsine).*ADAPTRGB(1);  % nframe x sectorspercycle 크기의 r 값 행렬
        luredeltas(:,:,2) = (lurecontrast*stsine).*ADAPTRGB(2);  % g 값
        luredeltas(:,:,3) = (lurecontrast*stsine).*ADAPTRGB(3);  % b 값
        testdeltas(:,:,1) = ADAPTRGB(1)*ones(size(stcosine));  % nframe x sectorspercycle 크기의 r 값 행렬. 필요하면 위상 보정을 여기서 할 수 있음
        testdeltas(:,:,2) = ADAPTRGB(2)*ones(size(stcosine));  % nframe x sectorspercycle 크기의 g 값 행렬
        testdeltas(:,:,3) = ADAPTRGB(3)*ones(size(stcosine));  % nframe x sectorspercycle 크기의 b 값 행렬

        % 자극을 오프스크린 창에 한 번 그립니다: 180개 호(arc)에 약 12ms.
        Screen('FillRect', offwptr, BACKINDEX-1, screenRect); 
        Arc = 360/(ncycles*sectorspercycle);
        for i = 0: round(360/Arc) - 1 % =ncycl*nsect/2-1. ncycles*sectorspercycle이 360의 약수면 반올림은 필요 없음
            Screen('FillArc', offwptr, (mod(i,sectorspercycle)+1), [Width/2-(outrad*ppd) Height/2-(outrad*ppd) Width/2+(outrad*ppd) Height/2+(outrad*ppd)], Arc*i, Arc); 
        end
        
        % 반지름 ncycles/pi 픽셀의 작은 안쪽 영역은 aliasing이 보이므로 제거합니다(더 작게 만들려면 ncycles를 줄이세요):
        centerradius = max(inrad*ppd, ncycles/pi);  
        Screen('FillOval', offwptr, BACKINDEX-1, [Width/2-(centerradius) Height/2-(centerradius) Width/2+(centerradius) Height/2+(centerradius)]); % 안쪽 회색 원
        Screen('FillRect', offwptr, 255, [Width/2-(.1*ppd) Height/2-(.1*ppd) Width/2+(.1*ppd) Height/2+(.1*ppd)]); % 6분각 시선 고정점
        
        % 첫 애니메이션 프레임의 초기 설정을 얻기 위해 마우스 x 위치 'xi'를 조회합니다:
        loopcount=0; whichframe=0;
        [xi, yi, button] = GetMouse(wptr);

        % 시행 시작 시 Flip하여 수직 귀선과 동기화하고 시행 시작 타임스탬프 'vbl'을 얻습니다:
        vbl = Screen('Flip', wptr);

        while ~keyisdown && ~any(button) % 키나 마우스 버튼을 누를 때까지 조정 가능한 휘도로 운동을 표시하는 루프: 약 1 msec
            loopcount=loopcount+1;
            whichframe=mod(whichframe+1,nframes);
            tstart = GetSecs;
            
            % 마우스와 키보드 조회:
            oldxi = xi;
            [xi, yi, button] = GetMouse(wptr);       % 마우스 좌표와 버튼 상태를 가져옵니다.
            
            % KbCheck는 적어도 OS/X에서는 상대적으로 비싸므로(약 1 msec)
            % 10번째 redraw마다 한 번씩만 키보드를 확인합니다:
            if mod(loopcount, 10) == 0
                [keyisdown, secs, keycode] = KbCheck;    % 키보드에 키가 눌렸는지 확인하며, keyisdown은 키가 눌리면 logical 변수입니다
            end
            
            % 마우스가 움직였으면 새 lum 값을 얻고 색상을 갱신합니다(현재 프레임만이
            % 아니라 모든 프레임의 CLUT를 다시 계산):
            if( loopcount == 1 || xi ~= oldxi)
                if whichluminance==1    % rlum(최대 r과 등휘도가 되는 최대 g의 비율)
                    incphos = 2;    % g는 마우스 xi에 따라 증가
                    refphos = 1;    % 적색 형광체는 "기준(standard)"이며 일반적으로 최대 변조지만 필요하면 줄일 수 있음
                    staticphos = 3; % 세 번째 형광체는 변조하지 않고 순응 자극을 흰색으로 만드는 데만 사용
                elseif whichluminance==2 % blum(최대 b와 등휘도가 되는 최대 g의 비율)
                    incphos = 3;    % b는 마우스 xi에 따라 증가
                    refphos = 2;    % 녹색 형광체는 "기준(standard)"이며 일반적으로 최대 변조지만 필요하면 줄일 수 있음
                    staticphos = 1; % 세 번째 형광체는 변조하지 않고 순응 자극을 흰색으로 만드는 데만 사용
                elseif whichluminance==3 % 적색을 청색과 비교하여 최대 b와 등휘도가 되는 최대 r의 비율을 구합니다
                    incphos = 1;    % r은 마우스 xi에 따라 증가
                    refphos = 3;    % 청색 형광체는 "기준(standard)"이며 일반적으로 최대 변조지만 필요하면 줄일 수 있음
                    staticphos = 2; % 세 번째 형광체는 변조하지 않고 순응 자극을 흰색으로 만드는 데만 사용
                end

                refdeltalimit = min([MAXCOL-ADAPTRGB(refphos) ADAPTRGB(refphos)]); % "ref" 형광체에 대해 ADAPTRGB 주변에서 사용 가능한 최대 변조폭
                incdeltalimit = min([MAXCOL-ADAPTRGB(incphos) ADAPTRGB(incphos)]); % "inc" 형광체에 대해 ADAPTRGB 주변에서 사용 가능한 최대 변조폭

                % lum은 최대 강도의 적색 또는 청색 형광체 휘도를 녹색 형광체 대비
                % 비율로 나타낸 값이거나(whichluminance = 3이면 blue/red 비율)
                lum = exp(8*(xi./Width -.5));  % 마우스로부터 새 rlum 또는 blum 값. 범위 exp(-4)~exp(4), 약 .02:50, 로그 간격

                rangescaler = min(refdeltalimit, incdeltalimit/lum);    % 어느 형광체도 범위를 벗어나지 않도록
                testdeltas(:,:,refphos) = (rangescaler*stcosine);       % nframe x sectorspercycle 크기의 'refphos' 값 행렬
                testdeltas(:,:,incphos) = (-lum*rangescaler*stcosine);  % incphos 값. 낮은 lum에는 괜찮지만 범위를 넘을 수 있으므로...
                testdeltas(:,:,staticphos) = zeros(size(stcosine));     % nframe x sectorspercycle 크기의 b 값 행렬. 루프 밖으로 뺄까?

                rphosvals(:,BACKINDEX+[1:sectorspercycle]) =   max(0,ADAPTRGB(1) + testdeltas(:,:,1) + luredeltas(:,:,1)); %#ok<*NBRAK> % 마우스 반응 방향을 직관적으로 만들려면 '-lure'
                gphosvals(:,BACKINDEX+[1:sectorspercycle]) =   max(0,ADAPTRGB(2) + testdeltas(:,:,2) + luredeltas(:,:,2));
                bphosvals(:,BACKINDEX+[1:sectorspercycle]) =   max(0,ADAPTRGB(3) + testdeltas(:,:,3) + luredeltas(:,:,3));
                rphosvals(:,256) = 0; % 주시점
                gphosvals(:,256) = 0;
                bphosvals(:,256) = 0;
                rphosvals(:,BACKINDEX) = ADAPTRGB(1); % 배경
                gphosvals(:,BACKINDEX) = ADAPTRGB(2);
                bphosvals(:,BACKINDEX) = ADAPTRGB(3);
            end

            % 다음 화면 주사(refresh)에 사용할 CLUT 선택:
            currentcols = [rphosvals(whichframe+1,:)'  gphosvals(whichframe+1,:)'  bphosvals(whichframe+1,:)']; % 현재 프레임의 rgb 삼중값 목록

            % 타이밍 확인:
            if whichframe == 0 && loopcount > 1   % nframes*flipinterval이 아니면 실제 사이클 시간 보고
                t_end = GetSecs;
                cycletime = t_end - tstart;
                if cycletime > (nframes +1) * flipinterval
                    fprintf('Requested drift rate not attained on cycle %f: reduce sectorspercycle (per spatial cycle?) %fHz vs. %fHz\n', loopcount, 1/cycletime, driftratehz)
                end
            end

            % 바람개비 이미지 그리기는 이중 버퍼 창의 두 버퍼에 이미지를 넣기 위해
            % 처음 두 draw cycle에서만 필요합니다. Flip 후 창을 지우지 않으므로
            % 이후 사이클에서는 다시 그릴 필요가 없습니다:
            if loopcount <= 2
                % 자극 "바람개비" 인덱스 이미지가 담긴 오프스크린 창을 프레임버퍼에 그립니다.
                % 어떠한 보간도 비활성화하려면 filterMode == 0으로 설정합니다.
                % 오프스크린 창에 정의된 그대로 픽셀이 유지되어야 CLUT 팔레트
                % 애니메이션이 작동합니다:
                Screen('DrawTexture', wptr, offwptr, [], [], [], 0);
            end
            
            % 이제 원하는 강도(0...1)를 제공된 gammatable 또는 기본 gammatable을
            % 사용하여 R,G,B용 디지털 비디오 카드 출력(DVI) 값으로 변환합니다.
            
            % Bits++와 일반 그래픽의 방법이 다릅니다:
            if BPP
                % Bits++ CLUT 애니메이션: CLUT 애니메이션과 디스플레이 gamma 보정
                % 모두를 위한 하나의 통합 Bits++ CLUT:
                
                %-------------------------------------------
                % currentcols 팔레트를 Gamma 보정하여 필요한 DVI 값
                % (currentdvivals)을 유도하고, 이를 프레임버퍼의 온스크린 창
                % 1번째 줄에 Clut으로 그립니다
                %-------------------------------------------
                tmpcols = max(ceil(65536*currentcols/MAXCOL),1); % currentcols를 1~65536 범위로 재조정
                
                % InvGammaTable에서 테이블 조회로 gamma 보정:
                for gun = 1:3
                    currentdvivals(:,gun) = floor(InvGammaTable(tmpcols(:,gun),gun)); % 0~65535; uint16 테이블 사용, 강도는?
                end
                
                % 최종 Clut은 Screen의 내장 Bits++ CLUT 업데이트 함수가 동작하도록
                % [0.0 - 1.0] 정규화 범위에 있어야 합니다:
                Clut = currentdvivals / 65535;

                % 다음 Screen('Flip') 호출 시 이 'Clut'을 Bits++ 박스에 업로드하도록
                % Screen()에 지시합니다. 그러면 자극 이미지 맨 위에 적절한 T-Lock
                % 줄을 그립니다. 기존 Matlab 인코딩 함수로 처리하는 것보다
                % 빠릅니다! 플래그 '2'가 이 특수 모드를 활성화하며, 플래그 0 또는
                % 1은 그래픽 카드의 표준 gamma 테이블에 영향을 줍니다:
                Screen('LoadNormalizedGammaTable', wptr, Clut, 2);                
            else
                % 일반 그래픽: Gamma 보정은 이미 그래픽 카드의 하드웨어 gammatable이
                % 수행합니다(스크립트 상단 설정 참고). 온스크린 창의 color index
                % image에 현재 CLUT 'currentcols'만 적용하여 이 프레임의 최종
                % true-color RGB 자극 이미지로 변환하면 됩니다.
                %
                % Bits++ 경로와 비슷하게, 다음 'Flip' 시 imaging pipeline이 이를
                % 프레임버퍼에 적용하도록 요청합니다:
                Screen('LoadNormalizedGammaTable', wptr, currentcols, 2);
            end
            
            % 다음 디스플레이 수직 귀선에 업데이트된 자극 이미지(또는 Bits++
            % CLUT만 갱신된 같은 이미지)를 표시합니다(시각 인자 = []). 다음 draw
            % cycle에서 프레임버퍼를 완전히 덮어쓰므로 Flip 후 프레임버퍼 지우기를
            % 비활성화합니다( == 1):
            vbl = Screen('Flip', wptr, vbl, 1);

            % 이번 redraw 사이클 끝...
        end % 마우스 버튼이나 키 입력 시 'while' 루프 종료

        % 키 입력을 확인하고 설정을 기록합니다.
        beep;

        % 모든 Matlab 버전에서 beep()가 제대로 동작하도록 drawnow가 필요합니다.
        drawnow; 

        % ESCape 키가 눌렸으면 중단:
        if keyisdown && keycode(escape)
            break;
        end
        
        % 한 설정이 여러 번 저장되지 않도록 키가 떼어질 때까지 기다립니다
        while keyisdown || any(button)
            keyisdown = KbCheck;
            [xi, yi, button] = GetMouse(wptr); %#ok<*ASGLU>
        end
   
        % PTB 데모용 수정: writeResult = 1일 때만 결과를 씁니다:
        if writeResult
            % 이 시행의 결과를 파일에 저장합니다:
            datalist(trial,:)=[conditionset(condindex(trial),:) lum]; % 이 설정이 의미하는 휘도를 datalist 목록 끝에 추가
            if whichluminance==1
                disp(['rlum, luminance of red phosphor relative to green =' num2str(lum)]) % 이 설정의 결과 표시
            elseif whichluminance==2
                disp(['blum, luminance of blue phosphor relative to green =' num2str(lum)])
            elseif whichluminance==3
                disp(['Luminance of blue phosphor relative to red =' num2str(lum)])
            end
            % 거의 모든 것을 .mat 파일로 저장
            eval(['save ./data/' fname '.mat', ' whichluminance', ' VIEWDIST', ' subjectsname', ... 
                 ' datalist', ' screenRect', ' ADAPTRGB', ' NTrials', ' conditionset' , ' ASSUMEDREFRESHRATE',...
                 ' period', ' sectorspercycle', ' nframes', ' ncycles', ' nconds', ' nblocks', ' DateOfExperiment',...
                 ' ppd', ' rangescaler', ' refdeltalimit',  ...
                 ' fname', ' driftratehz', ' lurecontrast', ' inrad', ' outrad', ' incdeltalimit']);
            eval(['save ./data/' fname '.txt datalist /ascii']); % datalist 행렬을 선택한 .txt ascii 파일로 저장
        end

        keyisdown=0;
        
        % 다음 설정을 위해 새 무작위 오프셋으로 보이지 않는 마우스 커서 위치를 옮깁니다:
        SetMouse(round(Width*rand),round(Height*rand),wptr) % 다음 설정용 무작위 오프셋
        
        % 이번 시행 끝 - 다음 시행...
    end

    %***************************************************
    %                 -- 정리 --
    % __________________________________________________
    
    if BPP
        % Bits++ / DataPixx에 항등(identity) 매핑 CLUT을 로드하여 다시 일반
        % 디스플레이처럼 동작하게 합니다:
        BitsPlusPlus('LoadIdentityClut', wptr);
    end
    
    % 디스플레이를 배경색으로 지우기 위해 한 번 Flip합니다:
    Screen('Flip', wptr);
    
    % 일반 우선순위로 복원합니다:
    Priority(0);

    % 세션 전 gammatable을 그래픽 카드에 복원합니다:
    RestoreCluts;

    % 창을 닫고 모든 리소스를 해제합니다:
    sca;

    % 완료!
    return;
    
catch %#ok<*CTCH>
    % 오류 발생 시 정리 및 오류 처리:
    
    % 일반 우선순위로 복원합니다:
    Priority(0);

    % Bits++에 항등 매핑 CLUT을 로드하여 일반 디스플레이처럼 동작하게 합니다:
    if BPP && exist('wptr', 'var')
        BitsPlusPlus('LoadIdentityClut', wptr);
    end
    
    % 세션 전 gammatable을 그래픽 카드에 복원합니다:
    RestoreCluts;
    
    % 창을 닫고 모든 리소스를 해제합니다:
    sca;

    % Matlab의 오류 보고가 작동하도록 오류를 다시 던집니다:
    psychrethrow(psychlasterror);
end

return;
