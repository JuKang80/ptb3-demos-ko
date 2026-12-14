function GPUFFTVideoCaptureDemo(usegpu, showfft, fwidth, roi, depth, deviceId, cameraname)
% GPUFFTVideoCaptureDemo - 2D-FFT를 이용한 실시간 필터링에 GPGPU 컴퓨팅을 사용하는 방법을 보여 줍니다.
%
% 이 데모는 FOSS GPUmat 툴박스를 사용해 비디오 캡처 또는 동영상 재생의
% 실시간 비디오 피드에 대해 GPU 가속 2D FFT + 주파수 공간에서의 필터링
% + 2D 역 FFT를 수행합니다. GPUmat을 사용하면 지원되는 NVidia GPU
% (GeForce-8000 시리즈 이후, 즉 Direct3D-10 또는 OpenGL-3 지원)에서
% NVidia의 CUDA GPU 컴퓨팅 프레임워크를 사용할 수 있습니다.
%
% 이 데모는 Psychtoolbox 부동소수점 Texture(그 안에 비디오 내용이 들어 있음)를
% GPU에 저장되어 처리되는 GPUsingle 데이터 타입의 행렬로 GPUmat에 효율적으로
% 전달할 수 있음을 보여 줍니다. 그다음 GPUmat의 fft 루틴으로 순방향/역방향
% fft와 행렬 조작을 수행합니다. 마지막으로 최종 이미지를 새로운 부동소수점
% Texture로 Psychtoolbox에 반환해 표시합니다. 비교를 위해 같은 단계를
% CPU에서 Matlab/Octave의 일반 fft 루틴으로도 수행합니다.
%
% 무료로 내려받을 수 있는 NVidia CUDA-5.0 SDK/Runtime과 무료 오픈소스
% GPUmat 툴박스, 그리고 컴퓨트 기능이 있는 NVidia 그래픽 카드가 필요합니다.
%
% 사용법:
%
% GPUFFTVideoCaptureDemo([usegpu=1][, showfft=0][, fwidth=11][, roi=[0 0 640 480]][, depth=1][, deviceId=0][, cameraname])
%
% 매개변수:
%
% 'usegpu' = 0이면 CPU에서 Matlab/Octave의 일반 fft 사용, 1이면 GPU에서 GPUmat 사용.
%
% 'showfft' = 1이면 usegpu=1 모드에서 비디오의 진폭 스펙트럼 표시.
%
% 'fwidth' = 주파수 공간 단위로 나타낸 저대역(low-pass) 필터 커널의 폭.
%
% 'roi'는 화면에 표시할 카메라의 사각형 하위 영역을 선택합니다. 기본값은
% [0 0 640 480] 사각형, 즉 640 x 480 픽셀 해상도 카메라의 전체 영역입니다.
% 일부 카메라는 드라이버 버그로 모든 설정에서 잘 동작하지 않을 수 있으므로
% 이 매개변수를 조정해야 할 수 있습니다.
%
% 'depth' = 1이면 단색(Mono), 3이면 컬러 처리.
%
% 'deviceId' 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본값입니다.
%
% 'cameraname' 비디오 캡처 장치 선택용 이름 문자열입니다. 'deviceId'가 음수일
% 때만, 그리고 일부 비디오 캡처 플러그인에서만 사용됩니다. 기본값은 없음(none)입니다.
%

% History:
% 5.02.2013  mk  Written.

showmask = 0;

if nargin < 1 || isempty(usegpu)
    usegpu = 1;
end

if nargin < 2 || isempty(showfft)
    showfft = 0;
end

% 기본 필터 폭은 11 단위입니다:
if nargin < 3 || isempty(fwidth)
    fwidth = 11;
end

if nargin < 4
    roi = [];
end

if nargin < 5 || isempty(depth)
    depth = 1;
end

if nargin < 6
    deviceId = [];
end

if nargin < 7
    cameraname = [];
end

% 적어도 Linux + NVidia + CUDA-5.0에서는 CUDA-OpenGL 상호운용
% Texture에 대해 OpenGL 작업 중에도 Texture 리소스를 매핑된 상태로
% 유지하는 것이 현재로서는 안전합니다. Windows에서는 아직 알 수 없습니다.
% OSX에서는 절대 안 됩니다. 그러나 CUDA-5.0 프로그래밍 가이드는
% OpenGL 작업 중에 리소스를 매핑된 상태로 유지하지 말라고 강하게
% 권고합니다. "그런 행동의 결과는 정의되지 않습니다(undefined)." 즉,
% 제대로 동작한다는 보장이 없고, 지금 동작하더라도 앞으로도 계속
% 동작할 보장이 없습니다. 그러니 안전을 위해 모든 플랫폼에서 기본값을
% 끔(off)으로 둡니다. 모험을 즐기거나 성능이 절실한 사용자는 자기
% 시스템에서 켜 보고 동작하는지 확인해 볼 수 있습니다.
keepmapped = 0;

