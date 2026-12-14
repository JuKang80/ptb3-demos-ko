function results = MullerLyerIllusion(subID)
% results = MullerLyerIllusion(subID)
%
% Psychtoolbox로 뮐러-라이어 착시(Muller-Lyer Illusion)를 제시하는 전체 실험입니다.
%
% 입력:
%
%   subID = 참가자 ID(스칼라), 기본값은 66
%
% 출력:
%
%   'results'는 시행마다 한 행씩 기록된 수치 행렬이며, 열은 다음과 같습니다:
%   colHeaders = {'subID', 'trial no', 'trial ID', 'length l1', 'headdir l1',...
%   'length l2', 'headdir l2', 'length ratio', 'correct', 'rt PTB', 'rt ML'}
%
% 이 실험에서는 두 선(l1과 l2)을 제시하며, 각 선의 양 끝에는 안쪽 또는
% 바깥쪽을 가리키는 화살표 머리가 붙을 수 있습니다.
% 참가자는 두 기본 선의 상대적인 길이를 판단해 같으면 's', 다르면 'd'를
% 눌러 응답합니다.
%
% 정확도와 반응 시간을 기록하며, 반응 시간은 정밀도를 비교하기 위해
% 두 가지 방법으로 측정합니다:
%   rt PTB는 더 정밀하다고 알려진 PTB 명령을 사용합니다.
%   rt ML은 MATLAB 기본 스톱워치인 tic/toc을 사용합니다.
%
% 이 실험은 선 길이(l1, l2)와 머리 방향(l1, l2) 요인으로 구성된
% 2x2x2x2 반응 균형 설계입니다.
%   무작위로 뽑은 3개의 연습 시행 뒤에 16개의 검사 시행이 무선화된 순서로
% 제시됩니다.
%   정확한 설계는 condtable(아래 참고)에 정의되어 있으며, 각 행이 하나의
% 시행, 각 열이 네 요인을 나타냅니다.
%
% 선 길이는 1 또는 2가 될 수 있으며, 이 값은 1 x 2 벡터 hll(반 선 길이,
% 10% 차이)의 인덱스로 사용됩니다. 인덱스를 사용하면 시행마다 임의의
% 배율로 자극 크기를 조정할 수 있습니다.
%
% 머리 방향은 -1(바깥쪽을 가리킴), 0(머리 없음), 1(안쪽을 가리킴) 중
% 하나이며, 현재 설계에서는 0을 사용하지 않습니다.
%
%   
% Written by N. Ruh, 15/02/2008.
%
% 참고 문헌:
%
%   Restle F & Decker J (1977) Size of the Mueller-Lyer illusion as a
%   function of its dimensions: Theory and data. Perception & Psychophysics 21:489 503
%
% History:
% 3/3/2008  Included in Psychtoolbox (MK).



% 스크립트가 Psychtoolbox-3에서 실행되는지 확인합니다:
AssertOpenGL;

%입력 인자의 기본값을 설정합니다
if ~exist('subID','var')
    subID=66;
end

%참가자 ID가 중복되면 경고합니다
fileName=['MLIexpSubj' num2str(subID) '.txt'];
if exist(fileName,'file')
    if ~IsOctave
        resp=questdlg({['the file ' fileName 'already exists']; 'do you want to overwrite it?'},...
            'duplicate warning','cancel','ok','ok');
    else
        resp=input(['the file ' fileName ' already exists. do you want to overwrite it? [Type ok for overwrite]'], 's');
    end
    
    if ~strcmp(resp,'ok') % 덮어쓰기가 확인되지 않으면 실험을 중단합니다
        disp('experiment aborted')
        return
    end
end

