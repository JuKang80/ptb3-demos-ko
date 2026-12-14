% MouseTraceDemo3
%
% Linux의 Multi-Pointer-X를 활용해 여러 마우스나 기타 포인팅 장치로
% 여러 사람이 동시에 그림을 그릴 수 있게 합니다.
%
% 참고: PsychDemos, MouseTraceDemo, GetMouse.
%
% HISTORY
%                       
% 7/30/11  mk       Derived from MouseTraceDemo2.
%

AssertOpenGL;

if ~IsLinux
  error('Sorry, this demo currently only works on Linux.');
end

try
  % 화면에 창을 열고 내용을 지웁니다.
  whichScreen = max(Screen('Screens'));
  [theWindow,theRect] = Screen('OpenWindow', whichScreen, 0);

  % 오프스크린 창을 그리기 캔버스로 사용합니다:
  woff = Screen('OpenOffscreenWindow', theWindow, 0);

  % 모든 가상 포인팅 장치(즉, 커서)의 핸들을 가져옵니다:
  mice = GetMouseIndices('masterPointer');

  % 가상 커서를 화면 중앙으로 옮깁니다.
  for mouse = mice
    theX(mouse+1) = theRect(RectRight)/2;
    theY(mouse+1) = theRect(RectBottom)/2;
    SetMouse(theX(mouse+1), theY(mouse+1), whichScreen, mouse);
    col(mouse+1, 1:3) = rand(1,3) * 255;

    % 시스템이 생성한 커서를 숨깁니다. 이유는 첫 번째 마우스 커서만
    % 하드웨어 가속(즉, GPU가 만든 하드웨어 커서)이기 때문입니다.
    % 나머지 커서는 윈도우 시스템이 만든 소프트웨어 커서인데,
    % 이 데모처럼 쓸 때 심하게 깜빡이는 경향이 있습니다. 그래서
    % 시스템 커서 이미지를 모두 끄고, 더 보기 좋도록 커서를 직접
    % 그립니다:
    HideCursor([], mouse);
  end

  % 그리기 캔버스에 안내 문구를 그립니다:
  Screen(woff,'FillRect',0);
  Screen(woff,'TextSize',24);
  Screen(woff,'DrawText','Drag mice (i.e. hold button down) to draw. Any key for exit.',50,50,255);

  % 모든 키보드에서 모든 키가 떨어질 때까지 기다립니다:
  KbReleaseWait(-3);

  % 어느 키보드에서든 키가 눌리지 않는 동안 다시 그리기 루프를 계속합니다:
  while ~KbCheck(-3)
    % 사용자가 끄적인 오프스크린 창을 온스크린 창에 덧그립니다:
    Screen('DrawTexture', theWindow, woff);

    % 모든 masterpointer 마우스/포인팅 장치를 확인합니다:
    for mouse = mice
      [x(mouse+1), y(mouse+1), buttons] = GetMouse(theWindow, mouse);
      if any(buttons(1:3))
        % 이 'mouse'에 대해 사용자가 방금 끄적인 내용으로 오프스크린 창을 갱신합니다:
        if (x(mouse+1) ~= theX(mouse+1) || y(mouse+1) ~= theY(mouse+1))
          Screen('DrawDots', woff, [x(mouse+1), y(mouse+1)], 10, col(mouse+1, :));
          theX(mouse+1) = x(mouse+1); theY(mouse+1) = y(mouse+1);
        end
      end

      % 이 'mouse'의 마우스 커서를 보여 주기 위해 점을 그립니다:
      Screen('DrawDots', theWindow, [x(mouse+1), y(mouse+1)], 5, col(mouse+1, :));
    end

    % 갱신된 온스크린 창을 Flip합니다:
    Screen('Flip', theWindow);
  end

  % master 커서를 다시 표시합니다:
  for mouse = mice
    ShowCursor('Arrow', [], mouse);
  end

  sca;
catch
  sca;
  psychrethrow(psychlasterror);
end %try..catch..
