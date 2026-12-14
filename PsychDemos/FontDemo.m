function FontDemo
% FontDemo
%
% 어떤 글꼴을 쓸 수 있는지 확실하지 않고 꼭 써야 하는 글꼴이 정해져 있을 때,
% 원하는 글꼴을 얻는 방법을 보여줍니다. 이 방법은 글꼴이 제각각인
% 여러 컴퓨터와 운영체제에서도 동작하는 이식성 있는 해법입니다.
%
% FontDemo 프로그램에서는 {'Arial'} 같은 1개 원소 셀 배열을
% 'Arial' 같은 문자열로 바꾸기 위해 CHAR 함수를 호출합니다.

% 5/23/02	 dgp   Wrote it.
% 10/11/06	 dhb   Turn off warnings, use max screen.
% 10/14/2006 dhb  Save and restore altered prefs, more extensive comments for them.
% 09/22/1013 mk   Make robust against lazy-evaluating text renderes, e.g., Linux.

try

    % Screen은 창을 열 때 다양한 구성과 성능 검사를 수행하며
    % 그 과정에서 상세한 정보를 적지 않게 출력합니다. 아래 명령은
    % 이런 검사 동작을 끄고 데모가 곧바로 실행되게 합니다.
    % 자세한 검사 방법은 ScreenTest 예제를 참고하세요.
    oldVisualDebugLevel = Screen('Preference', 'VisualDebugLevel', 3);
    oldSupressAllWarnings = Screen('Preference', 'SuppressAllWarnings', 1);
    
    % 화면이 몇 개인지 확인하고 가장 큰 화면 번호를 사용합니다.
    whichScreen = max(Screen('Screens'));
   
    % 새 창을 엽니다.
    window = Screen('OpenWindow', whichScreen); 
    fprintf('New window opened with font initially requested to be ''%s''.\n', Screen('TextFont', window));
    % 일부 OS에서 글꼴 설정이 지연 적용되는 것을 고려해,
    % 텍스트를 표시하지 않는 더미 그리기 호출을 실행합니다:
    Screen('DrawText', window, ' ', 0, 0);
    fprintf('New window opened with font actual initial setting ''%s''.\n', Screen('TextFont', window));
    
    for font = {'Arial', 'Geneva', 'Helvetica', 'sans-serif', 'DejaVu Sans'}
        % 글꼴 설정
        Screen('TextFont', window, char(font));     % "char" 입력이 필요합니다.

        % 일부 OS에서 글꼴 설정이 지연 적용되는 것을 고려해,
        % 텍스트를 표시하지 않는 더미 그리기 호출을 실행합니다:
        Screen('DrawText', window, ' ', 0, 0);
        
        % 화면의 글꼴이 우리가 요청한 글꼴로 바뀌었는지 확인합니다.
        match = streq(font, Screen('TextFont', window));
        if match
            fprintf('Successfully set font to ''%s''.\n', Screen('TextFont', window));
            break;
        end
    end
    
    if ~match
        fprintf('The real window font is ''%s''.\n', Screen('TextFont', window));
        error('We couldn''t find any of the fonts we wanted.');
    end
    
    Screen('Close', window);
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
catch
    sca;
    Screen('Preference', 'VisualDebugLevel', oldVisualDebugLevel);
    Screen('Preference', 'SuppressAllWarnings', oldSupressAllWarnings);
    psychrethrow(psychlasterror);
end