%조건을 준비합니다;
% 각 행의 처음 두 요소는 선 길이를,
% 마지막 두 요소는 머리 방향을 나타냅니다
condtable=[ 1     1     1     1;
            1     2     1     1;
            2     1     1     1;
            2     2     1     1;
            1     1    -1     1;
            1     2    -1     1;
            2     1    -1     1;
            2     2    -1     1;
            1     1     1    -1;
            1     2     1    -1;
            2     1     1    -1;
            2     2     1    -1;
            1     1    -1    -1;
            1     2    -1    -1;
            2     1    -1    -1;
            2     2    -1    -1];

ntrials=size(condtable,1);

%16개 시행의 순서를 무선화합니다
shuffeldTrialIDs=randperm(ntrials);

%연습 시행 수
ntrain=3;

%무작위로 뽑은 일부 시행을 연습 시행으로 붙입니다
order=[ceil(rand(1,ntrain)*ntrials), shuffeldTrialIDs];

%출력 준비
colHeaders = {'subID', 'trial no', 'trial ID', 'length l1', 'headdir l1',...
    'length l2', 'headdir l2', 'length ratio', 'correct', 'rt PTB', 'rt ML'};
results=NaN * ones(length(order),length(colHeaders)); % 결과 행렬 미리 할당

%head=[-1 0 1]; %현재는 +/- 1만 사용합니다. condtable 참고
lw=3; % 자극 선 두께

