function VideoCaptureToMatlabDemo(deviceIndex)
% VideoCaptureToMatlabDemo([deviceIndex])
%
% 비디오 데이터를 캡처해 Matlab/Octave 행렬로 반환하는 방법을 보여주는
% 아주 간단한 데모입니다.
%
% 이 데모는 비디오 장치에서 비디오 캡처를 시작합니다. 장치는 자동으로
% 감지되거나 선택적 인자 'deviceIndex'로 지정할 수 있습니다. 이미지를
% texture로 요청해 PTB onscreen window에 표시하는 대신, 이미지를 rawImage
% 행렬에 raw 데이터로 요청합니다. rawImage를 표준 Matlab/Octave 이미지
% 행렬 형식으로 변환한 뒤 imshow()로 일반 figure 창에 이미지를 표시합니다.
%
% 아무 키나 누르거나 600초를 기다리면 데모가 끝납니다.
%

AssertOpenGL;

% 기본값은 사용할 비디오 장치를 자동 감지하는 것입니다:
if nargin < 1
    deviceIndex = [];
end

try
    % 아주 작은 창(10 x 10 픽셀)을 엽니다. 비디오 캡처 함수에는
    % 'win'dowhandle을 넘겨야 하기 때문입니다. 시작 시 타이밍
    % 테스트는 건너뜁니다...
    skipsync = Screen('Preference','SkipSyncTests', 2);

    % 고정밀 timestamping을 끕니다:
    timstampm = Screen('Preference', 'VBLTimestampingMode', -1);
    
    % ... 사용자에게 아무것도 보여줄 필요가 없으니 창을 완전히
    % 보이지 않게 만듭니다. shielding level -1이 이 역할을 합니다:
    winlevel = Screen('Preference','WindowShieldinglevel', -1);
    
    % 10 x 10 픽셀 크기의 보이지 않는 더미 창을 엽니다:
    win = Screen('OpenWindow', 0, 0, [0 0 10 10]);
    
    % 비디오 캡처 장치를 열고 640 x 480 픽셀 해상도를 요청합니다:
    grabber = Screen('OpenVideoCapture', win, deviceIndex, [0 0 640 480],[],[],[],[],[],[],8);
    
    % 요청한 30 fps로 저지연 캡처를 시작합니다:
    Screen('StartVideoCapture', grabber, 30, 1);
    
    oldpts = 0;
    count = 0;
    t=GetSecs;
    
    % 600초 동안 또는 키를 누를 때까지 캡처합니다:
    while (GetSecs - t) < 600
        if KbCheck
            break;
        end
        
        % 캡처된 다음 이미지를 'rawImage'로 가져옵니다. 'waitforImage=2'
        % 플래그는 texture 생성을 비활성화하므로 'tex'는 실제로 빈
        % 핸들입니다. 'specialMode'=2 플래그는 비디오 데이터를 행렬로
        % 요청합니다:
        [tex pts nrdropped rawImage]=Screen('GetCapturedImage', win, grabber, 2, [], 2); %#ok<ASGLU>

        % 반환된 이미지 행렬의 클래스를 표시합니다:
        matrixClassIs = class(rawImage)
        
        % Matlab 창에 기록과 통계 정보를 출력합니다:
        if count > 0
            % 차이를 계산합니다:
            delta = (pts - oldpts) * 1000;
            fprintf('%.4f\n', delta);
        end
        oldpts = pts;
        
        % rawImage 행렬을 Matlab의 imshow()로 표시하기에 적합한 행렬로
        % 변환합니다. imshow는 높이 x 너비 x 3 color 행렬을 요구하는데,
        % rawImage는 c x 너비 x 높이 행렬이며 luminance 데이터면 c=1,
        % RGB 데이터면 c=3 또는 4이고, 4번째 성분이 있으면 쓸모없는
        % alpha channel입니다.
        channels = min(size(rawImage,1), 3);
        for ci=1:channels
            if channels == 1
                tci=1;
            else
                tci = 4 - ci;
            end
            matImage(1:size(rawImage,3), 1:size(rawImage,2), tci) = transpose(squeeze(rawImage(ci,:,:))); %#ok<AGROW>
        end
        
        % figure 창에 이미지를 표시합니다:
        imshow(matImage);

        % 이미지에서 서로 다른 값의 개수를 세어 출력합니다 - 순수 bitdepth를
        % 가늠하는 지표입니다:
        uniquevalues = length(unique(matImage(:)))
        
        drawnow;
        count = count + 1;
    end
    
    telapsed = GetSecs - t;
    
    % 캡처를 멈추고 엔진과 onscreen window를 닫습니다:
    Screen('StopVideoCapture', grabber);
    Screen('CloseVideoCapture', grabber);
    sca;
    
    % Preference 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', skipsync);
    Screen('Preference', 'VBLTimestampingMode', timstampm);
    Screen('Preference','WindowShieldinglevel', winlevel);
    
    avgfps = count / telapsed;
    fprintf('\n\nElapsed time %f secs, average fps %f.\n', telapsed, avgfps);
    
catch %#ok<CTCH>
    % 창을 닫고 캡처 엔진을 종료합니다:
    sca;
    
    % Preference 설정을 복원합니다:
    Screen('Preference','SkipSyncTests', skipsync);
    Screen('Preference', 'VBLTimestampingMode', timstampm);
    Screen('Preference','WindowShieldinglevel', winlevel);
    
    % 오류를 다시 던집니다:
    psychrethrow(psychlasterror);
end
