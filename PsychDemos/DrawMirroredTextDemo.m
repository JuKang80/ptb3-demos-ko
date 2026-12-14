function DrawMirroredTextDemo(upsideDown)
% DrawMirroredTextDemo([upsideDown=0])
% _______________________________________________________
%
%  거울에 비친 글자(mirrored text)를 그리는 간단한 예제입니다. 이 데모는
%  low-level OpenGL API 함수로 그려지는 객체에 기하 변환(geometric
%  transformation)을 적용하는 방법을 보여 줍니다.
%
%  텍스트 문자열을 정상 방향으로 한 번, 거울 모드로 한 번 그립니다.
%  거울 모드 텍스트는 좌우 반전(left<->right)이거나, 선택적
%  'upsideDown' 플래그를 1로 설정하면 상하 반전(upside down)됩니다.
%  키를 누를 때마다 텍스트가 점점 더 큰 크기로 다시 그려지다가, 몇 번
%  다시 그린 뒤 데모가 종료됩니다.
%
%  또한 이 데모는 텍스트 문자열 주위에 bounding box를 그려서
%  Screen('TextBounds')로 텍스트 문자열의 경계를 알아내는 방법을
%  보여 줍니다.
%
%  미러링은 뒤에 그려지는 모든 도형과 텍스트 문자열에 적용될 기하
%  변환을 먼저 정의하는 방식으로 구현됩니다. 그런 다음
%  Screen('DrawText')로 텍스트 문자열을 그리면 기하 변환의 영향을
%  받습니다. 그리고 나서 변환을 "정상" 상태로 되돌립니다.
%
%  어떻게 동작할까요?
%
%  1. Screen('glPushMatrix'); 명령은 현재 변환 상태 -- 기본 그리기
%  방식 -- 의 "백업 복사본"을 만듭니다.
%
%  2. Screen('glTranslate', w, xc, yc, 0); 명령은 좌표계의 원점
%  (보통 화면의 왼쪽 위 모서리에 있음)을 텍스트 문자열이 위치한
%  곳의 기하학적 중심으로 옮깁니다. 중심 xc,yc는 텍스트 문자열의
%  bounding box를 Screen('TextBounds')로 가져온 뒤, 그 박스의 중심
%  [xc, yc]를 계산하여 구합니다.
%
%  3. Screen('glScale', w, x, y, z); 명령은 뒤에 그려지는 모든 객체를
%  x방향(수평)으로 'x'배, y방향(수직)으로 'y'배, z방향(깊이)으로
%  'z'배 확대/축소합니다. 확대/축소는 현재 원점을 기준으로
%  일어납니다. 2단계에서 원점을 텍스트 문자열의 중심으로 이미
%  설정했으므로, 객체는 그 점을 기준으로 "확대/축소"됩니다.
%  값 -1은 'x' 축 방향을 바꿔 수평 반전을, 또는 'y' 축 방향을
%  바꿔 상하 반전을 효과적으로 수행합니다. 크기가 1이 아닌 값은
%  텍스트 전체를 확대하거나 축소합니다.
%
%  4. Screen('glTranslate', w, -xc, -yc, 0); 명령은 좌표계의 원점을
%  다시 화면의 왼쪽 위 모서리로 되돌립니다. 이렇게 해야 나중에
%  제공하는 모든 좌표가 일반적인 기준 좌표계를 기준으로 하게
%  됩니다.
%
%  2, 3, 4단계는 내부적으로 하나의 수학적 변환으로 합쳐집니다:
%  화면 위치 [xc,yc] -- 텍스트 문자열의 중심 -- 을 기준으로 모든
%  그려지는 도형과 객체를 뒤집는 변환입니다.
%
%  5. Screen('DrawText')로 텍스트 문자열을 그립니다 --> 뒤집기 변환이
%  적용됩니다.
%
%  6. Screen('glPopMatrix')로 전체 변환을 되돌려, 1단계에서 만든 백업
%  복사본의 원래 "아무것도 하지 않는" 변환을 복원합니다. 이후의 모든
%  그리기는 뒤집기 변환의 영향을 받지 않으므로, 텍스트의 두 번째
%  복사본과 bounding box를 그릴 수 있습니다.
%  
% 선택적으로 이동, 크기 조절, 반전을 위한 확대/축소 및 평행 이동
% 변환 외에도, 축을 중심으로 회전을 적용하는 Screen('glRotate')
% 변환도 있습니다.
%
% 이 변환들은 텍스트 문자열뿐만 아니라 모든 그리기 명령에 적용됩니다!
% _________________________________________________________________________
%
% see also: PsychDemos

