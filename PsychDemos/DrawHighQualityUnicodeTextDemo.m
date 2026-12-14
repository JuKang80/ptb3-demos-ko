% DrawHighQualityUnicodeTextDemo
%
% 이 데모는 고품질의 안티에일리어싱(anti-aliased) 텍스트와 유니코드로 인코딩된
% 일본어 텍스트를 그리는 방법을 보여줍니다.
%
% MacOS/X에는 일본어 문자를 지원하는 텍스트 폰트가 미리 설치되어 있어서 별다른
% 설정 없이 바로 동작합니다. 적절한 폰트를 고르는 방법과 파일 시스템에서 유니코드
% 텍스트를 읽는 방법은 데모 코드를 참고하세요. 주석 처리된 SHIFT_JIS -> Unicode
% 변환 코드는 최신 Matlab 릴리스에서만 동작합니다. 오래된 릴리스에는 다른 방법이
% 필요하며 PowerPC와 IntelMac에 따라서도 다릅니다. 그래서 오래된 Matlab 6에서도
% 동작하게 하려고 이 데모에서는 텍스트를 하드코딩했습니다...
% 
% MS-Windows에서는 일본어 텍스트를 그리려면 특수 동아시아 폰트 지원 키트를
% 설치해야 합니다. 어떻게 해야 할까요? 다음을 참고하세요...
%
% http://www.coscom.co.jp/japanesefont/index.html
%
% 조금 더 자세한 정보:
% http://www.alanwood.net/unicode/fonts_windows.html#japanese
%
% 설치 후에는 "Courier New" 폰트로 텍스트 그리기가 "그냥" 잘 동작하는 것처럼
% 보입니다. 폰트 팩을 설치하지 않으면 예쁜 일본어 문자가 아니라 이상한 작은
% 사각형들이 보일 것입니다...
%
% MacOS/X에서는 Screen 환경 설정 'TextRenderer'로 선택할 수 있는 세 가지 텍스트
% 렌더링/레이아웃 방식이 있습니다. 기본값 1은 Apple의 ATSU 텍스트 렌더러를
% 선택합니다. 0으로 설정해도 ATSU를 선택하지만 텍스트 레이아웃에 다른 방식을
% 사용합니다. 각 방식은 일부 특수 폰트를 제대로 그리지 못하는 약점이 있어서,
% 최상의 결과를 얻으려면 폰트에 따라 방식을 골라야 할 수 있습니다. 일반적인
% 표준 폰트는 두 방식 모두 제대로 처리합니다. 2로 설정하면 Linux 텍스트 렌더링
% 플러그인을 사용하며("help DrawTextPlugin" 참고), 우리 경험상 모든 폰트를 잘
% 처리하고 OSX ATSU 렌더러보다 성능이 뛰어납니다. 다만 OSX에서는 오랫동안
% ATSU를 사용해 왔고 레이아웃·렌더링 방식마다 텍스트 모양이 조금씩 달라지므로,
% 일관성을 위해 OSX 기본값은 더 우수한 2 대신 1로 두었습니다.
%

% 11/26/07  mk      Wrote it. Derived from Allens DrawSomeTextDemo.

