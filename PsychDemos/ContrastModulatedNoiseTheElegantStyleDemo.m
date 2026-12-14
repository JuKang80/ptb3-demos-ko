function ContrastModulatedNoiseTheElegantStyleDemo(noisesize, staticnoise)
% ContrastModulatedNoiseTheElegantStyleDemo([noisesize=512] [, staticnoise=0])
%
% 이 데모는 Psychtoolbox의 imaging pipeline과 고정밀(high precision) 프레임버퍼를
% 사용해, 최신 그래픽 하드웨어에서 대비 변조 노이즈(contrast modulated noise)를
% 효율적으로 렌더링하는 방법을 보여줍니다.
%
% 'noisesize' x 'noisesize' 픽셀 크기의 랜덤 노이즈가 담긴 직사각형 이미지를
% 만든 다음 화면에 그립니다.
%
% 실시간으로 노이즈의 대비를 변조하기 위해 알파 블렌딩(alpha-blending) 기법을
% 사용합니다. 이 데모에서는 마우스 포인터를 움직여 지름 50픽셀의 "변조 디스크(modulation disk)"를
% 끌고 다닐 수 있습니다. 디스크 내부의 노이즈는 나머지 이미지(대비 'bgcontrast')와 다른
% 대비 'fgcontrast'를 가집니다(fgcontrast와 bgcontrast는 코드 상단 참고).
%
% 커서 왼쪽/오른쪽 키를 누르면 디스크 내부 대비를 0.01 단위로 감소/증가시킬 수 있습니다.
% 커서 위쪽 키를 누르면 디스크 내부 대비를 바깥 대비와 같게 설정합니다.
% ESCAPE 키를 누르면 데모가 종료됩니다.
%
% 선택 인자 'staticnoise'를 1로 설정하면 매 프레임마다 바뀌는 노이즈 대신
% 고정된(static) 노이즈 이미지를 렌더링합니다. 노이즈 텍스처를 매 프레임 다시
% 만들 필요가 없어 더 빠릅니다.
%
% 어떻게 동작할까요? 기본적으로 표준 Screen 2D 그리기 명령으로 "대비 값 가중치 맵(contrast values weight map)"을
% 알파 채널에 그려서, 알파 채널이 0.0~1.0 사이의 대비 값을 인코딩하도록 합니다.
% 그런 다음 고정 대비의 노이즈 텍스처를 프레임버퍼에 그리고, 알파 블렌딩 하드웨어가
% 알파 채널의 값으로 그려진 노이즈 텍스처의 대비를 변조하는 일을 맡습니다.
%
% 하드웨어 요구 사항: ATI Radeon X-1000 이상, NVidia Geforce 6000 이상.
% 최대의 재미를 위해 Radeon HD2000/3000/... 또는 Geforce-8000/9000/... 하드웨어를
% 권장합니다!
%
% 표준 2D 그리기 명령에서 허용되는 대비 값 범위는 MacOS/X에서는 0.0~1.0으로
% 제한되지만, MS-Windows나 GNU/Linux에서는 제한되지 않습니다. 정밀도는 16bpc float로
% 설정되어 있어 소수점 아래 약 3자리, 즉 1024개의 구분 가능한 레벨을 표현합니다.
% 최신 ATI HD-2000 및 NVidia Geforce 8000 하드웨어에서는 이 스크립트의 한 줄짜리
% 코드 수정만으로 이 한도를 32bpc float -- 소수점 아래 약 6.5자리, 약 800만 개의
% 구분 가능한 레벨 -- 로 올릴 수 있습니다 ;-)

% History:
% 5.9.2007 Written (MK).

% PTB-3에서 실행 중인가?
AssertOpenGL;

if nargin < 1
    noisesize = [];
end

if isempty(noisesize)
    noisesize = 512;
end

if nargin < 2
    staticnoise = [];
end

if isempty(staticnoise)
    staticnoise = 0;
end

bgcontrast = 0.2;
fgcontrast = 0.4;

% 제어 키 할당: 커서 왼쪽/오른쪽 키로 노이즈의 대비를
% 증가/감소시킵니다:
KbName('UnifyKeyNames');
leftArrow = KbName('LeftArrow');
rightArrow = KbName('RightArrow');
upArrow = KbName('UpArrow');
escape = KbName('ESCAPE');

% 화면 ID가 가장 큰 화면에 온스크린 창을 엽니다:
screenid=max(Screen('Screens'));

