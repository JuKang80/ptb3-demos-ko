function ProceduralSmoothedDiscMaskDemo(ndiscs)
% ProceduralSmoothedDiscMaskDemo([ndiscs=700]) -- 중앙 마스크 안에 원반이
% 가득 찬 수족관.
%
% 이 데모는 Screen('DrawTextures') 명령으로 비슷한 이미지를 대량으로 빠르게
% 그리는 방법을 보여 줍니다. 여기서는 가장자리가 부드러운 원반들을 다른
% 부드러운 원반으로 마스크 처리해 가립니다.

% History:
% 25/04/2018 created (Junxiang Luo)

% 기본값과 단위 색상 범위를 설정합니다:
PsychDefaultSetup(2);

% 이 짧은 데모에서는 sync test를 비활성화합니다:
oldSyncLevel = Screen('Preference', 'SkipSyncTests', 2);

% 원반 개수를 지정하지 않으면 700개로 설정합니다:
if nargin < 1 || isempty(ndiscs)
    ndiscs = 700;
end

randSizeFlag = 1;
maskFlag = 1;

% 화면을 엽니다
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'FloatingPoint32BitIfPossible');
screenid = max(Screen('Screens'));
[win, winRect] = PsychImaging('OpenWindow', screenid, 0);
[width, height] = RectSize(winRect);
Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);

% dot 파라미터
dotRadius = 5;
dotSize = 2*dotRadius+1;
dotSigma = 5;
% 원반 가장자리 smoothing에 alpha channel을 사용할까요?
useAlpha = true;
% smoothing 방식: cosine (0), smoothstep (1), inverse smoothstep (2)
dotMethod = 1;

% mask 파라미터
maskRadius = height/2;
maskSigma = maskRadius;
% smoothing 방식: cosine (0), smoothstep (1), inverse smoothstep (2)
maskMethod = 2;

% 절차적(procedural) Texture를 만듭니다
[dotstex, dotsrect] = CreateProceduralSmoothedDisc(win,...
    dotSize, dotSize, [], dotRadius, dotSigma, useAlpha, dotMethod);

[masktex, maskrect] = CreateProceduralSmoothedDisc(win,...
    width, height, [], maskRadius, maskSigma, useAlpha, maskMethod);

% 화면 위의 위치를 만듭니다
inrect = repmat(dotsrect', 1, ndiscs);
dotDstRects = zeros(4, ndiscs);
scale = zeros(1,ndiscs);
for i=1:ndiscs
    if randSizeFlag
        scale(i) = 1*(0.1 + 0.9 * randn);
    else
        scale(i) = 1;
    end
    dotDstRects(:, i) = CenterRectOnPointd(dotsrect * scale(i), rand * width, rand * height)';
end
maskDstRects = CenterRectOnPointd(maskrect, width/2, height/2)';

% 각 원반의 회전 각도
rotAngles = rand(1, ndiscs) * 360;

% 노란색 원반의 alpha 값을 무작위로 만듭니다
colours = repmat([1 1 0 1]',1,ndiscs);
colours(4,:) = rand(ndiscs,1)';
myAlphas = colours(4,:);

% 애니메이션 루프 시작 시 VBL에 동기화합니다.
count = 0;
vbl = Screen('Flip', win);
tstart = vbl;

while ~KbCheck
    % Screen('DrawTextures', windowPointer, texturePointer(s) [, sourceRect(s)]
    %[, destinationRect(s)] [, rotationAngle(s)] [, filterMode(s)] [, globalAlpha(s)]
    %[, modulateColor(s)] [, textureShader] [, specialFlags] [, auxParameters]);
    Screen('DrawTextures', win, dotstex, [], dotDstRects, rotAngles, [], [], colours, [], []);

    if maskFlag
        Screen('DrawTextures', win, masktex, [], maskDstRects, [], [], 1, [0, 0, 0, 1]', [], []);
    end

    Screen('DrawingFinished', win);

    rotAngles = rotAngles + 5 * randn(1, ndiscs);
    colours(4,:) = (1+sin(myAlphas*100-200 + count*0.05))/2;

    [x, y] = RectCenterd(dotDstRects);
    x = mod(x + 0.5 * cos(rotAngles/360*2*pi), width);
    y = mod(y - 0.5 * sin(rotAngles/360*2*pi), height);

    dotDstRects = CenterRectOnPointd(inrect .* repmat(scale,4,1), x, y);

    Screen('Flip', win);

    count = count + 1;
end

Screen('Flip', win);

sca;

% sync test를 위해 이전 설정을 복원합니다:
Screen('Preference', 'SkipSyncTests', oldSyncLevel);