try
    % 디스플레이 번호가 가장 큰 화면을 고르는 것은 자극을 어디에 표시할지
    % 가장 그럴듯하게 추측하는 방법입니다.
    screens=Screen('Screens');
    screenNumber=max(screens);
    
    % 이 preference 설정은 각 운영체제에서 고품질 텍스트 렌더러를 선택합니다.
    % 고품질 렌더러가 모든 운영체제의 기본값이라 사실 필요는 없습니다. 그래서
    % "안전한 쪽을 고르자"는 의미의 설정에 가깝습니다.
    Screen('Preference', 'TextRenderer', 1);

    % 이 명령은 고품질 텍스트를 위해 텍스트 안티에일리어싱을 무조건 켭니다.
    % 기본 설정은 운영체제가 알아서 결정하게 하는 것(보통 안티에일리어싱 렌더링)이라
    % 여기서 꼭 필요한 것은 아닙니다. 이 코드는 스위치를 보여 주기 위한 것입니다.
    % WindowsXP나 Vista에는 특히 고품질 안티에일리어싱을 위한 설정값 2도 있는데,
    % 품질 차이를 눈으로 느끼지는 못했습니다...
    Screen('Preference', 'TextAntiAliasing', 1);

    % 이 설정은 텍스트에 사용자가 지정한 alpha blending을 비활성화합니다.
    % 기본값이 이미 비활성화라 꼭 필요한 설정은 아닙니다.
    Screen('Preference', 'TextAlphaBlending', 0);

    % 텍스트 커서의 y 위치가 텍스트 경계 상자(bounding box)의 위쪽이 아니라
    % 텍스트 베이스라인의 세로 위치를 정하도록 하고 싶습니다. 이 명령은 그 동작을
    % 기본값으로 켭니다. 다만 Screen('DrawText') 명령에는 경우에 따라 전역 기본값을
    % 덮어쓸 수 있는 선택적 플래그가 있습니다:
    Screen('Preference', 'DefaultTextYPositionIsBaseline', 1);
    
    % 기본 50% 회색 배경으로 전체 화면 onscreen window를 엽니다:
    w=Screen('OpenWindow', screenNumber, 128);

    % 장면을 좀 더 흥미롭게 만들려고 노란 타원을 하나 그립니다...
    Screen('FillOval', w, [255 255 0], [0 0 400 400]);

    % 폰트로 'Arial'을 선택하고, 텍스트 크기를 48pts로, 텍스트 스타일을
    % 기본값으로 정합니다:
    Screen('TextFont',w, 'Arial');
    Screen('TextSize',w, 48);
    Screen('TextStyle', w, 0);
    
    % 저수준 Screen('DrawText') 명령으로 그리는 표준 'Hello World' 메시지입니다.
    % x=300, y=100에서 시작하고, Red+Blue 색으로 그립니다:
    Screen('DrawText', w, double('Hello '), 300, 100, [255, 0, 255]);

    % 마지막 텍스트 커서 위치에서부터 텍스트를 이어 붙입니다. 이렇게 하면 앞서
    % 그린 텍스트 뒤에 텍스트가 덧붙어야 합니다...
    Screen('DrawText', w, double('World! Smooth & Funky'));

    % 이제 유니코드 텍스트 렌더링을 해 봅시다...
    % 다음 double 값 배열은 UTF-16 유니코드로 인코딩된 일본어 텍스트입니다.
    % 유니코드 텍스트는 Screen의 텍스트 그리기 함수에 double 타입의 행 벡터
    % (즉, 숫자 행 벡터)로 넘겨야 하며, 이미 그렇지 않다면 double() 연산자 등으로
    % 변환해야 합니다... 일반 텍스트 문자열은 항상 표준 8비트 ASCII 텍스트로
    % 해석됩니다.
    %
    % 이 텍스트 조각을 제공한 사람에 따르면 "일본어로 감사합니다"라는 뜻이라고
    % 합니다. 거짓말이 아니길 바라죠 ;-)
    %
    unicodetext = [26085, 26412, 35486, 12391, 12354, 12426, 12364, 12392, 12358, 12372, 12374, 12356, ...
                    12414, 12375, 12383, 12290, 13, 10];

    % 위 텍스트는 하드코딩한 것입니다. 아래의 *비활성화된* 코드 조각은 텍스트 파일에서
    % 텍스트를 읽어 Shift_JIS 인코딩을 Unicode UTF-16으로 변환한 뒤, double 행렬로
    % 만드는 동일한 작업을 수행합니다. 다만 이 방법은 R2007a(V7.4) 이상 같은 최신
    % Matlab 릴리스에서만 동작합니다. 이 데모가 오래된 Matlab에서도 동작하도록 하려고
    % 주석 처리된 코드로만 보여 줍니다:
    if 0
        fid = fopen([PsychtoolboxRoot 'PsychDemos/japanese_shiftJIS.txt'], 'r', 'n','Shift_JIS');
        unicodetext = native2unicode(fread(fid),'Shift_JIS'); %#ok<N2UNI>
        fclose(fid);
        disp(unicodetext);
        unicodetext = double(transpose(unicodetext));
    end
    
    % MS-Windows에서는 일본어 텍스트를 그리려면 특수 동아시아 폰트 지원 키트를
    % 설치해야 합니다. 어떻게 해야 할까요? 다음을 참고하세요...
    % http://www.coscom.co.jp/japanesefont/index.html
    %
    % 조금 더 자세한 정보:
    % http://www.alanwood.net/unicode/fonts_windows.html#japanese
    %
    % 설치 후에는 위에서 선택한 "Courier New" 폰트로 텍스트 그리기가 "그냥" 잘
    % 동작하는 것처럼 보입니다.
    
    % OS/X에서 레거시 텍스트 렌더러 type 0을 쓰면 ...
    if IsOSX
        % ... 일본어 문자를 지원하는 폰트를 골라야 합니다...
        Screen('TextFont', w, 'Hiragino Mincho Pro');
    end

    if Screen('Preference', 'TextRenderer') == 1
        % 기본 크로스 플랫폼 텍스트 렌더러 플러그인(type 1)에서는 지원 언어를 기준으로
        % 폰트를 자동 선택할 수 있습니다. 예를 들어 이런 조건의 폰트를 요구합니다...
        if 1
            % ... 'ja'본어 지원, 가장 잘 맞는 폰트:
            Screen('TextFont', w, '-:lang=ja');
        else
            % ... 'he'브루어(히브리어) 지원, 가장 잘 맞는 폰트:
            Screen('TextFont', w, '-:lang=he');
            % 물론 이때는 히브리어 문자(유니코드 코드 포인트)가 들어 있는 텍스트
            % 문자열도 함께 넘겨야 합니다:
            unicodetext = 1488:1514;
        end
    end

    % 이제 저수준 Screen 명령으로 위치 (20, 300), 검은색(==0)으로 텍스트를
    % 한 번 그립니다 ...
    y = 200;
    Screen('DrawText', w, unicodetext, 20, y, 0);
    
    % 글자 위쪽과 텍스트 베이스라인에 초록색 선을 그려서, 'DrawText'가 이제
    % 48 pts 텍스트 크기 설정을 얼마나 잘 따르는지 보여 줍니다...
    Screen('DrawLine', w, [0 255 0], 100, y - 48, 1400, y - 48);
    Screen('DrawLine', w, [0 255 0], 100, y, 1400, y);

    % ...그리고 편리한 고수준 DrawFormattedText 명령으로 한 번 더 가운데
    % 정렬합니다...
    DrawFormattedText(w, unicodetext, 'center', 'center');

    % 이번에는 'Times' 폰트, 86pts 크기, 빨간색으로 사용자에게 데모 종료 방법을
    % 알립니다:
    Screen('TextFont',w, 'Times');
    Screen('TextSize',w, 86);
    Screen('DrawText', w, 'Hit any key to continue.', 100, 600, [255, 0, 0]);

    % 텍스트 슬라이드를 화면에 표시합니다:
    Screen('Flip',w);

    % 키를 누를 때까지, 이어서 키를 뗄 때까지 기다립니다:
    KbStrokeWait;
    
    % 재미있는 작은 애니메이션 반복입니다. 텍스트가 화면 위에서 아래로
    % 스크롤되다가 키를 누르면 멈춥니다...
    vbl=Screen('Flip',w);
    tstart=vbl;
    count=-100;
    while ~KbCheck && count < 1200
        % 아핀(affine) 텍스트 변환을 시험해 볼까요?
        doAffine = 0;
        if doAffine
            % 예. 회전과 평행 이동을 적용합니다:
            angle = 2 * (GetSecs - tstart) / 360 * 2 * 3.141592654;
            delta = 10 * sin((GetSecs - tstart));
            newmatrix = [ cos(angle), -sin(angle), delta ; ...
                          sin(angle),  cos(angle), delta ];

            oldmatrix = Screen('TextTransform', w, newmatrix)
            Screen('TextBackgroundColor', w, [0 255 0 128]);
        end

        % 텍스트 베이스라인을 초록색으로 그립니다...
        Screen('DrawLine', w, [0 255 0], 100, count, 1400, count);
        % 텍스트의 경계 상자(bounding box)를 계산합니다...
        [normRect realRect, ~, xAdvance] = Screen('TextBounds', w, 'Hit any key to exit.', 100, count);

        % 텍스트를 그립니다...
        newX = Screen('DrawText', w, 'Hit any key to exit.', 100, count, [255, 0, 0, 255]);
        Screen('DrawText', w, 'This is yellow.', [], [], [255, 255, 0, 255]);

        % 텍스트의 경계 상자를 시각화합니다:
        Screen('FrameRect', w, [255 0 255], realRect);

        % 다음 텍스트 문자열로 넘어가는 가로 진행량(horizontal advance)을
        % 시각화합니다:
        realRect(1) = realRect(3);

        % 여기서 100 + xAdvance, 즉 oldX + xAdvance는 텍스트를 그린 뒤의 newX와
        % 같아야 합니다:
        if ~doAffine
            realRect(3) = 100 + xAdvance;
            Screen('FrameRect', w, [255 255 0], realRect);
        end

        % count를 갱신하고 프레임을 표시합니다...
        count=count+1;
        Screen('Flip',w);
    end
    
    Screen('Flip', w);

    % 그럼 이제 24 pts 크기, 파란색으로 멋진 작별 인사 메시지를 띄웁니다:
    Screen('TextSize',w, 24);
    DrawFormattedText(w, 'Hit any key to exit the demo. Bye!', 'center', 'center', [0 0 255]);
    Screen('Flip', w);
    
    % 키를 누를 때까지 기다린 뒤 마지막으로 한 번 더 flip합니다:
    KbStrokeWait;
    Screen('Flip', w);
    
    Screen('Preference', 'DefaultTextYPositionIsBaseline', 0);

    % 화면을 닫습니다. 이제 끝났습니다...
    sca;

catch
    % 이 "catch" 블록은 위의 "try" 블록에서 오류가 났을 때 실행됩니다.
    % 중요한 점은 onscreen window가 열려 있으면 닫아 준다는 것입니다.
    Screen('Preference', 'DefaultTextYPositionIsBaseline', 0);
    sca;
    psychrethrow(psychlasterror);
end