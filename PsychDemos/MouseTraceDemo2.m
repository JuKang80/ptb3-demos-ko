% MouseTraceDemo2
%
% ___________________________________________________________________
% 
% 마우스로 곡선을 그립니다. MouseTraceDemo와 같지만,
% Screen('Flip')이 Flip 이후에 프레임버퍼를 지우지 않도록 요청합니다.
% 덕분에 매 프레임마다 지금까지 그린 마우스 궤적 전체를 다시 그릴 필요가 없습니다.
% 최적의 성능을 위해 PsychImaging의 imaging pipeline을 사용합니다.
% _________________________________________________________________________
%
% 참고: PsychDemos, MouseTraceDemo, GetMouse.
%
% HISTORY
%                       
% 4/23/05  mk       Derived from MouseTraceDemoOSX: Uses new "Don't clear" mode of Flip.
%                   to avoid redrawing the whole past mousetrace after each
%                   Flip --> Faster.

try
    % 화면에 창을 열고 지웁니다.
    whichScreen = max(Screen('Screens'));
    PsychImaging('PrepareConfiguration');
    PsychImaging('AddTask', 'General', 'UseVirtualFramebuffer');
    [theWindow,theRect] = PsychImaging('OpenWindow', whichScreen, 0);

    % 커서를 화면 중앙으로 옮깁니다.
    theX = round(theRect(RectRight) / 2);
    theY = round(theRect(RectBottom) / 2);
    SetMouse(theX,theY,whichScreen);

    % 클릭을 기다리고 커서를 숨깁니다.
    Screen(theWindow,'FillRect',0);
    Screen(theWindow,'TextSize',24);
    Screen(theWindow,'DrawText','Drag mouse (i.e. hold button down) to draw',50,50,255);
    Screen('Flip', theWindow);
    while (1)
        [x,y,buttons] = GetMouse(theWindow);
        if buttons(1)
          break;
        end
    end
    Screen(theWindow,'DrawText','Release button to finish',50,50,255);

    HideCursor;

    % 마우스를 추적하며 윤곽선을 그리는 반복 루프
    [theX,theY] = GetMouse(theWindow);
    thePoints = [theX theY];
    Screen(theWindow,'DrawLine',255,theX,theY,theX,theY);
    % 프레임버퍼가 지워지지 않도록 Flip의 'dontclear' 플래그를 1로 설정합니다:
    Screen('Flip', theWindow, 0, 1);
    while (1)
        [x,y,buttons] = GetMouse(theWindow);	
        if ~buttons(1)
            break;
        end
        if (x ~= theX || y ~= theY)
            thePoints = [thePoints ; x y]; %#ok<AGROW>
            [numPoints, two]=size(thePoints);
            % 가장 최근의 선분만 그립니다. 이렇게 할 수 있는 이유는...
            Screen(theWindow,'DrawLine',128,thePoints(numPoints-1,1),thePoints(numPoints-1,2),thePoints(numPoints,1),thePoints(numPoints,2));
            % ...Flip이 화면을 넘긴 뒤에도 프레임버퍼를 지우지 않도록 요청하기 때문입니다:
            Screen('Flip', theWindow, 0, 1);
            theX = x; theY = y;
        end
    end

    % 마무리합니다.
    Screen(theWindow,'DrawText','Click mouse to finish',50,50,255);
    ShowCursor;
    Screen(theWindow,'Close');

    % 윤곽선을 Matlab figure에 플롯합니다.
    plot(thePoints(:,1),theRect(RectBottom)-thePoints(:,2));
catch
    Screen('CloseAll')
    ShowCursor;
    psychrethrow(psychlasterror);
end %try..catch..