% 3/8/04    awi     Wrote it.
% 7/13/04   awi     Added comments section.  
% 9/8/04    awi     Added Try/Catch, cosmetic changes to documentation.
% 11/1/05   mk      Derived from DrawSomeTextOSX.

if nargin < 1
    upsideDown = [];
end

if isempty(upsideDown)
    upsideDown = 0;
end

text = 'Hello World! QqPpYyGgJj Press key multiple times to exit.';
x = 100;
y = 100;

try
    % 번호가 가장 큰 디스플레이를 고르는 것이 자극을 어디에 표시할지
    % 가장 잘 추정하는 방법입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);
        
    w=Screen('OpenWindow', screenNumber,0,[],32,2);
    Screen('FillRect', w, [0, 0, 0]);
    Screen('TextFont',w, 'Courier New');
    Screen('TextStyle', w, 1);

    % 20pixel부터 80pixel까지 모든 텍스트 크기로 반복합니다...
    for mysize=20:5:80
        % 텍스트 크기를 설정합니다:
        Screen('TextSize',w, mysize);
        % 텍스트를 '정상' 방향으로 그립니다
        Screen('DrawText', w, text, x, y + 100, [255, 255, 255]);

        % 'TextBounds' 명령을 보여 주기 위해, 텍스트 주위에
        % 초록색 테두리를 그립니다:
        textbox = Screen('TextBounds', w, text);
        textbox = OffsetRect(textbox, x, y);
        Screen('FrameRect', w, [0, 255, 0, 255], textbox);

        % 수평 반전을 위한 미러 변환을 설정합니다:

        % xc, yc는 텍스트의 기하학적 중심입니다.
        [xc, yc] = RectCenter(textbox);

        % 나중에 기본 상태로 복원하기 위해 현재 변환 행렬의
        % 백업 복사본을 만듭니다:
        Screen('glPushMatrix', w);

        % 원점을 텍스트의 기하학적 중심으로 옮깁니다:
        Screen('glTranslate', w, xc, yc, 0);

        % x축 방향을 뒤집는 확대/축소 변환을 적용하여,
        % 그려지는 텍스트를 수평으로 미러링합니다:
        if upsideDown
            Screen('glScale', w, 1, -1, 1);
        else
            Screen('glScale', w, -1, 1, 1);
        end
        
        % 평행 이동을 되돌려야 합니다...
        Screen('glTranslate', w, -xc, -yc, 0);

        % 이제 미러링된 텍스트를 그릴 준비가 되었습니다:
        
        % 위에서 설정한 미러 변환의 영향을 받으므로,
        % 이번에는 미러링된 상태로 텍스트를 다시 그립니다:
        Screen('DrawText', w, text, x, y, [255, 255, 0]);

        % 미러 모드를 벗어나, 행렬 스택에 저장해 둔 기본 변환으로
        % 복원합니다:
        Screen('glPopMatrix', w);

        % 이제 모든 변환이 정상으로 돌아왔으므로 평소처럼
        % 진행할 수 있습니다...
        
        % 화면을 Flip합니다:
        Screen('Flip',w);

        % 키 입력을 기다립니다:
        KbStrokeWait;

        % 다음 반복으로...
    end;

    % 끝났습니다!
    sca;
catch
    % 이 "catch" 섹션은 위 "try" 섹션에서 오류가 발생했을 때 실행됩니다.
    % 중요한 점은 onscreen 창이 열려 있으면 닫아 준다는 것입니다.
    sca;

    psychrethrow(psychlasterror);
end % try..catch
