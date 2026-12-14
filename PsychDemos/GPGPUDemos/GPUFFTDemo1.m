function GPUFFTDemo1(fwidth)
% GPUFFTDemo1([fwidth=11]) - GPGPU 컴퓨팅을 이용한 2D-FFT 사용법을 보여 줍니다.
%
% 이 데모는 FOSS GPUmat 툴박스를 사용해 좋아하는 토끼 이미지들에
% GPU 가속 2D FFT + 주파수 공간에서의 필터링 + 2D 역 FFT를 수행합니다.
% GPUmat은 지원되는 NVidia GPU(GeForce-8000 시리즈 이후, 즉
% Direct3D-10 또는 OpenGL-3 지원)에서 NVidia의 CUDA GPU 컴퓨팅
% 프레임워크를 사용할 수 있게 해 줍니다.
%
% 이 데모는 Psychtoolbox 부동소수점 Texture(그 안에 토끼 이미지가 들어 있음)를
% GPU에 저장되어 처리되는 GPUsingle 데이터 타입의 행렬로 GPUmat에 효율적으로
% 전달할 수 있음을 보여 줍니다. 그다음 GPUmat의 fft 루틴으로 순방향/역방향
% fft와 행렬 조작을 수행합니다. 마지막으로 최종 이미지를 새로운 부동소수점
% Texture로 Psychtoolbox에 반환해 표시합니다. 비교를 위해 같은 단계를
% CPU에서 Matlab/Octave의 일반 fft 루틴으로도 수행합니다.
%
% 무료로 내려받을 수 있는 NVidia CUDA-5.0 SDK/Runtime과 무료 오픈소스
% GPUmat 툴박스, 그리고 컴퓨트 기능이 있는 NVidia 그래픽 카드가 필요합니다.
%
% 매개변수:
%
% 'fwidth' = 주파수 공간 단위로 나타낸 저대역(low-pass) 필터 커널의 폭.
%

% History:
% 5.02.2013  mk  Written.

% 기본 필터 폭은 11 단위입니다:
if nargin < 1 || isempty(fwidth)
    fwidth = 11;
end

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
w = PsychImaging('OpenWindow', screenid, 0);

