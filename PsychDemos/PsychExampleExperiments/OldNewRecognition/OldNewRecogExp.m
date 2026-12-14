function OldNewRecogExp(subNo,hand)
% OldNewRecogExp(subNo,hand);
%
% old/new 인식 실험의 예제입니다.
%
% 단순한 old/new 인식 실험 예제로, 학습 단계와 검사 단계의 두 단계로
% 나뉩니다:
%
% 학습 단계:
%
% 학습 단계에서는 참가자에게 물체 이미지 3개를 무선화된 제시 순서로
% 보여 주고 기억하도록 합니다. 각 이미지는 'duration'(2초) 동안
% 제시된 뒤 사라지며, 참가자는 키보드의 'n' 키를 눌러 다음 제시로
% 넘어갑니다. 학습할 물체 목록('study' 물체)은 'studylist.txt' 파일에서
% 읽어 옵니다.
%
% 검사 단계:
%
% 검사 단계에서는 'testlist.txt' 파일에 정의된 검사 이미지를 다시
% 무선화된 순서로 제시합니다. 검사 이미지는 0.5초 동안 또는 참가자가
% 키를 누를 때까지 제시됩니다. 참가자는 두 키 중 하나를 눌러 해당
% 검사 이미지가 학습 단계에서 이미 본 "old" 이미지인지, 학습 단계에서
% 보지 못한 "new" 이미지인지 응답합니다. 사용하는 키는 'c'와 'm'이며,
% 키와 응답("old" 또는 "new")의 연결은 입력 인자 "hand"로 정해지므로
% 참가자의 손잡이와 응답 편향을 상쇄할 수 있습니다.
%
% 세션이 끝나면('testlist.txt'의 모든 이미지를 제시하고 검사한 뒤),
% 참가자의 응답과 반응 시간을 'OldNewRecogExp_xx.dat' 파일에
% 저장합니다. 여기서 'xx'는 이 스크립트에 입력 인자 "subNo"로 주어진
% 참가자 번호입니다.
%
% 입력 매개변수:
%
% subNo    참가자 번호. subNo>99이면 기존 파일 존재 여부 검사를 건너뜁니다
% hand     검사 단계의 응답 키 매핑
%
% 예: OldNewRecogExp(99,1);
%
% 실험 설계 예시:
%
% 학습 단계: 물체 3개 학습
% 검사 단계: 물체 6개를 보여 주고 old/new 여부 판단
%
% 이 스크립트에서 보여 주는 내용:
%
%    - 파일을 읽어 각 시행의 조건 가져오기
%    - 조건 무선화(학습 단계와 검사 단계)
%    - 이미지 제시 및 응답 수집(반응 시간, 정확도)
%    - 결과를 "OldNewRecogExp_<subNo>.dat" 파일에 저장
%
% Psychtoolbox-2와 비교한 Psychtoolbox-3의 새 기능은 함께 포함된
% 다른 데모를 참고하세요.
%
% Screen 함수를 호출하는 방식이 조금 다르고 try ... catch 문을 사용하는
% 점을 제외하면, 이 코드는 전형적인 OS9 실험을 그대로 재현한 것입니다.
%
% 이전 MacOS-9 사용자 참고: OSX는 대소문자를 구분합니다!
%
% History:
% 
% 05/24/05 Quoc Vuong, PhD, University of NewCastle wrote and contributed
% it, as an example for usage of Psychtoolbox-3, Version 1.0.6.
% 03/01/08 Mario Kleiner modified the code to make use of new functionality
% added in Psychtoolbox 3.0.8.

%%%%%%%%%%%%%%%%%%%%%%%%%
% 그 밖의 사전 준비
%%%%%%%%%%%%%%%%%%%%%%%%%

% MATLAB/Octave 명령 창을 지웁니다:
clc;

% OpenGL 호환성을 확인하고, 호환되지 않으면 중단합니다:
AssertOpenGL;

% 필요한 입력 매개변수가 모두 주어졌는지 확인합니다:
if nargin < 2
    error('Must provide required input parameters "subNo" and "hand"!');
end

% 실험마다 난수 생성기의 시드를 다시 설정합니다.
rand('state',sum(100*clock));

% 지원되는 모든 운영체제(Apple MacOS/X, MS-Windows, GNU/Linux)에서
% 키보드 매핑이 같도록 맞춥니다:
KbName('UnifyKeyNames');

% 키보드 응답을 초기화합니다(대소문자는 상관없음).
advancestudytrial=KbName('n');

% 입력 변수 "hand"로 이 세션의 응답 키 매핑을 정합니다.
if (hand==1)
    oldresp=KbName('c'); % "old" 응답은 'c' 키로
    newresp=KbName('m'); % "new" 응답은 'm' 키로
else
    oldresp=KbName('m'); % 이 경우 키가 서로 바뀝니다.
    newresp=KbName('c');
end

% 파일 처리

% 입력 파일과 결과 파일의 이름을 정의합니다:
datafilename = strcat('OldNewRecogExp_',num2str(subNo),'.dat'); % 기록할 데이터 파일 이름
studyfilename = 'studylist.txt';                           % 학습 목록
testfilename  = 'testlist.txt';                            % 검사 목록

