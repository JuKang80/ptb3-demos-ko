function ContrastModulatedNoiseTheClumsyStyleDemo(noisesize, staticnoise)
% ContrastModulatedNoiseTheClumsyStyleDemo([noisesize=512] [, staticnoise=0])
%
% 이 데모는 낡은 구형 그래픽 하드웨어에서 대비 변조 노이즈(contrast modulated
% noise)를 렌더링하는 방법을 보여줍니다. 'noisesize' x 'noisesize' 픽셀 크기의
% 랜덤 노이즈가 담긴 직사각형 이미지를 만든 다음 화면에 그립니다.
%
% 실시간으로 노이즈의 대비를 변조하기 위해 알파 블렌딩(alpha-blending) 기법을
% 사용합니다. 이 데모에서는 마우스 포인터를 움직여 지름 50픽셀의
% "변조 디스크(modulation disk)"를 끌고 다닐 수 있습니다. 디스크 내부의 노이즈는
% 나머지 이미지(대비 'bgcontrast')와 다른 대비 'fgcontrast'를 가집니다
% (fgcontrast와 bgcontrast는 코드 상단 참고).
%
% 커서 왼쪽/오른쪽 키를 누르면 디스크 내부 대비를 0.01 단위로 감소/증가시킬 수
% 있습니다. 커서 위쪽 키를 누르면 디스크 내부 대비를 바깥 대비와 같게 설정합니다.
% ESCAPE 키를 누르면 데모가 종료됩니다.
%
% 선택 인자 'staticnoise'를 1로 설정하면 매 프레임마다 바뀌는 노이즈 대신
% 고정된(static) 노이즈 이미지를 렌더링합니다. 노이즈 텍스처를 매 프레임 다시
% 만들 필요가 없어 더 빠릅니다.
%
% 어떻게 동작할까요? 기본적으로 표준 Screen 2D 그리기 명령으로 "대비 값 가중치 맵"을
% 알파 채널에 그려서, 알파 채널이 0.0~1.0 사이의 대비 값을 1/256 단위로
% 인코딩하도록 합니다. 그런 다음 고정 대비의 노이즈 텍스처를 프레임버퍼에 그리고,
% 알파 블렌딩 하드웨어가 알파 채널의 값으로 그려진 노이즈 텍스처의 대비를
% 변조하는 일을 맡습니다.
%
% 하드웨어 요구 사항: MacOS/X에서 ATI Radeon 8500 이상, NVidia Geforce2 이상.
% Intel MacBook의 Intel-GMA 950에서는 동작하지 않습니다!
%
% 한계: 이 데모는 구형 그래픽 하드웨어에서 실행되도록 만들어졌기 때문에,
% 매우 우아하고 유연하며 빠른 구현을 가능하게 해 주는 Psychtoolbox imaging
% pipeline을 사용할 수 없습니다. 하드웨어 제약을 최대한 우회하려고 여기서는
% 여러 번 그리는(multi-pass) 방식을 사용합니다. 이 방식의 한계는 다음과 같습니다.
% 대비 변조는 0.0~1.0으로 제한되며 정밀도는 256단계로 제한됩니다. 노이즈
% 행렬을 클램핑하면("일반적인" 8비트 256 회색 레벨 범위에 맞춰야 함) 노이즈
% 분포가 원치 않는 방식으로 바뀔 수 있습니다. 여기서 쓰는 multi-pass 방식은
% 상당히 비효율적이어서 다시 그리기 속도가 꽤 낮습니다. 예를 들어 ATI Radeon
% X1600이 장착된 빠른 MacBookPro에서 최대 15fps 정도입니다.
%
% 최신 그래픽 하드웨어(ATI Radeon X1000 이상, NVidia Geforce 6000 이상)가 있다면
% 대신 ContrastModulatedNoiseTheElegantStyleDemo.m을 참고하세요. 그 데모는 imaging
% pipeline을 활용해 자극 프로그래밍을 크게 단순화하고, 여기서 소개한 방식의
% 거의 모든 제한을 없애 줍니다. 그쪽이 달성할 수 있는 다시 그리기 속도도 훨씬
% 높습니다!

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

% 제어 키 할당: 노이즈의 대비를 증가/감소시키기 위한 커서 왼쪽/오른쪽 키:
KbName('UnifyKeyNames');
leftArrow = KbName('LeftArrow');
rightArrow = KbName('RightArrow');
upArrow = KbName('UpArrow');
escape = KbName('ESCAPE');