try
    Screen('TextSize', w, 28);
    DrawFormattedText(w, 'Please be patient throughout the demo.\nSome benchmark steps are time intense...', 'center', 'center', 255);
    Screen('Flip', w);
    
    % 파일 시스템에서 우리가 아끼는 토끼 이미지를 읽어옵니다:
    bunnyimg = imread([PsychtoolboxRoot 'PsychDemos/konijntjes1024x768.jpg']);
    
    % 4채널 RGBA Texture를 만들 수 있도록 네 번째 중립 Alpha 채널을 추가합니다.
    % 왜일까요? NVidia의 CUDA처럼 일부 GPU 컴퓨트 API는 RGB Texture를
    % 좋아하지 않기 때문에, 오류를 피하려면 이렇게 해야 합니다:
    bunnyimg(:,:,4) = 255;
    
    % 부동소수점 Texture로 변환하기 위해 double 행렬로 바꾸고,
    % 색상 범위를 0-255에서 0-1로 정규화/변환합니다:
    dbunny = double(bunnyimg)/255;
    
    % 부동소수점 정밀도와 위쪽이 바로 선(upright) Texture 방향으로
    % Texture를 만듭니다. 그러면 GPUmat과 Psychtoolbox가 협력해 추가 처리를
    % 하는 것이 단순해집니다. 참고: 이 변환은 휘도(luminance) Texture를
    % 다루기 까다로운 RGB Texture로 바꿔 버리는데, 이런 Texture는 Linux와
    % 어쩌면 Windows에서만 동작하고 OSX에서는 동작하지 않습니다.
    % GPUmat 즉 NVidia의 CUDA 프레임워크와 함께 사용할 의도라면
    % 휘도 Texture를 넘기지 않는 것으로 이 문제를 피합니다.
    bunnytex = Screen('MakeTexture', w, dbunny, [], [], 2, 1);
    
    %% Matlab/Octave에서 FFT -> 조작 -> IFFT 주기를 한 번 실행해
    % 참고 자료로 삼습니다:
    
    % 2번째 레이어인 녹색 채널을 휘도에 대한 근사값으로 추출합니다:
    dbunny = dbunny(:,:,2);
    
    % 변환 전 영상을 보여 줍니다:
    close all;
    imshow(dbunny);
    title('Pre-FFT Bunny.');
    
    % CPU에서 Matlab/Octave로 2D-FFT를 수행합니다:
    f = fft2(dbunny);

    % DC 성분을 스펙트럼 "이미지"의 중앙으로 이동합니다:
    fs = fftshift(f);

    % 주파수 공간에서 저대역(low-pass) 필터를 정의합니다. 즉, FFT 변환된
    % 이미지의 FFT 스펙트럼과 요소별로 곱할 진폭 마스크입니다:
    % fwidth가 주파수를 제어합니다. 값이 작을수록 차단 주파수가 낮아집니다:
    hh = size(fs, 1)/2;
    hw = size(fs, 2)/2;
    [x,y] = meshgrid(-hw:hw,-hh:hh);
    mask = exp(-((x/fwidth).^2)-((y/fwidth).^2));
    
    % 간단하고 대충 하는 요령: 마스크와 주파수 스펙트럼의 크기가 맞도록
    % 마스크의 일부를 잘라냅니다. 집에서(또는 실제 연구 스크립트에서) 따라 하지 마세요!
    mask = mask(2:end, 2:end);
    
    figure;
    imshow(mask);
    title('Gaussian low pass filter mask for FFT space filtering:');

    tcpu = GetSecs;
    
    for trials = 1:10
        % 주파수 공간에서 fs를 필터 'mask'와 요소별로 곱해 저대역 필터링합니다:
        fs = fs .* mask;
        
        % 필터링된 fs의 시프트를 반대로 되돌립니다:
        f = ifftshift(fs);
        
        % CPU에서 Matlab/Octave로 2D 역 FFT를 수행합니다:
        b = ifft2(f);
    end
    
    tcpu = (GetSecs - tcpu) / trials;
    fprintf('Measured per trial runtime of CPU FFT: %f msecs [n=%i trials].\n', tcpu * 1000, trials);
    
    % 표시를 위해 실수 성분을 추출합니다:
    r = real(b);
    
    figure;
    imshow(r);
    title('Post-FFT->Filter->IFFT Bunny.');
    
    %% GPUmat / CUDA를 통해 GPU에서 FFT->처리->IFFT를 수행합니다:
    
    % 먼저 입력 이미지를 보여 줍니다:
    Screen('DrawTexture', w, bunnytex);
    Screen('TextSize', w, 28);
    DrawFormattedText(w, 'Original pre-FFT Bunny:\nPress key to continue.', 'center', 40, [255 255 0]);
    Screen('Flip', w);
    KbStrokeWait(-1);
    
    % RGBA 부동소수점 bunnytex로부터 입력 이미지를 담은 GPUsingle 행렬을 만듭니다:
    A = GPUTypeFromToGL(0, bunnytex, [], [], 0);
    
    % 2번째 레이어인 녹색 채널을 추출해 계속 사용합니다:
    % 참고: Psychtoolbox Texture로부터 만든 GPUsingle 행렬의 1번째 차원에는
    % 항상 "색상 채널"이 들어 있습니다:
    A = A(2, :, :);
    
    % fft2와 ifft2는 2D 입력 행렬에서만 동작하고 3D 행렬에서는 동작하지
    % 않으므로, A의 크기가 1인 1번째 차원을 제거하기 위해 squeeze를 적용합니다.
    % 크기가 1인 차원이 있어도 마찬가지입니다. 즉, 겉으로는 2D 행렬처럼
    % 보여도 3D 행렬이면 안 됩니다:
    A = squeeze(A);
    
    % GPU에서 순방향 2D FFT를 수행합니다:
    F = fft2(A);
    
    % GPU에서 처리합니다:
    
    % 먼저 스펙트럼의 원점(DC 성분 즉 0 Hz 주파수)을 FFT 이미지의
    % 중앙으로 이동합니다:
    FS = fftshift(F);
    
    % 진폭 스펙트럼을 생성하고 abs(FS)/100.0으로 1/100 크기로 조정한 뒤,
    % 이미지를 'fftmag' Texture로 변환해 표시합니다:
    fftmag = GPUTypeFromToGL(1, abs(FS)/100.0, [], [], 0);
    Screen('DrawTexture', w, fftmag);
    DrawFormattedText(w, 'Amplitude spectrum post-FFT Bunny:\nPress key to continue.', 'center', 40, [0 255 0]);
    Screen('Flip', w);
    KbStrokeWait(-1);
    
    % 위의 CPU 버전 필터 'mask'를 GPU 위의 행렬로 바꿉니다:
    % 'mask'는 Matlab/Octave에서 CPU의 fs 행렬 모양에 맞춰 생성되었으므로
    % 마스크도 전치해야 합니다. Matlab과 Octave는 열 우선(column-major) 저장을
    % 사용하는 반면 Psychtoolbox는 행 우선(row-major) 저장을 사용하므로,
    % Psychtoolbox Texture에서 얻은 모든 GPU 변수는 Matlab 버전에 대해
    % 전치되어 있습니다. 간단히 transpose하면 마스크가 GPU 형식에 맞게
    % 됩니다:
    FM = transpose(GPUsingle(mask));
    
    % GPU에서의 실행 시간을 측정합니다. cudaThreadSynchronize() 명령은
    % GetSecs()로 실제 GPU 타이밍을 측정하고 있음을 보장합니다:
    cudaThreadSynchronize;
    tgpu = GetSecs;

    for trials = 1:10
        % 필터 FM과 요소별로 곱해 진폭 스펙트럼을 필터링합니다:
        FS = FM .* FS;
        
        % 역 FFT를 준비하기 위해 DC 성분을 원래 위치로 되돌립니다:
        F = ifftshift(FS);
        
        % GPU에서 역 2D FFT를 처리합니다:
        B = ifft2(F);
    end
    
    cudaThreadSynchronize;
    tgpu = (GetSecs - tgpu) / trials;
    fprintf('Measured per trial runtime of GPU FFT: %f msecs [n=%i trials].\n', tgpu * 1000, trials);
    fprintf('Speedup GPU vs. CPU: %f\n', tcpu / tgpu);
    
    % 표시를 위해 실수 성분을 추출합니다:
    R = real(B);
    
    % Screen에서 처리/표시할 수 있도록 R을 다시 부동소수점 휘도 Texture 'tex'로
    % 변환합니다. 여기서는 Screen('MakeTexture') 같은 함수를 사용하지 않고
    % 까다로운 RGB Texture로 바꿔 버릴 정규화 단계도 거치지 않으므로,
    % 단일 레이어 행렬을 넘겨 휘도 Texture를 얻어도 괜찮습니다.
    tex = GPUTypeFromToGL(1, R, [], [], 0);
    
    % 표시합니다:
    Screen('DrawTexture', w, tex);
    DrawFormattedText(w, 'GPU-Processed FFT->Filter->IFFT Bunny:\nPress key to continue.', 'center', 40, [0 255 0]);
    Screen('Flip', w);
    KbStrokeWait(-1);
    
    % 창과 Texture를 닫기 전에 상호운용(interop) 캐시를 초기화합니다:
    GPUTypeFromToGL(4);
    
    % 창을 닫습니다. 창을 닫으면 모든 Texture도 함께 해제됩니다:
    sca;
    
    % 동기화 테스트 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', oldskip);
    