% 이전 참가자/세션의 파일을 실수로 덮어쓰지 않도록 기존 결과 파일이
% 있는지 확인합니다(참가자 번호가 99보다 큰 경우는 제외):
if subNo<99 && fopen(datafilename, 'rt')~=-1
    fclose('all');
    error('Result data file already exists! Choose a different subject number.');
else
    datafilepointer = fopen(datafilename,'wt'); % 쓰기용 ASCII 파일 열기
end

% 실험

% 코드의 핵심 부분을 try ... catch 문으로 감쌉니다. 'try' 블록 안에서
% 무언가 잘못되면(MATLAB 오류), 'catch' 블록이 실행되어 정리하고
% 결과를 저장하며 온스크린 창을 닫습니다.
try
    % 자극 제시 화면의 screenNumber를 가져옵니다. 인덱스가 가장 큰 화면,
    % 보통 노트북의 외부 디스플레이처럼 오른쪽 화면을 선택합니다:
    screens=Screen('Screens');
    screenNumber=max(screens);
    
    % 마우스 커서를 숨깁니다:
    HideCursor;
    
    % 기본값으로 화면의 평균 회색 값을 반환합니다:
    gray=GrayIndex(screenNumber); 

    % 자극 화면 'screenNumber'에 더블 버퍼링되는 전체 화면 창을 열고
    % 회색 배경을 선택/그립니다. 'w'는 모든 그리기 명령을 이 창으로
    % 보내는 데 쓰는 핸들, 즉 창의 "이름"입니다. 'wRect'는 창의 크기를
    % 정의하는 사각형입니다. 이런 사각형과 유용한 도우미 함수에 대한
    % 도움말은 "help PsychRects"를 참고하세요:
    [w, wRect]=Screen('OpenWindow',screenNumber, gray);
    
    % 글자 크기를 설정합니다(대부분의 Screen 함수는 창 핸들 'w'를 입력으로
    % 받으므로 온스크린 창을 연 뒤에 호출해야 합니다):
    Screen('TextSize', w, 32);
    
    % 필요할 때 지연 없이 바로 사용할 수 있도록 GetSecs, WaitSecs, KbCheck를
    % 미리 한 번씩 호출해 로딩해 둡니다. 잘못된 순간에 지연이 생기는 것을
    % 막기 위해서입니다:
    KbCheck;
    WaitSecs(0.1);
    GetSecs;

    % 스크립트 실행 우선순위를 실시간 우선순위로 설정합니다:
    priorityLevel=MaxPriority(w);
    Priority(priorityLevel);
    
    % 학습 단계와 검사 단계를 차례로 실행합니다
    for phase=1:2 % 1은 학습 단계, 2는 검사 단계

        % 단계에 따라 실험 변수 등을 설정합니다:
        if phase==1 % 학습 단계
            
            % 현재 단계에 사용할 변수를 정의합니다
            phaselabel='study';
            duration=2.000; % 학습 이미지 제시 시간(초)
            trialfilename=studyfilename;
            
            message = 'study phase ...\nstudy each picture ... press _n_ when it disappears ...\n... press mouse button to begin ...';
%             Screen('DrawText', w, , 10, 10, 255);
%             Screen('DrawText', w, , 10, 40, 255);
%             Screen('DrawText', w, , 10, 70, 255);
        else        % 검사 단계
            
            % 변수를 정의합니다
            phaselabel='test';
            duration=0.500;  %초
            trialfilename=testfilename;
            
            % 참가자에게 보여 줄 메시지를 만듭니다
            str=sprintf('Press _%s_ for OLD and _%s_ for NEW\n',KbName(oldresp),KbName(newresp));
            message = ['test phase ...\n' str '... press mouse button to begin ...'];
