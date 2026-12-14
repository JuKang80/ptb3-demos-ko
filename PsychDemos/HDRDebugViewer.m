function HDRDebugViewer(imfilepattern, scalefactor, gpudebug)
% HDRDebugViewer([imfilepattern][, scalefactor=autoselect][gpudebug=1]) -- 호환되는 HDR 디스플레이
% 환경에서 HDR(High Dynamic Range) 이미지를 불러와 표시합니다.
%
% HDR 디스플레이의 시스템 요구 사항과 설정 방법은 "help PsychHDR"을 참고하세요.
% 지원되는 HDR 이미지 파일 형식, 즉 HDRRead()가 불러올 수 있는 형식은
% "help HDRRead"를 참고하세요.
%
% 이 뷰어는 주어진 폴더에서 지정한 파일 이름 패턴과 일치하는 이미지
% 시퀀스를 차례로 넘겨 볼 수 있습니다. 이미지의 밝기(intensity)를 실시간으로
% 조정할 수 있고, 이미지의 일부 영역으로 확대할 수도 있습니다. 간단한
% "컬러 피커(color picker)"는 커서 위치 아래 픽셀의 RGB 색상 값을
% nits 단위로 표시합니다.
%
% 'imfilepattern' - 불러올 HDR 이미지의 파일 이름 검색 패턴입니다.
% 예를 들어 'myimages*.hdr'는 현재 폴더에서 'myimages'로 시작하고
% 확장자가 '.hdr'인 모든 이미지를 불러옵니다.
%
% 'imfilepattern'을 생략하거나 비워 두면 Psychtoolbox와 Matlab에 기본
% 포함된 이미지 파일을 불러옵니다. 또한 독일 자르브뤼켄(Saarbruecken)의
% MPI for Informatics에서 무료로 사용할 수 있는 샘플 파일 몇 개를
% 다운로드할지 물어봅니다. OpenEXR 샘플 이미지 모음도 OpenEXR 웹사이트의
% 다음 주소에서 찾을 수 있습니다:
%
% https://www.openexr.com/downloads.html
%
%
% 제한 사항:
%
% 이미지 파일의 픽셀 색상 값을 필요한 선형 단위인 Nits로 변환하는 뷰어의
% 공식는 이미지 파일의 단위가 무엇을 나타내는지에 대한 합의가 별로 없는
% 탓에 반드시 올바르다고 할 수 없습니다. Radiance 파일(.hdr)의 경우 우리는
% 고정된 상수를 곱하는데, 실제로는 Radiance 단위에서 Luminance 단위로
% 변환해야 합니다. OpenEXR 형식과 다른 형식의 경우에는 값이 이미 Nits
% 단위라고 가정하고 값을 그대로 사용합니다. 일부 샘플 이미지에는 맞는
% 것 같지만 모든 이미지에 해당하지는 않습니다.
%
% 마찬가지로 프레임 평균 광량(frame average light level)과 최대 콘텐츠
% 광량(max content light level)을 계산하는 공식도 사양과 100% 일치하는지
% 확실하지 않습니다. 적어도 합리적인 결과는 내줍니다...
%
% 조작 키:
%
% 스페이스바를 누르면 모든 이미지를 차례로 넘겨 볼 수 있습니다. 커서 위/아래
% 키를 누르면 이미지 밝기 스케일링을 변경할 수 있습니다. ESCape 키를 누르면
% 뷰어를 종료합니다. 'q' 키를 누르면 부동소수점 정밀도 HDR 출력과
% 256단계 8비트 양자화 출력 사이를 전환합니다.
%
% 확대 모드:
%
% 마우스 왼쪽 버튼을 누르면 확대 모드가 활성화됩니다. 버튼을 누른 상태로
% 마우스를 끌면 확대할 영역을 변경할 수 있습니다. 마우스 버튼을 놓으면
% 선택한 영역이 전체 화면으로 확대되어 표시됩니다. 마우스를 한 번
% 클릭하면 전체 이미지로 초기화됩니다.
%
%
% 이 파일은 SimpleHDRDemo.m의 확장판입니다. Psychtoolbox에서 HDR 디스플레이의
% 가장 기본적인 사용법은 해당 파일을 참고하세요.
%

