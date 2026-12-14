function VideoCaptureDemo(fullscreen, fullsize, roi, depth, fps, deviceId, cameraname, bpc)
% 내장 비디오 캡처 엔진의 간단한 사용법을 보여 줍니다.
%
% VideoCaptureDemo([fullscreen=0][, fullsize=0][, roi][, depth][, fps=realmax][,deviceId=0][, cameraname][, bpc=8])
%
% VideoCaptureDemo는 컴퓨터에 연결되어 지원되는 첫 번째 카메라(예: Apple
% Macintosh 컴퓨터의 내장 iSight)를 초기화한 뒤, 캡처한 비디오 영상을
% Psychtoolbox 창에 표시합니다.
%
% 기본적으로 주어진 해상도에서 가능한 최대 캡처 속도를 요청하며, 캡처한 각
% 프레임의 타임코드와 프레임 간 간격을 화면 왼쪽 위 모서리에 표시합니다.
% ESCape 키를 누르면 데모가 종료됩니다.
%
% ImagingVideoCaptureDemo, VideoDelayloopMiniDemo 및 몇 가지 다른 유용한
% 데모도 참고하세요.
%
% 선택적 매개변수:
%
% 'fullscreen' 0이 아닌 값으로 설정하면 평소처럼 전체 화면 창에 영상을
% 표시하고, 그렇지 않으면 일반 GUI 창을 사용합니다.
%
% 'fullsize' 1로 설정하면 카메라 영상을 화면 해상도에 맞게 확대하여
% 원래 종횡비는 유지한 채 최대한 많은 화면 영역을 채우도록 합니다.
%
% 'roi' 카메라 영상에서 표시할 직사각형 하위 영역을 선택합니다. 기본값은
% 가능한 경우 카메라의 전체 영역입니다. 일부 드라이버에 버그가 있어 모든
% 설정에서 제대로 동작하지 않을 수 있으므로, 일부 카메라에서는 이 매개변수를
% 조정해야 할 수 있습니다.
%
% 'depth' 색상 채널 수입니다. 1 = grayscale, 3 = rgb, 4 = rgba 등.
%
% Microsoft Surface Pro 6 태블릿 및 유사 기기를 위한 팁: 내장 카메라는
% 'depth' 매개변수를 YUV-I420용 값 6으로 명시적으로 지정해야만 동작합니다.
% 이는 2020년 12월 기준 Windows-10(20H2)에서 내장 카메라의 특이한 동작으로
% 보입니다.
%
% 'fps' 목표 캡처 프레임레이트입니다. 생략하면 주어진 해상도와 색 심도에서
% 가능한 최댓값을 사용합니다.
%
% 'deviceId' 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템
% 기본 장치입니다.
%
% Linux 팁: 표준이 아닌 비디오 형식으로만 영상을 제공하는 특이한 카메라를
% 사용하는데 Psychtoolbox가 이를 자동으로 처리하지 못하고 GStreamer 오류
% (예: "source crop failed" 또는 "negotiation error")를 내며 중단된다면,
% "clear all"을 실행하거나 새로 시작한 뒤 다음 명령을 추가하여 문제를 우회할
% 수 있습니다: setenv('GST_V4L2_USE_LIBV4L2','1');
% 그러면 GStreamer나 Psychtoolbox가 아직 자동으로 처리하지 못하는 일부 비디오
% 형식을 변환할 수 있는 도우미 라이브러리를 사용하게 됩니다. 어쨌든 문제가
% 있다면 Psychtoolbox 사용자 포럼에 보고해 주시면, 향후 Psychtoolbox
% 버전에서 해당 카메라 모델을 자동으로 처리할 수 있도록 추가하겠습니다.
%
% 'cameraname' 비디오 캡처 장치를 선택할 때 사용하는 이름 문자열입니다.
% 'deviceId'가 음수인 경우에만 적용되며, 일부 비디오 캡처 플러그인에서만
% 지원됩니다. 기본값은 없음입니다.
%
% 'bpc' 채널당 비트 수로 표현한 선택적 비트 심도입니다. 기본값은 일반적인
% 8 bpc이지만 일부 카메라는 최대 16 bpc를 지원합니다. 16 bpc로 설정하면
% 해당 카메라가 "HDR" 데이터를 제공하도록 유도합니다. 보통 고급 FireWire
% 카메라와 dc1394 캡처 엔진에서 동작합니다. 일반 소비자용 카메라와 기본
% GStreamer 캡처 엔진에서는 잘 동작하지 않을 가능성이 큽니다. 설령
% 동작하더라도 camerabin1 플러그인이 있는 Linux나 소스에서 빌드한 GStreamer를
% 사용하는 OSX에서만 가능할 것입니다.
%