catch %#ok<CTCH>
    % 오류 처리.
    
    % 창과 Texture를 닫기 전에 상호운용(interop) 캐시를 초기화합니다:
    GPUTypeFromToGL(4);
    
    % 창을 닫습니다.
    sca;
    
    % 동기화 테스트 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', oldskip);
    
    psychrethrow(psychlasterror);
end

% 끝.
end

% GPUmat으로 GPU 가속 FFT를 수행하는 또 다른 방법에 대한 설명입니다.
% 아직 테스트하지 않았고 더 복잡하지만 성능은 더 높을 가능성이 있습니다:
%
%         fftType = cufftType;
%         fftDir  = cufftTransformDirections;
%
%         % FFT 플랜
%         plan = 0;
%         [status, plan] = cufftPlan2d(plan, size(d_A, 1), size(d_A, 2), fftType.CUFFT_R2C);
%         cufftCheckStatus(status, 'Error in cufftPlan2D');
%
%         % GPU FFT 실행
%         [status] = cufftExecR2C(plan, getPtr(d_A), getPtr(d_B), fftDir.CUFFT_FORWARD);
%         cufftCheckStatus(status, 'Error in cufftExecR2C');
%
%         % GPU IFFT 실행
%         [status] = cufftExecC2R(plan, getPtr(d_B), getPtr(d_A), fftDir.CUFFT_INVERSE);
%         cufftCheckStatus(status, 'Error in cufftExecC2C');
%
%         % CPU와 비교하면 결과는 1/N로 스케일해야 합니다
%         % h_B = 1/N*single(d_A);
%
%         [status] = cufftDestroy(plan);
%         cufftCheckStatus(status, 'Error in cuffDestroyPlan');
