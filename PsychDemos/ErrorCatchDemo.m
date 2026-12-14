function ErrorCatchDemo
%
% try와 catch를 사용해 오류가 난 뒤 뒤처리(clean up)하는 방법을 보여줍니다.
%
% 12/19/03  dhb  Wrote it based on suggestion from Scott French.
% 10/10/06  rhh  Edited it.
% 10/11/06	dhb   Turn off warnings, use max screen.

try
    % 실제 코드는 모두 try와 catch 사이에 넣습니다.
    
    % 파란 화면 깜빡임을 없애고 불필요한 경고를 최소화합니다.
    oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
    oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);

    % 화면 개수를 확인하고 가장 큰 화면 번호를 사용합니다.
    whichScreen = max(Screen('Screens'));

    Screen('OpenWindow', whichScreen);
    error('Oops!');

    % 뒤처리를 합니다. 다만 이 경우에는 이곳까지 오지 않습니다.
    sca;
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);

catch
    % 오류가 발생하면 catch 블록이 실행됩니다. 최대한 원래 상태로 되돌린 뒤,
    % 사용자가 무엇이 문제였는지 볼 수 있도록 오류를 다시 던집니다.
    sca;
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
    
    fprintf('We''ve hit an error.\n');
    psychrethrow(psychlasterror);
    fprintf('This last text never prints.\n');
end