%             Screen('DrawText', w, 'test phase ...', 10, 10, 255);
%             Screen('DrawText', w, str, 10, 40, 255);
%             Screen('DrawText', w, '... press mouse to begin ...', 10, 70,
%             255);
        end

        % 참가자에게 보여 줄 안내 메시지를 화면 한가운데에 흰색으로
        % 보기 좋게 출력합니다. 늘 그렇듯 특수 문자 '\n'은 줄바꿈을 뜻합니다:
        DrawFormattedText(w, message, 'center', 'center', WhiteIndex(w));

        % 안내 텍스트가 보이도록 화면을 갱신합니다:
        Screen('Flip', w);
        
        % 마우스 클릭을 기다립니다:
        GetClicks(w);
                
        % 화면을 배경색(앞에서 'gray'로 설정한 값)으로 지웁니다:
        Screen('Flip', w);
        
        % 시행을 시작하기 전에 1초를 기다립니다
        WaitSecs(1.000);
        
        % 조건/자극 이미지 목록을 읽습니다. textread()는 MATLAB 함수입니다.
        % objnumber  자극의 임의 번호
        % objname    자극 파일 이름
        % objtype    1=old 자극, 2=new 자극
        %            학습 목록에서는 자극이 "old"로 코딩됩니다
        [ objnumber, objname, objtype ] = textread(trialfilename,'%d %s %d');
        
        % 목록의 순서를 무선화합니다
        ntrials=length(objnumber);         % 시행 수 구하기
        randomorder=randperm(ntrials);     % randperm()은 MATLAB 함수
        objnumber=objnumber(randomorder);  % 각 목록을 무선화해야 합니다!
        objname=objname(randomorder);      %
        objtype=objtype(randomorder);      %
        
        % 시행을 반복합니다
        for trial=1:ntrials
                        
            % 시행 사이에 잠시 기다립니다
            WaitSecs(0.500);
            
            % KbCheck와 변수를 초기화해 MATLAB이 제대로 초기화/할당하도록 합니다.
            % 이는 스크립트에서 반응 시간을 측정하는 중요한 부분에 시간 지연이
            % 생기지 않게 하려는 것입니다:
            [KeyIsDown, endrt, KeyCode]=KbCheck;
            
            % 자극 이미지를 읽어 MATLAB 행렬 'imdata'에 저장합니다:
            stimfilename=strcat('stims/',char(objname(trial))); % 자극은 "stims" 하위 폴더에 있다고 가정
            imdata=imread(char(stimfilename));
            
            % 이미지 행렬 'imdata'로 Texture를 만듭니다
            tex=Screen('MakeTexture', w, imdata);
            
            % Texture를 backbuffer에 그립니다. 별도로 대상을 지정하지 않으면
            % 화면 중앙에 자동으로 배치됩니다:
            Screen('DrawTexture', w, tex);
            
            % 다음 화면 주사 주기에 자극을 화면에 표시하고, 자극 제시 시각을
            % 'startrt'에 기록합니다:
            [VBLTimestamp startrt]=Screen('Flip', w);
            
            % 참가자가 응답하거나 "duration"초가 지날 때까지 자극을 표시하는
            % while 루프입니다.
            while (GetSecs - startrt)<=duration
                % 응답을 확인합니다.
                % 검사 단계에서는 자극이 끝나기 전에 참가자가 응답할 수 있습니다.
                if ( phase==2 ) % 검사 단계라면
                    if ( KeyCode(oldresp)==1 || KeyCode(newresp)==1 )
                        break;
                    end
                    [KeyIsDown, endrt, KeyCode]=KbCheck;
                end

                % 높은 Priority()에서 시스템에 과부하가 걸리지 않도록 키보드를 다시
                % 확인하기 전에 1ms를 기다립니다:
                WaitSecs(0.001);
            end

            % 고정된 'duration'이 지나거나(검사 단계에서는 참가자가 응답하면)
            % 화면을 배경색으로 지웁니다.
            Screen('Flip', w);
            
            % 유효한 키를 누를 때까지 반복합니다.
            % 이미 응답했다면 이 루프는 건너뜁니다.
            if ( phase==1 ) % 학습 단계
                while (KeyCode(advancestudytrial)==0)
                    [KeyIsDown, endrt, KeyCode]=KbCheck;
                    WaitSecs(0.001);
                end
            end
            
            if ( phase==2 ) % 검사 단계
                while ( KeyCode(oldresp)==0 && KeyCode(newresp)==0 )
                    [KeyIsDown, endrt, KeyCode]=KbCheck;
                     WaitSecs(0.001);
                end
            end
            
            % 반응 시간을 계산합니다
            rt=round(1000*(endrt-startrt));
            
            % 정확도를 계산합니다
            if (phase==1 ) % 학습 단계
                ac=1;
            else           % 검사 단계
                ac=0;
                % old 자극에 old 응답, new 자극에 new 응답을 하거나 학습 단계이면
                % 정답으로 코딩합니다.
                if ( (KeyCode(oldresp)==1 && objtype(trial)==1) || (KeyCode(newresp)==1 && objtype(trial)==2) )
                    ac=1;
                end
            end
            
            resp=KbName(KeyCode); % 참가자가 누른 키 가져오기
            
            % 시행 결과를 파일에 기록합니다:
            fprintf(datafilepointer,'%i %i %s %i %s %i %s %i %i %i\n', ...
                subNo, ...
                hand, ...
                phaselabel, ...
                trial, ...
                resp, ...
                objnumber(trial), ...
                char(objname(trial)), ...
                objtype(trial), ...
                ac, ...
                rt);
            
        end % for trial loop
    end % phase loop
    
    % 실험 종료 시 정리 작업: 창을 닫고, 마우스 커서를 보이고, 결과 파일을
    % 닫고, MATLAB/Octave 우선순위를 0(일반 우선순위)으로 되돌립니다:
    sca;
    ShowCursor;
    fclose('all');
    Priority(0);
    
    % 실험 종료:
    return;
catch
    % catch 오류: 프로그래밍 오류 등으로 'try' 부분에서 문제가 생기면
    % 여기가 실행됩니다:
    
    % 일반 세션 종료 때와 같은 정리 작업을 합니다...
    sca;
    ShowCursor;
    fclose('all');
    Priority(0);
    
    % 오류를 설명하는 오류 메시지를 출력합니다:
    psychrethrow(psychlasterror);
end % try ... catch %

% 코드는 352줄뿐입니다 ...  :)
