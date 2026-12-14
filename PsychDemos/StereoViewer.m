function StereoViewer(leftimfile, rightimfile, stereoMode, imaging)
% StereoViewer(leftimfile, rightimfile [,stereoMode=8] [,imaging=0])
%
% 스테레오 이미지 쌍을 보여 주는 최소한의 뷰어입니다. 왼쪽 눈용 이미지는
% 'leftimfile' 파일에서, 오른쪽 눈용 이미지는 'rightimfile' 파일에서 읽습니다.
% 'stereoMode'는 제시 방식이며 기본값은 모드 8(Red-Blue Anaglyph,
% 적청 입체시)입니다. 'imaging'을 1로 설정하면 스테레오 표시에
% Psychtoolbox imaging 파이프라인(pipeline)을 사용하며, 이를 통해
% 아나글리프(anaglyph) 스테레오의 gain을 설정할 수 있습니다.
%
% 이 뷰어는 이미지 쌍만 표시합니다. 왼쪽 이미지는 화면 중앙에 고정되고,
% 오른쪽 이미지는 마우스 커서를 움직여 위치를 옮기며 눈 간 거리(inter-eye
% distance)에 맞게 정렬할 수 있습니다. 아무 키나 누르면 뷰어를 종료합니다.

% History:
% 14.05.2007 Written (MK)

AssertOpenGL;

if nargin < 2
    error('You must at least provide names of image files for stereo pair.');
end

if nargin < 3
    stereoMode = [];
end

if isempty(stereoMode)
    stereoMode = 8;
end

if nargin < 4
    imaging = 0;
end

if imaging > 0
    imaging = kPsychNeedFastBackingStore;
end

screenid = max(Screen('Screens'));
[win, winRect] = Screen('OpenWindow', screenid, 0, [], [], [], stereoMode, [], imaging);

if imaging
    % 색상 gain을 설정합니다. 이는 선택한 아나글리프 모드에 따라 달라집니다:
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
end


imgl=Screen('MakeTexture', win, imread(leftimfile));
imgr=Screen('MakeTexture', win, imread(rightimfile));

imgrect = Screen('Rect', imgr);

% 마우스를 화면 중앙에 위치시킵니다:
[x , y] = RectCenter(winRect);
SetMouse(x, y, win);

% 마우스 커서를 숨깁니다:
HideCursor;

while ~KbCheck
    
    % 마우스 위치를 조회합니다:
    [x,yd] = GetMouse(win);
    
    Screen('SelectStereoDrawBuffer', win, 0);
    Screen('DrawTexture', win, imgl);

    Screen('SelectStereoDrawBuffer', win, 1);
    % 오른쪽 이미지를 마우스 위치를 중심으로 그립니다. 마우스가 이미지
    % 오프셋(offset)을 조절합니다:
    Screen('DrawTexture', win, imgr, [], CenterRectOnPoint(imgrect, x, y));

    Screen('Flip', win);
end

% 마우스 커서를 표시합니다:
ShowCursor;

sca;
return;
