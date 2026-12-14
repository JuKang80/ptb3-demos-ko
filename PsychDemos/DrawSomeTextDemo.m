% DrawSomeText
%
% ___________________________________________________________________
%
%  텍스트를 화면에 그리는 가장 단순한 예제입니다.
% _________________________________________________________________________
%
% 참고: PsychDemos

% 3/8/04    awi     Wrote it.
% 7/13/04   awi     Added comments section.  
% 9/8/04    awi     Added Try/Catch, cosmetic changes to documentation.
% 1/21/05   awi     Replaced call to GetChar with call to KbWait. 
% 10/6/05	awi		Note here cosmetic changes by dgp between 1/21/05 and 10/6/05	.

try
    % 화면 번호가 가장 큰 디스플레이를 고르는 것은
    % 자극을 어디에 표시할지에 대한 가장 합리적인 추정입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);
    w=Screen('OpenWindow', screenNumber);
    Screen('FillRect', w);
    Screen('TextFont',w, 'Courier New');
    Screen('TextSize',w, 50);
    Screen('TextStyle', w, 1+2);
    Screen('DrawText', w, 'Hello World!', 100, 100, [0, 0, 255, 255]);
    fprintf('Requested font: %s, got: %s\n', 'Courier New', Screen('TextFont', w));
    Screen('TextFont',w, 'Times');
    Screen('TextSize',w, 30);
    Screen('DrawText', w, 'Hit any key to exit.', 100, 300, [255, 0, 0, 255]);
    fprintf('Requested font: %s, got: %s\n', 'Times', Screen('TextFont', w));
    Screen('Flip',w);
    KbWait;
    sca;
catch
    % 위의 "try" 블록에서 오류가 발생하면 이 "catch" 블록이 실행됩니다.
    % 무엇보다도, 화면 창이 열려 있으면 여기서 확실히 닫아 줍니다.
    sca;
    psychrethrow(psychlasterror);
end
