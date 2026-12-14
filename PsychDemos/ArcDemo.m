function ArcDemo
% ArcDemo
%
% OSX에서 Screen('FillArc',...) 함수를 보여주는 데모입니다.
%
% Date of creation: 12/02/05
% Author: Kerstin Preuschoff, Caltech
% 
% Previous versions: 
%
% History: 
% Small changes to make it OSX-ish by Mario Kleiner
%          
% 표시 순서:
%   - 이 데모는 기본적으로 파이 차트(서로 다른 색의 호 3개로 이루어진 원)를
%     그립니다.
%   - 이어서 원의 일부를 다른 호로 덮습니다.
%

% OpenGL Psychtoolbox에서 실행되는지 확인합니다.
AssertOpenGL;

try
    fprintf('ArcDemoOSX - Donated by Kerstin Preuschoff\n');
    fprintf('First image will show drawing of filled arcs (Pie-Chart style) - Press a key to continue.\n');
    fprintf('Second image will show drawing of arc outline with fixed 1 pixel size - Press a key to continue.\n');
    fprintf('Third image will show drawing of arc with outline of 5 pixels thickness - Press a key to end demo.\n');
    fprintf('Press a key to start.\n');
    KbWait;
    WaitSecs(1);

    % 기본 설정으로 온스크린 창을 엽니다:
    screenNumber = max(Screen('Screens'));
    [window,screenRect] = Screen('OpenWindow', screenNumber, 0, []);

    HideCursor;
    
    % 위치와 각도 정의
    positionOfMainCircle = [350 250 450 350] ;
    startAngle = [0 100 240] ;   % 빨강, 파랑, 초록 색의 시작 각도
    % 0, 100, 240도
    sizeAngle  = [100 140 120] ; % 빨강, 파랑, 초록 색의 끝 각도
    % 각각 0+100=100, 100+140=240, 240+120=360도
    positionOfCover = [345 245 455 355] ; % 덮는 호는 다른 호보다 조금 더 큰
    % 사각형 안에 있습니다
    coverStart = 40; % 도(deg)
    coverAngle = 60; % 도(deg)

    % 색 정의
    white = WhiteIndex(window) ;
    darkgray = white/2.2;
    red = [200 0 0] ;
    green = [0 200 0] ;
    blue = [0 0 200];

    % 화면을 파란 배경으로 지웁니다:
    Screen('FillRect', window, [0 0 255]);
    Screen('Flip', window);

    % 채워진 호 그리기:
    Screen('FillArc',window, red,positionOfMainCircle,startAngle(1),sizeAngle(1));
    Screen('FillArc',window, blue,positionOfMainCircle,startAngle(2),sizeAngle(2));
    Screen('FillArc',window, green,positionOfMainCircle,startAngle(3),sizeAngle(3));
    Screen('FillArc',window, darkgray, positionOfCover,coverStart,coverAngle);
    
    % 화면에 표시:
    Screen('Flip', window);
    % 키 입력을 기다립니다:
    KbWait;
    WaitSecs(1);
    
    % 호 그리기:
    Screen('DrawArc',window, red,positionOfMainCircle,startAngle(1),sizeAngle(1));
    Screen('DrawArc',window, blue,positionOfMainCircle,startAngle(2),sizeAngle(2));
    Screen('DrawArc',window, green,positionOfMainCircle,startAngle(3),sizeAngle(3));
    Screen('DrawArc',window, darkgray, positionOfCover,coverStart,coverAngle);

    % 화면에 표시:
    Screen('Flip', window);
    % 키 입력을 기다립니다:
    KbWait;
    WaitSecs(1);

    % 두께 5인 테두리 호 그리기:
    Screen('FrameArc',window, red,positionOfMainCircle,startAngle(1),sizeAngle(1), 5);
    Screen('FrameArc',window, blue,positionOfMainCircle,startAngle(2),sizeAngle(2), 5);
    Screen('FrameArc',window, green,positionOfMainCircle,startAngle(3),sizeAngle(3), 5);
    Screen('FrameArc',window, darkgray, positionOfCover,coverStart,coverAngle, 5);
    
    % 화면에 표시:
    Screen('Flip', window);
    % 키 입력을 기다립니다:
    KbWait;
    
    % 끝났습니다. 커서를 보여 주고 창을 닫습니다.
    ShowCursor;
    sca;

catch
    % 이 부분은 try와 catch 사이에 구현된 실험 코드에서
    % 오류가 발생했을 때 실행됩니다...
    ShowCursor;
    sca;
    psychrethrow(psychlasterror);
end;