% History:
%
% 21-Jul-2020   mk  Written. Derived from HDRViewer.m for the BrightSide HDR display,
%                   from 2006.

% Psychtoolbox-3에서 실행되는지 확인합니다. 그렇지 않으면 중단합니다.
% 지원되는 모든 운영체제에서 키보드 입력에 통일된 키 이름을 사용합니다.
% 예전 0-255 8비트 색상 관례 대신 정규화된 색상 범위를 사용합니다:
PsychDefaultSetup(2);

% 눈을 피로하게 하지 않도록 검은 화면으로 시작합니다:
oldVis = Screen('Preference', 'VisualDebugLevel', 3);

% 이미지 파일 이름이 전달되었나요? 그렇지 않으면 현재 작업 폴더의 모든
% *.hdr 파일을 기본으로 사용합니다:
if nargin < 1 || isempty(imfilepattern)
    % 패턴이 제공되지 않았습니다. 아무것도 찾지 않도록 설정:
    imfilepattern = 'NONONONO';
end

% 기본적으로는 밝기 스케일링을 하지 않습니다:
if nargin < 2 || isempty(scalefactor)
    scalefactor = 1;
end

% 기본적으로는 시간이 오래 걸리는 디버그 모드를 사용하지 않습니다:
if nargin < 3 || isempty(gpudebug)
    gpudebug = 1;
end

% 패턴과 일치하는 모든 파일 목록을 가져옵니다:
imfilenames = dir(imfilepattern);

% 사용자가 지정한 검색 위치/패턴에서 HDR 파일을 찾지 못했나요?
% 그러면 기본 포함된 데모 이미지를 사용합니다:
if isempty(imfilenames)
    % 포함된 OpenEXR ".exr" 샘플 이미지를 불러옵니다:
    imfilenames = FileFromFolder([PsychtoolboxRoot 'PsychDemos/OpenEXRImages/'], 'ssilent', {'exr', 'hdr', 'dpx'});

    % MPI for informatics 샘플 모음이 있는지 확인합니다:
    if ~exist([PsychHomeDir 'ThirdPartyHDRSampleImages/'], 'dir')
        % 없습니다. 해당 이미지를 가져올지 물어봅니다:
        if TwoStateQuery('Did not find the freely downloadable and useable OpenEXR HDR image samples from MPI for Informatics Saarbruecken (http://resources.mpi-inf.mpg.de/hdr/gallery.html). Should i download them to your Home directory?') == 1
            % 예:
            fprintf('Trying to download files to folder %s ...\n', [PsychHomeDir 'ThirdPartyHDRSampleImages']);
            fprintf('See the MPI for Informatics Saarbruecken webpage for credits, copyright and license info, as well as more\n');
            fprintf('background info about these files:\nhttp://resources.mpi-inf.mpg.de/hdr/gallery.html\n\n');
            % 대상 폴더 경로를 정의하고, 아직 없으면 폴더를 만듭니다:
            target = PsychHomeDir('ThirdPartyHDRSampleImages');
            % 파일을 받아옵니다:
            mpiimnames = {'Iwate.exr', 'AtriumMorning.exr', 'AtriumNight.exr', 'snow.exr', 'nancy_cathedral_1.exr', 'nancy_cathedral_2.exr', 'mpi_atrium_1.exr'};
            for imname=mpiimnames
                tname = char(imname);
                [fname, rc] = urlwrite(['http://resources.mpi-inf.mpg.de/hdr/img_hdr/' tname], [target tname]); %#ok<URLWR>
                fprintf('Tried to download sample file to: ''%s'' [Status: %i]\n', fname, rc);
            end
        end
    end

    % 사용자 홈 디렉터리에 MPI 샘플 파일이 있으면 추가합니다:
    if exist([PsychHomeDir 'ThirdPartyHDRSampleImages/'], 'dir')
        imfilenames1 = FileFromFolder([PsychHomeDir 'ThirdPartyHDRSampleImages/'], 'ssilent', {'exr', 'hdr', 'dpx'});
        imfilenames = [imfilenames ; imfilenames1];
    end

    if ~IsOctave && exist([matlabroot filesep 'toolbox/images/imdata/office.hdr'], 'file')
        % Matlab에는 여기에 Radiance .hdr 샘플 파일이 하나 있으므로 Matlab에서
        % 실행 중이면 불러옵니다:
        imfilenames1 = FileFromFolder([matlabroot filesep 'toolbox/images/imdata/office.hdr']);
        imfilenames = [imfilenames ; imfilenames1];
    end