% PTB-3에서 실행되는 것이겠죠?
AssertOpenGL;

% 이 데모에서는 타이밍 테스트와 캘리브레이션을 건너뜁니다:
oldskip = Screen('Preference','SkipSyncTests', 2);

% (외부) 화면에 검은 배경의 온스크린 창을 열고,
% GPGPU 컴퓨팅 지원을 활성화합니다:
screenid = max(Screen('Screens'));

PsychImaging('PrepareConfiguration');
% GPUmat 기반 API를 명시적으로 요청합니다:
PsychImaging('AddTask', 'General', 'UseGPGPUCompute', 'GPUmat');
win = PsychImaging('OpenWindow', screenid, 0);

try
    Screen('TextSize', win, 28);
    
    % 컬러 캡처/처리인가요, 단색 캡처/처리인가요?
    if ~usegpu
        depth = 1;
    end
    
    if depth > 2
        mc = 3;
    else
        mc = 1;
    end
    
    % 비디오 캡처 장치를 엽니다:
    grabber = Screen('OpenVideoCapture', win, deviceId, roi, depth, [], [], cameraname);
    Screen('StartVideoCapture', grabber, realmax, 1);
    
    tex = Screen('GetCapturedImage', win, grabber, 1);
    
    % 첫 프레임에서 변환을 위한 최초 설정을 수행합니다:
    % 비디오 프레임 크기를 구합니다:
    texrect = Screen('Rect', tex);
    
    % 창 크기를 구합니다:
    winrect = Screen('Rect', win); 
    
    if showfft
        dstRect = texrect;
        dstRect = OffsetRect(dstRect, 40, 40);
        fftRect = AdjoinRect(texrect, dstRect, RectRight);
        fftRect = OffsetRect(fftRect, 40, 40);
    else
        % 비디오를 전체 화면으로 확대 표시하기 위해 배율과 dstRect를 계산합니다:
        sf = min([RectWidth(winrect) / RectWidth(texrect) , RectHeight(winrect) / RectHeight(texrect)]);
        dstRect = CenterRect(ScaleRect(texrect, sf, sf) , winrect);
    end
    
    % 주파수 영역(FFT 후, IFFT 전)에서 주파수 필터 함수를 저장할
    % 초기 "진폭 스펙트럼 곱셈 마스크(amplitude spectrum multiplicative mask)"를
    % 정의합니다:
    hh = RectHeight(texrect) / 2;
    hw = RectWidth(texrect) / 2;
    
    % fwidth가 주파수를 제어합니다. 값이 작을수록 차단 주파수가 낮아집니다:
    [x,y] = meshgrid(-hw:hw,-hh:hh);
    mask = exp(-((x/fwidth).^2)-((y/fwidth).^2));
    
    % 간단하고 대충 하는 요령: 마스크와 주파수 스펙트럼의 크기가 맞도록
    % 마스크의 일부를 잘라냅니다. 집에서(또는 실제 연구 스크립트에서) 따라 하지 마세요!
    mask = mask(2:end, 2:end);
    
    % Figure에 표시합니다:
    if showmask
        figure; %#ok<*UNRCH>
        imshow(mask);
        title('Gaussian low pass filter mask for FFT space filtering:');
    end
    
    % 마스크에 역 fftshift를 적용해 FFT된 비디오 입력 데이터를
    % fftshift/ifftshift할 필요가 없게 합니다. 대신 마스크를
    % FFT 후/IFFT 전 입력·출력 스트림의 형식/위치에 맞게 이동합니다.
    mask = ifftshift(mask);
    
    if showmask
        figure;
        imshow(mask);
        title('ifftshifted Gaussian low pass filter mask for FFT space filtering:');
    end
    
    if usegpu
        % 위의 CPU 버전 필터 'mask'를 GPU 위의 행렬로 바꿉니다:
        % 'mask'는 Matlab/Octave에서 CPU의 fs 행렬 모양에 맞춰 생성되었으므로
        % 마스크도 전치해야 합니다. Matlab과 Octave는 열 우선(column-major) 저장을
        % 사용하는 반면 Psychtoolbox는 행 우선(row-major) 저장을 사용하므로,
        % Psychtoolbox Texture에서 얻은 모든 GPU 변수는 Matlab 버전에 대해
        % 전치되어 있습니다. 간단히 transpose하면 마스크가 GPU 형식에 맞게
        % 됩니다:
        FM = transpose(GPUsingle(mask));
        
        % 중간 저장소로 쓸 32 bpc 부동소수점 해상도의 오프스크린
        % 창을 만듭니다:
        texf = Screen('OpenOffscreenWindow', win, 0, texrect, 128);

        if mc > 1
          R = ones(4, size(FM, 1), size(FM, 2), GPUsingle);
        else
          R = ones(1, size(FM, 1), size(FM, 2), GPUsingle);
        end
    end
    
    % 첫 Texture는 위 설정에만 쓰였습니다. 이제 닫습니다:
    Screen('Close', tex);

    tex = [];
    A = [];
    rtex = [];
    fftmag = [];
    count = 0;
    
    % 벤치마킹을 위해 시작 타임스탬프를 기록합니다:
    tstart = GetSecs;
    
    % 비디오 캡처 + 처리 + 표시 루프: 키를 누를 때까지 실행합니다.
    while ~KbCheck        
        %% 주파수 영역에서 FFT -> 곱셈 -> IFFT 필터링을 수행합니다:
        if usegpu
            %% GPU 가속 처리를 위해 GPUmat/CUDA를 사용합니다:

            % 다음 비디오 이미지가 도착할 때까지 기다리고 그 'tex'ture
            % 핸들을 가져옵니다. 이전 주기의 'tex'ture가 있으면 재활용합니다:
            tex = Screen('GetCapturedImage', win, grabber, 1, tex);
            
            % 우리 비디오 'tex'는 8비트 정수 형식이지만 GPUmat은
            % single() 형식, 즉 32 bpc 부동소수점을 요구합니다. 이미지를
            % 32 bpc 부동소수점 RGBA 오프스크린 창인 texf에 1:1로 그려
            % 변환합니다:
            Screen('DrawTexture', texf, tex, [], [], [], 0);
            
            % 비디오 이미지가 담긴 부동소수점 tex로부터 입력 이미지를 담은 GPUsingle 행렬을 만듭니다:
            A = GPUTypeFromToGL(0, texf, [], A, keepmapped);
            
            for c = 1:mc
                % 계속 사용하기 위해 첫 번째 레이어인 빨간색, 즉 휘도 채널을 추출합니다:
                % 참고: Psychtoolbox Texture로부터 만든 GPUsingle 행렬의 1번째 차원에는
                % 항상 "색상 채널"이 들어 있습니다:
                AL = A(c, :, :);
                
                % fft2와 ifft2는 2D 입력 행렬에서만 동작하고 3D 행렬에서는 동작하지
                % 않으므로, A의 크기가 1인 1번째 차원을 제거하기 위해 squeeze를
                % 적용합니다. 크기가 1인 차원이 있어도 마찬가지입니다. 즉, 겉으로는
                % 2D 행렬처럼 보여도 3D 행렬이면 안 됩니다:
                AL = squeeze(AL);
                
                % GPU에서 순방향 2D FFT를 수행합니다:
                F = fft2(AL);
                
                if showfft
                    % 진폭 스펙트럼을 생성하고 abs(FS)/100.0으로 1/100 크기로 조정한 뒤,
                    % 이미지를 'fftmag' Texture로 변환해 표시합니다:
                    fftmag = GPUTypeFromToGL(1, abs(fftshift(F))/100.0, [], fftmag, keepmapped);
                    Screen('Blendfunction', win, [], [], [double(c==1), double(c==2), double(c==3), 1]);
                    Screen('DrawTexture', win, fftmag, [], fftRect, [], 0);
                    Screen('Blendfunction', win, [], [], [1 1 1 1]);
                    DrawFormattedText(win, 'Amplitude spectrum of video:', fftRect(RectLeft), fftRect(RectTop) - 30, [0 255 0]);
                end
                
                % 필터 FM과 요소별로 곱해 진폭 스펙트럼을 필터링합니다:
                F = F .* FM;
                
                % GPU에서 역 2D FFT를 처리합니다:
                B = ifft2(F);
                
                % 표시를 위해 실수 성분을 추출합니다:
                R(c,:,:) = real(B);
            end
            
            % Screen에서 처리/표시할 수 있도록 R을 다시 부동소수점 휘도 Texture 'tex'로
            % 변환합니다. 여기서는 Screen('MakeTexture') 같은 함수를 사용하지 않고
            % 까다로운 RGB Texture로 바꿔 버릴 정규화 단계도 거치지 않으므로,
            % 단일 레이어 행렬을 넘겨 휘도 Texture를 얻어도 괜찮습니다.
            rtex = GPUTypeFromToGL(1, R, [], rtex, keepmapped);
            
            % 최종 이미지를 창 전체 크기로 확대해 화면에 표시합니다:
            Screen('DrawTexture', win, rtex, [], dstRect);
            if showfft
                DrawFormattedText(win, 'GPU filtering', dstRect(RectLeft), dstRect(RectTop) - 30, [0 255 0]);
            else
                DrawFormattedText(win, 'GPU filtering', 'center', 30, [0 255 0]);
            end
        else
            %% CPU에서 Matlab/Octave의 고전적인 fft 경로를 사용합니다:
            
            % 다음 비디오 이미지가 도착할 때까지 기다리고 그 'tex'ture
            % 핸들을 가져옵니다. 이전 주기의 'tex'ture가 있으면 재활용합니다:
            %tex = Screen('GetCapturedImage', win, grabber, 1, tex);

            % 다음 캡처 이미지를 'rawImage'로 가져옵니다. 'waitforImage=2'
            % 플래그는 Texture 생성을 비활성화하므로 'tex'는 실제로 빈
            % 핸들입니다. 'specialMode'=2 플래그는 비디오 데이터를 행렬로 요청합니다:
            [tex pts nrdropped rawImage] = Screen('GetCapturedImage', win, grabber, 2, [], 2); %#ok<ASGLU>
            
            % uint8 휘도 이미지 'rawImage'를 휘도 데이터가 담긴 Matlab 2D
            % single() 행렬로 변환합니다:
            mframe = single(transpose(squeeze(rawImage))) / 255;
            
            % CPU에서 Matlab/Octave로 2D FFT를 수행합니다:
            f = fft2(mframe);
            
            % 주파수 공간에서 fs를 필터 'mask'와 요소별로 곱해 저대역(low-pass)
            % 필터링합니다:
            f = f .* mask;
            
            % CPU에서 Matlab/Octave로 2D 역 FFT를 수행합니다:
            b = ifft2(f);
            
            % 표시를 위해 실수 성분을 추출합니다:
            r = real(b);

            % 실수 성분 결과 이미지를 Texture로 변환합니다:
            
            % 부동소수점 Texture로 만들면 조금 더 느립니다:
            %rtex = Screen('MakeTexture', win, double(r), [], [], 2);
            
            % uint8 Texture로 만들면 아주 조금 더 빠릅니다:
            rtex = Screen('MakeTexture', win, uint8(r * 255));
            
            % 최종 이미지를 창 전체 크기로 확대해 화면에 표시합니다:
            Screen('DrawTexture', win, rtex, [], dstRect);
            DrawFormattedText(win, 'CPU filtering', 'center', 30, [255 255 0]);
            Screen('Close', rtex);
        end
        
        % 다음 수직 리트레이스(vertical retrace)에 표시하고, 프레임버퍼를
        % 지우거나 다른 작업은 하지 않습니다:
        Screen('Flip', win, [], 2, 2);
        
        % 프레임 카운터를 증가시킵니다:
        count = count + 1;
    end % 다음 캡처 루프 반복으로.
    
    % 벤치마킹을 위해 종료 타임스탬프를 기록합니다:
    tend = GetSecs;
    fps = count / (tend - tstart);
    fprintf('Average FPS %f\n', fps);
    
    % 창과 Texture를 닫기 전에 상호운용(interop) 캐시를 초기화합니다:
    GPUTypeFromToGL(4);
    
    % 비디오 캡처 엔진을 중지하고 닫습니다:
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    
    % 창을 닫습니다. 창을 닫으면 모든 Texture도 함께 해제됩니다:
    sca;
    
    % 동기화 테스트 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', oldskip);
    
catch %#ok<CTCH>
    % 오류 처리.
    
    % 창과 Texture를 닫기 전에 상호운용(interop) 캐시를 초기화합니다:
    GPUTypeFromToGL(4);
    
    % 창을 닫습니다. 창을 닫으면 비디오 캡처도 함께 종료됩니다:
    sca;
    
    % 동기화 테스트 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', oldskip);
    
    % 오류를 상위로 전파합니다:
    psychrethrow(psychlasterror);
end

% 끝.
end