% PTB로 작업할 때는 프로그램 본체 전체를 try ... catch ... end 구문으로
% 감싸는 것이 좋습니다. 그러면 PTB 전체 화면 모드에 갇히는 일을 흔히
% 막을 수 있습니다.
try
    % KbName을 통일 모드로 활성화해 모든 운영체제에서 같은 키 이름을 쓰게
    % 합니다(반드시 필요하지는 않지만 좋은 습관입니다):
    KbName('UnifyKeyNames');

    % 재미있게도 KbCheck를 처음 호출할 때는 시간이 조금 걸리지만, 그 뒤에는
    % 캐시되어 매우 빨라집니다. 확실히 하기 위해 다른 이유 없이 여기서 한 번
    % 호출해 캐시에 올려 둡니다. 참고로 이는 MATLAB의 주요 함수 모두에 해당
    % 하므로, 시행 루프에 들어가기 전에 각 함수를 한 번씩 호출해 두면 첫 시행의
    % 타이밍이 매끄러워집니다.
    KbCheck;

    % 키 입력이 MATLAB으로 출력되지 않게 막습니다. !!!주의해서 사용하세요!!!!!!
    % 프로그램이 멈추면 키보드가 죽은 상태가 될 수 있습니다. 그럴 때는
    % CTRL-C를 눌러 키보드 처리를 다시 활성화하세요. 이것만이 유일하게
    % 인식되는 키입니다.
    ListenChar(2);

    % DebugLevel을 높여 실험을 시작할 때마다 여러 가지 메시지가 화면에
    % 번쩍이며 나타나지 않게 합니다:
    olddebuglevel=Screen('Preference', 'VisualDebuglevel', 3);

    % 화면 번호가 가장 큰 디스플레이를 고르는 것이 자극을 어디에 표시할지에
    % 대한 가장 좋은 추측입니다. 보통은 다중 디스플레이 구성이 아니면
    % id = 0인 화면 하나만 있습니다:
    screens=Screen('Screens');
    screenNumber=max(screens);

    % 온스크린 창을 엽니다. 입력 인자를 두 개만 주면 전체 화면이
    % 흰색(=기본값)으로 열립니다.
    [expWin,rect]=Screen('OpenWindow',screenNumber);

    % 대안: 테스트용으로 더 작은 창을 쓰려면 위 코드를 아래처럼 바꾸세요.
    %   [expWin,rect]=Screen('OpenWindow',screenNumber,[],[10 20 1200 700]);
    % 작은 창은 동기화 문제나 다른 문제를 유발할 수 있으므로 실제 실험
    % 세션에는 적합하지 않습니다. >> help SyncTrouble 참고

    %이 창의 중심점 (mx, my)을 구합니다(x, y)
    [mx, my] = RectCenter(rect);

    %마우스 커서를 숨깁니다. 어차피 클릭할 대상이 없습니다
    HideCursor;

    % 환영 화면을 준비하고 표시합니다.
    % 글자 크기를 24픽셀로 정합니다. 대부분의 화면에서 읽기 좋습니다:
    Screen('TextSize', expWin, 24);
    
    % 안내 텍스트입니다. '\n'은 줄바꿈을 만듭니다:
    myText = ['In this experiment you are asked to judge\n' ...
              'the relative length of two horizontal lines\n' ...
              '  Press  s  if the lines have the same length \n' ...
              '  Press  d  if the lines have different length\n' ...
              'You will begin with ' num2str(ntrain) ' training trials\n' ...
              '      (Press any key to start training)\n' ];
    
    % 'myText'를 표시 창 중앙에 그립니다:
    DrawFormattedText(expWin, myText, 'center', 'center');

    % 아래 코드도 거의 같은 일을 합니다. 더 저수준의 'DrawText' 하위 명령으로
    % 글자를 그립니다. DrawFormattedText는 기본적인 텍스트 서식 기능을 제공하는
    % 편의 래퍼 함수입니다. 자세한 기능은 'help DrawFormattedTextDemo'를
    % 참고하세요...
    %
    %     lm=150; %왼쪽 여백, 화면 크기에 맞게 조정
    %     Screen('DrawText', expWin, 'In this experiment you are asked to judge', lm, 50);
    %     Screen('DrawText', expWin, 'the relative length of two horizontal lines', lm, 80);
    %     Screen('DrawText', expWin, '  press  s  if the lines have the same length', lm, 110);
    %     Screen('DrawText', expWin, '  press  d  if the lines have different lengths', lm, 140);
    %     Screen('DrawText', expWin, ['you will begin with ' num2str(ntrain) ' training trials'], lm, 170);
    %     Screen('DrawText', expWin, '      (press any key to start training)', lm, 250);

    % 다음 화면 주사 주기에 그린 글자를 표시합니다:
    Screen('Flip', expWin);
    
     % 키 입력을 기다립니다. 먼저 모든 키가 떼어졌는지 확인한 뒤,
     % 키를 누르고 떼는 것까지 기다립니다:
    KbWait([], 3);

    %         %반복해서 쓰고 빠르게 그리기 위해 offScreenwindow를 준비하는 예
    %         [fixcross,rect2]=Screen('OpenOffscreenWindow',screenNumber,[],[0 0 20 20]);
    %         Screen('drawline',fixcross,[0 0 0],10,0,10,20,2);%mx-10,my,mx+10,my
    %         Screen('drawline',fixcross,[0 0 0],0,10,20,10,2);%mx,my-10,mx,my+10

    % 고정 십자(fixation cross)를 만드는 다른 방법: 위 내용을 Texture로
    % 구현합니다. 고정 십자 이미지를 담은 작은 MATLAB 행렬을 준비하면 됩니다.
    % 어떤 방법이든 더 편한 쪽을 고르세요.
    FixCr=ones(20,20)*255;
    FixCr(10:11,:)=0;
    FixCr(:,10:11)=0;  % MATLAB에서 결과를 보시려면 imagesc(FixCr) 실행
    fixcross = Screen('MakeTexture',expWin,FixCr);

    %시행 루프를 시작합니다(연습 시행과 검사 시행 전체)
    for i=1:length(order)

        %연습 종료/실험 시작 화면을 준비해 표시합니다
        if i==ntrain+1  % 첫 검사 시행 전에
            DrawFormattedText(expWin, 'Are you ready for the experiment?\n(Press any key to start experiment)', 'center', 'center');
            Screen('Flip', expWin);
            KbWait([], 3);
        end

        % 미리 만든 Texture(또는 offscreenWindow)의 내용을 온스크린 창의
        % backbuffer로 복사한 뒤 front 버퍼로 Flip합니다.
        % Offscreen window와 Texture는 거의 같은 것입니다. 참고로 대상 영역을
        % 지정했지만 반드시 필요한 것은 아닙니다. Screen('DrawTexture', expWin, fixcross);
        % 라고만 해도 Texture는 기본적으로 대상 창 중앙에 배치되므로
        % 결과가 완전히 같습니다.
        Screen('DrawTexture', expWin, fixcross,[],[mx-10,my-10,mx+10,my+10]);

        % 다음 화면 주사 주기에 고정 십자를 표시하고, 고정 십자 제시 시각을
        % 'tfixation'에 저장합니다. 나중에 이를 기준으로 삼아 실제 Müller-Lyer
        % 검사 자극이 고정 십자 제시 후 0.5초에 표시되도록 합니다:
        tfixation = Screen('Flip', expWin);

        % 자극 특성을 준비합니다. 자극 크기에 맞춰 모든 요소를 비례적으로
        % 만들면 자극 크기를 동적으로 바꿀 수 있습니다.
        stimsize=rand*100+50;   % 50~150픽셀 사이
        hll=[stimsize, stimsize*0.9]; % 반 선 길이, 10% 차이
        hos=stimsize*.8; % 머리 오프셋
        voff=stimsize*1.5; % 두 선 사이의 수직 거리

        % 현재 시행의 올바른 줄에서 인덱스를 찾아 hll(반 선 길이)에서
        % 해당 항목을 찾습니다.
        % 현재 줄의 정체성은 order에 무선화된 인덱스로 정해집니다.
        l_hll = hll(condtable(order(i),(1)));
        
        %condtable의 현재 줄에서 머리 방향을 찾습니다
        l_head = condtable(order(i),(3));
        
        %이 선의 머리 방향에 따른 수평 오프셋을 계산합니다
        l_hos=hos*l_head;

        %두 번째 자극/선에 대해서도 같은 작업을 반복합니다
        u_hll = hll(condtable(order(i),(2)));
        u_head = condtable(order(i),(4));
        u_hos=hos*u_head;

        %자극을 backbuffer에 그립니다
        Screen('DrawLine', expWin , 0, mx-l_hll, my-voff, mx+l_hll, my-voff, lw);
        if l_hos~=0
            Screen('DrawLine', expWin , 0, mx-l_hll, my-voff, mx-l_hll+l_hos, my-voff+hos/2, lw);
            Screen('DrawLine', expWin , 0, mx-l_hll, my-voff, mx-l_hll+l_hos, my-voff-hos/2, lw);
            Screen('DrawLine', expWin , 0, mx+l_hll, my-voff, mx+l_hll-l_hos, my-voff+hos/2, lw);
            Screen('DrawLine', expWin , 0, mx+l_hll, my-voff, mx+l_hll-l_hos, my-voff-hos/2, lw);
        end

        Screen('DrawLine', expWin , 0, mx-u_hll, my+voff, mx+u_hll, my+voff, lw);
        if u_hos~=0
            Screen('DrawLine', expWin , 0, mx-u_hll, my+voff, mx-u_hll+u_hos, my+voff+hos/2, lw);
            Screen('DrawLine', expWin , 0, mx-u_hll, my+voff, mx-u_hll+u_hos, my+voff-hos/2, lw);
            Screen('DrawLine', expWin , 0, mx+u_hll, my+voff, mx+u_hll-u_hos, my+voff+hos/2, lw);
            Screen('DrawLine', expWin , 0, mx+u_hll, my+voff, mx+u_hll-u_hos, my+voff-hos/2, lw);
        end

        % 이 명령은 다음 화면 'flip' 전에 그리기 명령이 더 없다고 PTB에
        % 알려 줍니다. 성능을 향상시킬 수 있다고 합니다.
        % telapsed는 마지막 flip 명령 이후 경과한 시간이며, backbuffer에
        % 그리는 데 걸리는 시간을 측정하고 싶을 때 사용합니다.
        %   telapsed = Screen('DrawingFinished', expWin, [], 1);
        % 하지만 여기서는 필요하지 않습니다...

        % 자극을 표시하고 제시 시각을 구합니다(두 가지 방법). 고정 십자
        % 제시 시각 'tfixation'으로부터 0.5초 뒤에 자극을 표시하도록
        % 요청합니다:
        [VBLTimestamp, StimulusOnsetTime, FlipTimestamp]=Screen('Flip', expWin, tfixation + 0.5);
        tic;
        % 이 타임스탬프들은 정확히 같지는 않습니다. 예:
        %   plot([VBLTimestamp StimulusOnsetTime FlipTimestamp tic])
        % 대부분의 실험에서는 차이가 무시할 만합니다.

        % 반응 시간을 기록합니다. 여기서도 두 방법을 사용합니다.
        % 이는 MATLAB과 PTB의 타이밍을 비교하기 위한 것일 뿐입니다.
        % 실제 실험에서는 하나의 방법만 쓰세요. 'StimulusOnsetTime'을 쓰는
        % Psychtoolbox 방식이 특히 다양한 하드웨어 구성이나 최적이 아닌
        % 조건에서 더 신뢰할 만한 해결책으로 보입니다.
        [resptime, keyCode] = KbWait;
        MLrt=toc;
        rt=resptime-StimulusOnsetTime;

        %어떤 키가 눌렸는지 확인합니다
        cc=KbName(keyCode);  % 키 코드를 글자(문자열)로 변환

        %수행도를 계산하거나 강제 종료를 감지합니다
        if isempty(cc) || strcmp(cc,'ESCAPE')
            break;   % 시행 루프를 빠져나가되 모든 정리 작업을 수행하고
                     %지금까지 수집한 결과를 반환합니다
        elseif ~any(strcmp(cc,'s') || strcmp(cc,'d'))
            anscorrect = 66;
        elseif u_hll==l_hll && strcmp(cc,'s')
            anscorrect = 1;
        elseif u_hll~=l_hll && strcmp(cc,'d')
            anscorrect = 1;
        else
            anscorrect = 0;
        end

        %결과를 행렬에 입력합니다
        results(i,:) = [subID, i-ntrain, order(i), l_hll*2, l_head, u_hll*2, u_head, u_hll/l_hll, anscorrect, rt, MLrt];

        %응답이 틀렸으면 삐 소리를 냅니다
        if anscorrect ~=1
            beep;
        end

        %시행 사이 안내 문구를 보여 주고 버튼 입력을 기다립니다
        DrawFormattedText(expWin, 'Press any key to start next trial', 'center', 'center');
        Screen('Flip', expWin);
        KbWait([], 3); % 키 입력 대기

    end %of trials loop

    %결과를 쉼표로 구분된 텍스트 파일에 씁니다('\t'는 탭)
    dlmwrite(fileName, results, 'delimiter', ',', 'precision', 6);

    %대안: Excel 형식으로 쓰기
    %         xlswrite(['MLIexpSubj' num2str(subID) '.xls'],[colHeaders; num2cell(results)]);

    %수행도 피드백을 계산해 표시합니다
    performance_errors=mean(results(results(:,9)~=66,9));
    DrawFormattedText(expWin, ['You were correct in ' num2str(performance_errors*100,2) '% of trials.\nThank you for participating!'], 'center', 'center');
    Screen('Flip', expWin);
    KbWait([], 2); % 키 입력 대기

    %종료 전에 정리합니다
    ShowCursor;
    sca; % 또는 sca
    ListenChar(0);
    %원래 debuglevel로 되돌립니다
    Screen('Preference', 'VisualDebuglevel', olddebuglevel);

catch
    % 이 구역은 try와 catch 사이에 구현된 실험 코드에서 오류가
    % 발생한 경우에만 실행됩니다...
    ShowCursor;
    sca; % 또는 sca
    ListenChar(0);
    Screen('Preference', 'VisualDebuglevel', olddebuglevel);
    %오류 메시지를 출력합니다
    psychrethrow(psychlasterror);
end