end

try
    % Matlab 창으로의 키 입력 출력을 비활성화합니다:
    ListenChar(2);

    % 표시할 화면을 찾습니다. 가장 번호가 큰 화면을 선택하며, 이것이 HDR
    % 디스플레이라고 가정합니다:
    screenid = max(Screen('Screens'));

    % HDR 디스플레이에 HDR 모드의 이중 버퍼 전체 화면 온스크린 창을 검은
    % 배경색으로 엽니다. 색상 값은 nits 단위로 지정하며, 표시는 HDR10
    % 표준에 따릅니다. 즉, 색 공간은 BT2020이고, SMPTE ST-2084 PQ 인코딩을
    % 사용해 디스플레이를 구동하며, 출력 색 신호는 10 bpc 정밀도입니다.
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'EnableHDR', 'Nits', 'HDR10');
    [win, winrect] = PsychImaging('OpenWindow', screenid, 0);
    [xm, ym] = RectCenter(winrect);
    SetMouse(xm, ym, win);
    HideCursor(win);
    Screen('Hookfunction', win, 'Disable', 'FinalOutputFormattingBlit');
    % 텍스트 속성 설정:
    Screen('TextSize', win, 18);
    Screen('TextStyle', win , 0);

    iteration = 0;
    abortit = 0;

    % 이미지 불러오기 및 표시 루프:
    while ~abortit
        iteration = iteration + 1;
        imagename = [imfilenames(mod(iteration, size(imfilenames,1))+1).folder filesep imfilenames(mod(iteration, size(imfilenames,1))+1).name];

        % 상태 정보를 표시합니다:
        msg = ['Loading image: ' imagename];
        disp(msg);
        DrawFormattedText(win, msg, 'center', 'center', [0 300 0]);
        Screen('Flip', win);

        % 이미지를 Matlab 행렬로 읽습니다. 파일을 인식하지 못하면 오류로
        % 중단하지 않고 빈 'img'를 반환하며 건너뜁니다:
        [img, info, errmsg] = HDRRead(imagename, 1);
        if isempty(img)
            % HDR 파일로 인식되지 않았습니다. imread()가 표준 SDR 이미지
            % 파일로 처리할 수 있는지 시도합니다:
            try
                img = imread(imagename);
                info.format = 'sdr';
            catch
                msg = ['Could not load file ' imagename ' as either HDR or SDR image file, skipping.\n' errmsg];
                fprintf([msg, '\n']);
                DrawFormattedText(win, [msg '\nPress ESCAPE key to abort viewer in case of endless loops.'], 'center', 'center', [300 0 0]);
                Screen('Flip', win);

                [~, keyCode] = KbStrokeWait(-1, GetSecs + 20);
                if keyCode(KbName('ESCAPE'))
                    break;
                end

                continue;
            end
        end

        switch info.format
            case 'rgbe'
                % HACK: Radiance 단위를 nits로 대략 변환하기 위해 180.0을 곱합니다.
                % 엄밀히 말해 정확하지는 않지만, 데모 목적으로 보기 좋은 그림을
                % 얻기에는 충분합니다:
                img = img * 180;

            case 'openexr'
                % HACK: 1.0을 곱합니다:
                img = img * 1;

            case 'sdr'
                % imread()로 읽은 표준(아마도 SDR) 파일:
                img = img * 1;

            otherwise
                error('Unknown image format. Do not know how to convert into units of Nits.');
        end

        KbReleaseWait;

        % 이미지의 최대 휘도와 최대 평균 휘도를 계산합니다. 오류 시 중단하지
        % 않고(플래그 1) 'errmsg'에 오류 메시지만 반환하며, "모름"을 뜻하는
        % maxFALL = maxCLL = 0을 반환합니다. 반환되는 maxFALL과 maxCLL은
        % 안전 범위인 0 - 65535 nits로 클램프됩니다:
        [maxFALL, maxCLL, ~, ~, errmsg] = ComputeHDRStaticMetadataType1ContentLightLevels(img, [], [], 1);
        if ~isempty(errmsg)
            % 이 이미지 'img'에 문제가 있습니다. 건너뜁니다:
            msg = ['Could not compute content light levels for image file ' imagename '. Image may display funny. Error was:\n' errmsg];
            fprintf([msg, '\n']);
            DrawFormattedText(win, [msg '\nPress ESCAPE key to abort viewer in case of endless loops.'], 'center', 'center', [300 0 0]);
            Screen('Flip', win);
            [~, keyCode] = KbStrokeWait(-1, GetSecs + 5);
            if keyCode(KbName('ESCAPE'))
                break;
            end
        end

        % 스케일링 인자를 변경할 때의 스텝 크기를 설정합니다. HDR 디스플레이의
        % 최대 휘도를 현재 이미지의 최대 휘도와 비교해, 그 값의 1% 단위로
        % 스텝을 정합니다:
        hdrProperties = PsychHDR('GetHDRProperties', win);
        sfstep = hdrProperties.MaxLuminance / maxCLL * 0.1;

        % 밝기를 어떤 인자로 스케일링합니다. 여기서 기본값을 설정합니다:
        sf = scalefactor;

        % HDR 디스플레이에 이미지의 최대 프레임 평균 광량(maxFALL)과 최대
        % 콘텐츠 광량(maxCLL)을 알려줍니다:
        imgpropmsg = sprintf('Setting image maxFALL %f nits, maxCLL %f nits\n', maxFALL, maxCLL);
        if maxCLL > 10000
            imgpropmsg = [imgpropmsg sprintf('-> maxCLL %f exceeds 10000 nits! Rescaling to clamp to 10000 nits.\n', maxCLL)]; %#ok<AGROW>

            nrhigh = length(find(img > 10000));
            if nrhigh < 0.005 * numel(img)
                % 전체 픽셀의 0.5% 미만이 임계값을 넘습니다. 스케일링은 피하고
                % 그 픽셀들만 임계값으로 클램프합니다:
                img(img > 10000) = 10000;
                maxCLL = 10000;
                imgpropmsg = [imgpropmsg sprintf('-> Only %i pixels [%f %% of all pixels] exceed 10000 nits! Just clamping those to 10000 nits.\n', nrhigh, nrhigh / numel(img) * 100)]; %#ok<AGROW>
            end

            scaledown = 10000 / maxCLL;
            img = img * scaledown;

            % 이미지의 최대 휘도와 최대 평균 휘도를 다시 계산합니다:
            [maxFALL, maxCLL] = ComputeHDRStaticMetadataType1ContentLightLevels(img);

            imgpropmsg = [imgpropmsg sprintf('-> Clamping: Setting image maxFALL %f nits, maxCLL %f nits\n', maxFALL, maxCLL)]; %#ok<AGROW>
        end
        disp(imgpropmsg);

        if maxFALL > hdrProperties.MaxFrameAverageLightLevel
            imgpropmsg = [imgpropmsg sprintf('-> maxFALL %f exceeds sustainable MaxFrameAverageLightLevel %f nits of display! Rescaling to clamp maxFALL to sustainable range.\n', maxFALL, hdrProperties.MaxFrameAverageLightLevel)]; %#ok<AGROW>

            scaledown = hdrProperties.MaxFrameAverageLightLevel / maxFALL;
            img = img * scaledown;

            % 이미지의 최대 휘도와 최대 평균 휘도를 다시 계산합니다:
            [maxFALL, maxCLL] = ComputeHDRStaticMetadataType1ContentLightLevels(img);

            imgpropmsg = [imgpropmsg sprintf('-> Clamping: Setting image maxFALL %f nits, maxCLL %f nits\n', maxFALL, maxCLL)]; %#ok<AGROW>
        end
        disp(imgpropmsg);

        % (선택적) 'floatprecision' 플래그를 2로 설정해 이미지 배열로부터
        % 32 bpc 단정밀도 부동소수점 텍스처를 만듭니다.
        % texid = Screen('MakeTexture', win, img, [], [], 2);
        %
        % 아니면 그냥 생략해도 됩니다. HDR 디스플레이 모드에서는 편의를 위해
        % 'floatprecision' 플래그가 생략 시 기본값 2로 설정됩니다:
        texid = Screen('MakeTexture', win, img);

        % 8비트로 양자화한 이미지 버전도 만듭니다:
        % 참고: 다음 변환 공식이 최선인지는 말하기 어렵습니다. 톤 매핑에는
        % 여러 가지 방법이 있으며, 이 방법이 가장 단순한 방식입니다:
        quantimg = uint8((img * 255 / max(max(max(img)))));

        % 이 코드는 uint8 256단계 이산 레벨 행렬을 다시 fp16 정밀도의 "HDR"
        % 텍스처로 변환합니다. 입력 값 범위 0 - 255를 0.0 nits - 80.0 nits
        % 범위로 매핑하는데, 0 - 80 nits가 일반 디스플레이나 이미지의 SDR
        % "표준 동적 범위"로 간주되기 때문입니다. 'floatprecision' 플래그가
        % 1로 지정된 점에 주의하세요. 생략하면 기본값으로 fp32 텍스처가
        % 만들어지는데, 안전한 선택이지만 8 bpc 콘텐츠를 저장하기에는
        % 다소 과할 수 있습니다:
        ldrtexid = Screen('MakeTexture', win, quantimg, [], [], 1);

        % 현재 콘텐츠 광량 속성을 디스플레이로 전송합니다:
        PsychHDR('HDRMetadata', win, 0, maxFALL * sf, maxCLL * sf);

        needupdate = 1;
        zoomset = 0;
        xleft = 0;
        xtop = 0;
        xright = -1;
        xbottom = -1;
        hdrmode = 1;

        % 이미지 표시 루프:
        while needupdate
            % 확대 모드를 위한 원본 및 대상 영역을 계산합니다:
            srcleft = min(xleft, xright);
            srctop = min(xtop, xbottom);
            srcright = max(xleft, xright);
            srcbottom = max(xtop, xbottom);

            if zoomset == 2
                % 확대 영역 설정됨: 선택한 영역을 전체 화면으로 확대해 표시:
                texrect = CenterRect(Screen('Rect', texid), winrect);
                srcrect = [srcleft - texrect(1) srctop - texrect(2) srcright - texrect(1) srcbottom - texrect(2)];
                rscale = min(RectWidth(winrect) / RectWidth(srcrect), RectHeight(winrect) / RectHeight(srcrect));
                dstrect = CenterRect([0 0 RectWidth(srcrect)*rscale RectHeight(srcrect)*rscale], winrect);
            else
                % 확대 없음: 이미지를 1:1로 표시:
                srcrect = [];
                dstrect = [];
                rscale=1;
            end

            % HDR 이미지의 선택된 srcrect 영역을 화면의 선택된 dstrect
            % 영역에 그립니다:
            if hdrmode
                % HDR 텍스처를 그립니다:
                Screen('DrawTexture', win, texid, srcrect, dstrect, [], [], [], [sf sf sf]);
            else
                % 양자화된 8bpc 버전을 그립니다:
                Screen('DrawTexture', win, ldrtexid, srcrect, dstrect, [], [], [], [sf sf sf]);
            end

            % 현재 콘텐츠 광량 속성을 디스플레이로 전송합니다(10k nits로 클램프).
            % 아니면 전송하지 않아도 됩니다! 제 생각에는 이것이 엄밀히 옳은
            % 방법이지만, MS-Windows의 NVidia 그래픽 카드 사용자에게는 심각하게
            % 방해되는 경험을 만듭니다. 적어도 2020년 8월 NVidia 드라이버 버전
            % 445 기준으로는 새 HDR 메타데이터를 설정할 때마다 드라이버가
            % 모니터에서 전체 모드셋 시퀀스를 수행해 약 1초 동안 신호가 끊기고
            % 깜빡입니다. 실제로 스케일링 인자 'sf'를 조정하려고 하면 보기
            % 경험이 완전히 망가져 원래 목적을 달성할 수 없습니다. 유일한
            % 해결책은 NVidia의 드라이버 수정입니다. 참고로 PsychHDR은 중복된
            % 메타데이터 업데이트를 감지해 그런 업데이트 호출을 건너뛰므로,
            % Psychtoolbox 쪽에서는 성능 영향을 이미 최대한 줄인 상태입니다.
            % AMD의 Windows 드라이버는 그만큼 심하지는 않지만 좋지도 않습니다.
            % 이런 설정 호출에 120 msec 이상이 걸립니다...
            % PsychHDR('HDRMetadata', win, 0, min(maxFALL * sf, 10000), min(maxCLL * sf, 10000));

            % 상태 텍스트 표시:
            if hdrmode
                quantized = 'Floating point HDR';
            else
                quantized = 'Quantized to 8 bpc LDR';
            end

            [~, ny] = DrawFormattedText(win, ['Image: ' imagename ' : Zoom=' num2str(rscale) ' : Intensity scaling: ' num2str(sf) ' : ' quantized '\n'], 0, 30, [0 200 0]);
            [~, ny] = DrawFormattedText(win, [imgpropmsg '\n'], 0, ny, [0 200 0]);
            [~, ny] = DrawFormattedText(win, 'Cursor up/down = Intensity scale up/down , q = Switch 8 bpc / HDR, SPACE = Next image, ESCAPE = Quit\n', 0, ny, [0 0 200]);
            [~, ny] = DrawFormattedText(win, 'Left mouse button + drag = Select zoom region. Left mouse button click = Reset to unzoomed.\n', 0, ny, [0 0 200]);

            % 확대 영역을 선택하는 중이면 선택한 ROI를 표시합니다:
            if xright ~= -1 && xbottom ~= -1 && zoomset == 1
                Screen('FrameRect', win, [200 0 0], [srcleft srctop srcright srcbottom]);
            end

            % 키 입력 확인 및 어떤 키인지 판별:
            [pressed , ~, keycode] = KbCheck;
            if pressed
                % 키가 눌렸습니다. 처리합니다...
                if keycode(KbName('space'))
                    % 폴더의 다음 이미지를 불러옵니다:
                    needupdate = 0;

                    % 키 바운스 제거:
                    KbReleaseWait;
                end

                if keycode(KbName('q'))
                    % float32 HDR 이미지 표시와 8 bpc LDR 이미지 표시를 전환:
                    needupdate = 1;
                    hdrmode = 1 - hdrmode;

                    % 키 바운스 제거:
                    KbReleaseWait;
                end

                if keycode(KbName('ESCAPE'))
                    % 뷰어 종료:
                    needupdate = 0;
                    abortit = 1;
                end

                if keycode(KbName('UpArrow'))
                    % 밝기 스케일링 인자 증가:
                    needupdate = 1;
                    sf = sf + sfstep;
                end

                if keycode(KbName('DownArrow'))
                    % 밝기 스케일링 인자 감소:
                    needupdate = 1;
                    sf = max(sf - sfstep, 0);
                end
            else
                % 키가 눌리지 않았습니다. 마우스 동작을 확인합니다...
                [xm, ym, buttons] = GetMouse(win);

                % 마우스 아래 픽셀의 스크린샷을 찍습니다:
                mouseposrgb = Screen('GetImage', win, OffsetRect([0 0 1 1], xm, ym), 'drawBuffer', 1);
                msg = sprintf('RGB at cursor position (%f, %f): (%f, %f, %f) nits.\n', xm, ym, mouseposrgb);
                [~, ny] = DrawFormattedText(win, msg, 0, ny, [100 100 0]); %#ok<ASGLU>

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

                % 저수준 디버깅이 활성화되어 있나요?
                if gpudebug
                    % 사용자에게 보이는 가상 프레임버퍼에서 색상 샘플을 출력합니다(nits 단위):
                    fprintf(msg);
                    % 디버그 읽기백에서 커서가 샘플 위치를 가리지 않도록 합니다:
                    Screen('FrameRect', win, cursorcolor, CenterRectOnPoint([0 0 4 4], xm, ym));
                else
                    Screen('DrawDots', win, [xm, ym], 3, cursorcolor);
                end

                if buttons(1)
                    % 왼쪽 버튼이 눌렸습니다:
                    if zoomset == 0
                        % 최초 클릭: 초기화하고 확대 작업을 준비합니다...
                        xleft = xm;
                        xtop = ym;
                        xright = -1;
                        xbottom = -1;
                        zoomset = 1;
                    else
                        if zoomset == 1
                            % 버튼을 계속 누름: 확대 영역을 갱신합니다:
                            xright = xm;
                            xbottom = ym;
                        else
                            % 확대된 상태에서 눌림: 초기화합니다...
                            while buttons(1)
                                [~, ~, buttons] = GetMouse(win);
                            end
                            zoomset = 0;
                        end
                    end
                else
                    % 왼쪽 버튼이 놓였습니다:
                    if zoomset == 1
                        zoomset = 2;
                    end
                end
            end

            % 다음 수직 리트레이스에 갱신된 HDR 프레임버퍼를 표시합니다:
            Screen('Flip', win);

            % 저수준 디버깅이 활성화되어 있나요?
            if gpudebug
                % unorm 범위의 OETF 인코딩된 콘텐츠가 담긴 실제 프레임버퍼에서
                % 샘플을 가져옵니다:
                gpupqvalue = (Screen('GetImage', win, OffsetRect([0 0 1 1], xm, ym), 'backBuffer', 1, 3));
                fprintf('PQ unorm at cursor position (%f, %f): (%f, %f, %f).\n\n', xm, ym, gpupqvalue);
            end
        end

        % 이 이미지는 끝났습니다. 텍스처를 해제하고 다음 이미지로 넘어갑니다...
        Screen('Close', texid);
        Screen('Close', ldrtexid);
        clear img;
        clear quantimg;
    end

    % 이전 시작 화면 표시 모드를 복원합니다:
    Screen('Preference', 'VisualDebugLevel', oldVis);

    % Matlab 창으로의 키 입력 출력을 활성화합니다:
    ListenChar(0);

    % 모든 텍스처를 해제하고 모든 창을 닫습니다:
    sca;

    % 끝!
    fprintf('Bye bye!\n');
catch
    % 오류 처리기: try와 catch 사이에서 문제가 생기면 창을 닫고
    % 중단합니다.

    % 이전 시작 화면 표시 모드를 복원합니다:
    Screen('Preference', 'VisualDebugLevel', oldVis);

    % Matlab 창으로의 키 입력 출력을 활성화합니다:
    ListenChar(0);

    % 모든 텍스처를 해제하고 모든 창을 닫습니다:
    sca;

    % 상위 수준 루틴이 오류를 처리할 수 있도록 오류를 다시 던집니다:
    psychrethrow(psychlasterror);
end