% 화면 ID가 가장 큰 화면에 온스크린 창을 엽니다. 창의 배경 클리어 색은
% RGB==128==중립 50% 회색이고 알파값은 0입니다. 알파 채널은 ...를
% 저장하는 데 사용됩니다.
screenid=max(Screen('Screens'));

try

    % OpenGL을 초기화하되 2D 그리기용으로만 초기화합니다. 저수준 OpenGL 명령
    % glBlendFunc()를 사용하려면 이 초기화가 필요합니다:
    InitializeMatlabOpenGL([],[],1);
    [win, winRect] = Screen('OpenWindow', screenid, 128);

    % 값이 0 이상인 노이즈용 오프스크린 창을 만듭니다:
    positivenoise = Screen('OpenOffscreenWindow', win, [0 0 0 0]);

    % 값이 0 미만인 노이즈용 오프스크린 창을 만듭니다:
    negativenoise = Screen('OpenOffscreenWindow', win, [0 0 0 0]);

    i=0;
    tonset = [];

    % 처음에는 마우스 커서를 창 중앙에 놓습니다:
    [x, y] = RectCenter(winRect);
    SetMouse(x, y, win);
    HideCursor;
    
    % 메인 자극 그리기 루프:
    while 1
        % 프레임 카운터를 증가시킵니다:
        i=i+1;
        
        % 마우스 위치를 조회합니다. 이 위치가 "변조 디스크"의 중심이 됩니다:
        [x, y] = GetMouse(win);
        
        % 그릴 변조 타원(modulation oval)의 대상 사각형을 계산합니다:
        dstrect = CenterRectOnPoint([0 0 50 50], x, y);

        % staticnoise를 1로 설정하면 노이즈 텍스처를 한 번만 생성합니다.
        % 이렇게 하면 "노이즈 생성 오버헤드"와 실제 그리기 오버헤드를
        % 분리해서 볼 수 있습니다:
        if i==1 || staticnoise == 0
            % 평균 0, 표준편차 1.0인 noisesize x noisesize 크기의 랜덤 노이즈
            % 행렬을 생성합니다:
            noisematrix = randn(noisesize) * 255;

            % 다음 변환에는 문제가 있습니다. 0~1.0 사이의 크기를 0-255로 매핑하는데,
            % 이 크기 범위를 벗어나는 값은 255를 초과하는 픽셀 값을 만들어 결국
            % 0-255 범위로 되감기(재매핑)됩니다. 이는 노이즈 분포를 상당히
            % 바꿔 놓습니다! 대안으로 표준편차를 훨씬 작게 해서 노이즈를 생성하면
            % 대부분의 경우 이를 피할 수 있습니다...
            
            % 양수 값만 담은 텍스처로 변환합니다:
            positivenoisetex = Screen('MakeTexture', win, max(0, noisematrix));

            % 음수 값만 담되 양수가 되도록 부호를 뒤집은 텍스처로 변환합니다:
            negativenoisetex = Screen('MakeTexture', win, -1 * min(0, noisematrix));
        end
            
        % 표준 가산(additive) 블렌딩을 활성화합니다:
        glBlendEquation(GL.FUNC_ADD);

        % 오프스크린 창의 알파 채널을 사용해 노이즈의 변조 이득(modulation gain)을
        % 정의합니다. 예: 알파값 0 = 대비 0. 알파값 255 = 최대 대비 1.0,
        % 알파값 128 = 대비 128/255 == 약 50% 또는 0.5.
        % 먼저 창 전체의 알파 채널을 기본 "배경" 대비 bgcontrast로 초기화해야
        % 합니다. 이를 위해 알파 블렌딩을 비활성화합니다:

        Screen('Blendfunction', positivenoise, GL_ONE, GL_ZERO);
        Screen('FillRect', positivenoise, [0 0 0 255 * bgcontrast]);

        % 이제 알파 채널의 일부 영역을 "변조" 이미지로 덧그립니다. 이 이미지는
        % 다른 대비 'fgcontrast'를 인코딩하는 알파값을 담고 있습니다. 이 그리기
        % 작업이 끝나면 알파 채널에는 최종 "대비 변조 지형(contrast modulation
        % landscape)"이 담깁니다:
        %Screen('DrawDots', positivenoise, [x y], 50, [0 0 0 255 * fgcontrast], [], 1);
        Screen('FillOval', positivenoise, [0 0 0 255 * fgcontrast], dstrect);

        % 이제 positivenoise 텍스처를 그리고, 그려지는 노이즈 색 픽셀을 대상
        % 알파 채널과 알파 블렌딩해 들어오는 색 값에 저장된 알파값을 곱합니다.
        % 사실상 대비 변조입니다:
        Screen('Blendfunction', positivenoise, GL_DST_ALPHA, GL_ZERO);
        
        % 끝의 추가 0은 bilinear 필터링을 강제로 비활성화합니다. 정상 동작하는
        % 하드웨어에서는 꼭 필요하지 않지만, 노이즈 값이 오프스크린 창에
        % 1:1로 정확히 복사(blit)되도록 하는 추가 안전장치입니다:
        Screen('DrawTexture', positivenoise, positivenoisetex, [], [], [], 0);
        
        % 이제 positivenoise 오프스크린 창에는 올바르게 대비 변조된 노이즈 이미지가
        % 담겼지만 양수 노이즈 값만 있습니다. 이제 음수 노이즈 값에 대해 같은
        % 과정을 반복합니다:
        
        Screen('Blendfunction', negativenoise, GL_ONE, GL_ZERO);
        Screen('FillRect', negativenoise, [0 0 0 255 * bgcontrast]);

        % 이제 알파 채널의 일부 영역을 "변조" 이미지로 덧그립니다. 이 이미지는
        % 다른 대비 'fgcontrast'를 인코딩하는 알파값을 담고 있습니다. 이 그리기
        % 작업이 끝나면 알파 채널에는 최종 "대비 변조 지형(contrast modulation
        % landscape)"이 담깁니다:
        % Screen('DrawDots', negativenoise, [x y], 50, [0 0 0 255 * fgcontrast], [], 1);
        Screen('FillOval', negativenoise, [0 0 0 255 * fgcontrast], dstrect);

        % 이제 positivenoise 텍스처를 그리고, 그려지는 노이즈 색 픽셀을 대상
        % 알파 채널과 알파 블렌딩해 들어오는 색 값에 저장된 알파값을 곱합니다.
        % 사실상 대비 변조입니다:
        Screen('Blendfunction', negativenoise, GL_DST_ALPHA, GL_ZERO);
        
        % 끝의 추가 0은 bilinear 필터링을 강제로 비활성화합니다. 정상 동작하는
        % 하드웨어에서는 꼭 필요하지 않지만, 노이즈 값이 오프스크린 창에
        % 1:1로 정확히 복사(blit)되도록 하는 추가 안전장치입니다:
        Screen('DrawTexture', negativenoise, negativenoisetex, [], [], [], 0);
        
        % 이제 최종 이미지를 온스크린 창의 백버퍼에 합성합니다. 먼저 양수 노이즈
        % 이미지를 가산 모드로 그려 대비 변조된 양수 노이즈 픽셀을 50% 회색
        % 배경색에 더합니다:
        Screen('Blendfunction', win, GL_ONE, GL_ONE);
        Screen('DrawTexture', win, positivenoise, [], [], [], 0);
        
        % 이제 음수 노이즈 이미지를 감산 모드로 그립니다. 프레임버퍼의 현재
        % 내용에서 노이즈 픽셀을 뺍니다:
        glBlendEquation(GL.FUNC_REVERSE_SUBTRACT);
        Screen('DrawTexture', win, negativenoise, [], [], [], 0);
        
        % 표준 가산(additive) 블렌딩을 활성화합니다:
        glBlendEquation(GL.FUNC_ADD);
        
        % 이 시점에서 최종 이미지가 온스크린 창의 백버퍼에 준비되어야 합니다.
        % 이제 화면에 Flip할 준비가 되었습니다:
        tonset(i) = Screen('Flip', win);

        % 동적 노이즈의 경우 노이즈 텍스처를 해제합니다.
        if ~staticnoise
            Screen('Close', positivenoisetex);
            Screen('Close', negativenoisetex);
        end
        
        % 키보드 입력을 확인합니다:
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

        % 준비 완료. 다음 루프 반복으로 넘어갑니다:
    end

    % 완료. 화면을 닫고 끝냅니다:
    ShowCursor;
    sca;
    
    % 다시 그리기 평균 계산 시간을 계산합니다:
    avgredrawtime = mean(diff(tonset)) * 1000
    plot(diff(tonset));
    
    % 완료.
    return;
catch
    % 오류 발생. 화면을 닫고 커서를 표시한 뒤 오류를 다시 던집니다:
    ShowCursor;
    sca;
    psychrethrow(psychlasterror);
end