% History:
% Written sometimes 2006 by MK.

AssertOpenGL;

if nargin < 1
    fullscreen=[];
end

if isempty(fullscreen)
    fullscreen=0;
end;

if nargin < 2
    fullsize=[];
end

if isempty(fullsize)
    fullsize=0;
end

if nargin < 3
    roi = [];
end

if nargin < 4
    depth = [];
end

if nargin < 5
    fps = realmax;
end

if nargin < 6
    deviceId = [];
end

if nargin < 7
    cameraname = [];
end

if nargin < 8
    % bpc의 내부 기본값은 8 bpc입니다:
    bpc = [];
end

screenid=max(Screen('Screens'));

try
    if fullscreen<1
        win=Screen('OpenWindow', screenid, 0, [0 0 800 600]);
    else
        win=Screen('OpenWindow', screenid, 0);
    end;
    
    % 우선 빈 화면으로 Flip합니다:
    Screen('Flip',win);
    
    % 안내 텍스트의 글자 크기를 설정합니다. Linux에서는 24픽셀도 괜찮습니다.
    Screen('TextSize', win, 24);
    
    grabber = Screen('OpenVideoCapture', win, deviceId, roi, depth, [], [], cameraname, [], [], bpc);
    %brightness = Screen('SetVideoCaptureParameter', grabber, 'Brightness',383)
    %exposure = Screen('SetVideoCaptureParameter', grabber, 'Exposure',130)
    %gain = Screen('SetVideoCaptureParameter', grabber, 'Gain')
    %gamma = Screen('SetVideoCaptureParameter', grabber, 'Gamma')
    %shutter = Screen('SetVideoCaptureParameter', grabber, 'Shutter', 7)
    %Screen('SetVideoCaptureParameter', grabber, 'PrintParameters')
    %vendor = Screen('SetVideoCaptureParameter', grabber, 'GetVendorname')
    %model  = Screen('SetVideoCaptureParameter', grabber, 'GetModelname')
    %fps  = Screen('SetVideoCaptureParameter', grabber, 'GetFramerate')
    %roi  = Screen('SetVideoCaptureParameter', grabber, 'GetROI')
    
    for repcount=1:1
        Screen('StartVideoCapture', grabber, fps, 1);
        
        dstRect = [];
        oldpts = 0;
        count = 0;
        t=GetSecs;
        while (GetSecs - t) < 600
            if KbCheck
                break;
            end;
            
            [tex pts nrdropped,intensity]=Screen('GetCapturedImage', win, grabber, 1); %#ok<ASGLU,NASGU>
            % fprintf('tex = %i  pts = %f nrdropped = %i\n', tex, pts, nrdropped);
            
            if (tex>0)
                % 필요한 경우 변환을 처음 한 번 설정합니다:
                if fullsize && (count == 0)
                    texrect = Screen('Rect', tex);
                    winrect = Screen('Rect', win);
                    sf = min([RectWidth(winrect) / RectWidth(texrect) , RectHeight(winrect) / RectHeight(texrect)]);
                    dstRect = CenterRect(ScaleRect(texrect, sf, sf) , winrect);
                end
                
                % texinfo = Screen('Getwindowinfo', tex)
                % outintens = intensity
                
                % 프레임그래버에서 가져온 새 Texture를 그립니다.
                Screen('DrawTexture', win, tex, [], dstRect);
                
                %Screen('glPopMatrix', win);
                
                % pts를 출력합니다:
                Screen('DrawText', win, sprintf('%.4f', pts - t), 0, 0, 255);
                if count>0
                    % 델타 값을 계산합니다:
                    delta = (pts - oldpts) * 1000;
                    oldpts = pts;
                    Screen('DrawText', win, sprintf('%.4f', delta), 0, 20, 255);
                end;
                
                % 화면에 표시합니다.
                Screen('Flip', win);
                Screen('Close', tex);
                tex=0; %#ok<NASGU>
            end;
            count = count + 1;
        end;
        telapsed = GetSecs - t %#ok<NOPRT>
        Screen('StopVideoCapture', grabber);
    end
    Screen('CloseVideoCapture', grabber);
    sca;
    avgfps = count / telapsed %#ok<NOPRT,NASGU>
catch %#ok<CTCH>
    sca;
end