try
    % 온스크린 창 열기: 알파 블렌딩을 지원하면 색상 성분당 32비트
    % 부동소수점 프레임버퍼를 요청합니다. 그렇지 않으면 시스템은
    % 색상 성분당 16비트 프레임버퍼로 폴백합니다:
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
    [win, winRect] = PsychImaging('OpenWindow', screenid);

    % 이제부터는 정규화된 색상 범위를 사용합니다. 모든 색상 값은
    % 기존의 0~255 범위 대신 0.0~1.0 사이의 숫자로 지정합니다.
    % 이 방식이 더 직관적입니다:
    Screen('ColorRange', win, 1, 0);
    
    % 온스크린 창 전체를 중립적인 50% 밝기 배경색과 알파 채널 값
    % 'bgcontrast'로 채웁니다. 이것이 clear color가 됩니다. 각 Screen('Flip') 후에
    % 백버퍼는 이 중립적인 50% 밝기 회색과 기본 'bgcontrast' 배경 노이즈 대비
    % 수준으로 다시 지워집니다:
    Screen('FillRect', win, [0.5 0.5 0.5 bgcontrast]);
    
    i=0;
    tonset = [];

    % 첫 노이즈 행렬을 루프 밖에서 만듭니다:
    noisematrix = randn(noisesize);
    
    % 처음에는 마우스 커서를 창 중앙에 둡니다:
    [x, y] = RectCenter(winRect);
    SetMouse(x, y, win);
    HideCursor;
    
    % 처음에 수직 동기화(retrace)에 맞춥니다:
    Screen('Flip', win);
    
    % 메인 자극 그리기 루프:
    while 1
        % 프레임 카운터 증가:
        i=i+1;
        
        % staticnoise가 1이면 노이즈 텍스처를 한 번만 생성합니다.
        % 이렇게 하면 "노이즈 생성 오버헤드"와 실제 그리기 오버헤드를
        % 분리해서 볼 수 있습니다:
        if i==1 || staticnoise == 0
            % Matlab 'noisematrix'를 16bpc 부동소수점 노이즈 텍스처로 변환합니다:
            noisetex = Screen('MakeTexture', win, noisematrix, [], [], 1);
        end
        
        % 알파 블렌딩을 끄고, 새 픽셀로 프레임버퍼를 그대로
        % 덮어쓸 수 있게 합니다:
        Screen('Blendfunction', win, GL_ONE, GL_ZERO);
        
        % 이제 온스크린 창 알파 채널의 일부 영역을 "변조(modulation)" 이미지로
        % 덧그립니다. 이 이미지는 다른 대비 'fgcontrast'를 인코딩하는 알파 값을
        % 담고 있습니다. 이 그리기 작업이 끝나면 알파 채널은 최종적인
        % "대비 변조 지형(contrast modulation landscape)"을 담게 됩니다:
        Screen('DrawDots', win, [x y], 50, [0.5 0.5 0.5 fgcontrast], [], 1);

        % 일부 그래픽 하드웨어 + 운영체제 조합에서는 Screen('ColorRange', win, 1,
        % 1); 을 사용할 때 'DrawDots'가 둥근 점을 그리지 못합니다. 그런 경우에는
        % 'FillOval'을 사용해 둥근 점을 그리면 됩니다:
        % Screen('FillOval', win, [0.5 0.5 0.5 fgcontrast], OffsetRect([0 0 50 50], x-25, y-25));

        % 이제 노이즈 텍스처를 그리고, 그려지는 노이즈 색상 픽셀을 대상 알파 채널과
        % 알파 블렌딩하여 들어오는 색상 값을 저장된 알파 값과 곱합니다.
        % 이는 사실상 대비 변조입니다. GL_ONE은 최종 대비 변조 노이즈 픽셀을
        % 창의 현재 내용, 즉 중립 회색 배경에 더하라는 뜻입니다.
        Screen('Blendfunction', win, GL_DST_ALPHA, GL_ONE);
        
        % 끝에 붙은 추가 0은 이중선형 필터링(bilinear filtering)을 강제로 끕니다.
        % 올바르게 동작하는 하드웨어에서는 꼭 필요한 것은 아니지만,
        % 노이즈 값이 오프스크린 창으로 일대일로(1:1) 전달되도록 하는
        % 추가 안전장치입니다:
        Screen('DrawTexture', win, noisetex, [], [], [], 0);
            
        % 이 시점에서 최종 이미지가 온스크린 창의 백버퍼에 준비되어 있어야 합니다.
        % 화면에 플립할 준비가 된 것입니다...
        
        % 정리: 매 그려진 프레임마다 노이즈 텍스처를 다시 만드는 동적 노이즈
        % 경우에는 노이즈 텍스처를 해제합니다:
        if ~staticnoise
            Screen('Close', noisetex);
        end

        % PTB에 모든 그리기 명령이 끝났다고 알립니다. 이렇게 하면 그래픽 하드웨어가
        % 모든 그리기와 이미지 처리를 병렬로 수행하는 동안, 우리는 그래픽과 무관한
        % Matlab 코드(여기서는 랜덤 노이즈 생성, 키보드 및 마우스 조회)를
        % 실행할 수 있습니다:
        Screen('DrawingFinished', win);
                
        % 이제 Screen()과 무관한 작업들:
        if ~staticnoise
            % 다음 루프 반복에서 사용할, 평균 0, 표준편차 1.0인 noisesize x noisesize
            % 랜덤 노이즈 행렬을 생성합니다:
            noisematrix = randn(noisesize);
        end
        
        % 키보드 조회:
        [isdown secs keycode] = KbCheck;
        if isdown
            if keycode(escape)
                break;
            end
            
            if keycode(leftArrow)
                fgcontrast = max(0, fgcontrast - 0.01);
            end
            
            if keycode(rightArrow)
                fgcontrast = min(1, fgcontrast + 0.01);
            end
            
            if keycode(upArrow)
                fgcontrast = bgcontrast;
            end
        end

        % 마우스 위치 조회: 이 위치가 "변조 디스크"의 중심이 됩니다:
        [x, y] = GetMouse(win);

        % 준비 완료. 자극 제시 시작을 요청합니다:
        tonset(i) = Screen('Flip', win);

        % 준비 완료. 다음 루프 반복으로:
    end

    % 마지막으로 한 번 더 플립:
    Screen('Flip', win);

    % 끝. 화면을 닫고 종료합니다:
    ShowCursor;
    sca;
    
    % 다시 그리기에 걸린 평균 계산 시간:
    avgredrawtime = mean(diff(tonset)) * 1000
    %plot(diff(tonset));
    
    % 끝.
    return;
catch
    % 오류. 화면을 닫고 커서를 보이게 한 뒤 오류를 다시 던집니다:
    ShowCursor;
    sca;
    psychrethrow(psychlasterror);
end
