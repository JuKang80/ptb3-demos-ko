function SimpleMovieDemo(moviename, windowrect)
% 동영상을 재생하는 가장 단순한 데모입니다.
%
% SimpleMovieDemo(moviename [, windowrect=[]]);
%
% 이 최소 구성 데모는 이름을 반드시 지정해야 하는(동영상 파일의 전체 파일
% 시스템 경로 포함) 동영상 하나를 딱 한 번 재생한 뒤 종료합니다. 동영상
% 재생을 보여 주는 가장 간단한 방법입니다. 더 복잡한 데모는 PlayMoviesDemo를
% 참고하세요. 나머지 데모들에서는 적절한 타이밍 제어 같은 고급 개념을
% 다룹니다.
%
% 'moviename'을 생략하면 기본 동영상인 DualDiscs.mov를 재생합니다.
%

% History:
% 02/05/2009  Created. (MK)
% 06/17/2013  Cleaned up. (MK)

% Psychtoolbox가 제대로 설치되었는지 확인합니다:
AssertOpenGL;

if nargin < 1 || isempty(moviename)
    % moviename이 주어지지 않았으므로 기본 동영상을 사용합니다:
    moviename = [ PsychtoolboxRoot 'PsychDemos/MovieDemos/DualDiscs.mov' ];
end

if nargin < 2 || isempty(windowrect)
    windowrect = [];
end

% 사용자가 키보드에서 손을 뗄 때까지 기다립니다:
KbReleaseWait;

% 동영상을 표시할 화면을 선택합니다:
screenid = max(Screen('Screens'));

try
    % 화면에 'windowrect' 크기의 창을 검은색 [0] 배경으로 엽니다:
    win = Screen('OpenWindow', screenid, 0, windowrect);
    
    % 동영상 파일을 엽니다:
    movie = Screen('OpenMovie', win, moviename);
    
    % 재생 엔진을 시작합니다:
    Screen('PlayMovie', movie, 1);
    
    % 재생 루프: 동영상이 끝나거나 키를 누를 때까지 실행됩니다:
    while ~KbCheck
        % 다음 동영상 프레임을 기다리고, 그 프레임의 Texture 핸들을 가져옵니다
        tex = Screen('GetMovieImage', win, movie);
        
        % 유효한 Texture가 반환되었나요? 음수 값이면 동영상 끝에 도달한 것입니다:
        if tex<=0
            % 재생이 끝났으므로 루프를 빠져나옵니다:
            break;
        end
        
        % 새 Texture를 화면에 즉시 그립니다:
        Screen('DrawTexture', win, tex);
        
        % 화면을 갱신합니다:
        Screen('Flip', win);
        
        % Texture를 해제합니다:
        Screen('Close', tex);
    end
    
    % 재생을 중지합니다:
    Screen('PlayMovie', movie, 0);
    
    % 동영상을 닫습니다:
    Screen('CloseMovie', movie);
    
    % Screen을 닫습니다. 이제 끝났습니다:
    sca;
    
catch %#ok<CTCH>
    sca;
    psychrethrow(psychlasterror);
end

return
