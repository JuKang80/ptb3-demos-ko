% DrawTextEncodingLocaleSettings
%
% Screen('DrawText', window, text) 명령으로 "표준" ASCII 텍스트, 즉 "표준" 라틴 문자(예:
% abcdef....ABCDEF....)와 숫자 01234567890, 그리고 .,!?#@$%& 등의 몇 가지 문장 부호와 기호만 포함한
% 텍스트를 그리는 데만 관심이 있다면 따로 할 일이 없습니다. Screen('DrawText')와 DrawFormattedText()가 이런
% 텍스트를 문제없이 처리합니다.
%
% UTF-16 인코딩을 따르면서 BMP(기본 다국어 평면)에 있는 문자나 코드 포인트를 포함한 "네이티브" 유니코드 텍스트 문자열을 그리려면,
% 유니코드 코드 포인트 문자열을 double형 벡터로 변환하기만 하면 됩니다. 즉, double() 클래스의 숫자 벡터로 전달하면 됩니다(예:
% 히브리 알파벳의 처음 세 문자를 나타내는 text = [1424, 1425, 1426]).
%
% BMP 밖의 유니코드 텍스트 문자를 직접 그리는 것도 "help DrawTextPlugin"에 설명된 대로 필요한 소프트웨어를 설치했다면
% 기본 텍스트 렌더러와 같은 방식으로 가능합니다. 이 경우 유니코드 코드 포인트는 65535보다 큰 값을 가질 수 있습니다. 즉, 내부적으로
% UTF-32 / UCS-4 문자로 처리되며, 각각의 숫자가 정확히 하나의 문자를 나타내고 그 숫자는 어떤 Unicode 평면의 코드 포인트든
% 될 수 있습니다.
%
% Screen('Preference', 'TextRenderer', 0)를 선택하거나 표준 렌더러가 작동하지 않을 때 사용되는 레거시 OS/X
% 텍스트 렌더러와 MS-Windows 텍스트 렌더러는 UTF-16 / UCS-2 인코딩만 지원합니다. 따라서 BMP 밖의 문자는 각각 0에서
% 65535 사이의 값을 가진 코드 포인트 쌍으로 표현해야 합니다. double형 벡터에서 연속된 두 값이 BMP 밖의 문자 하나를
% 나타냅니다.
%
% ASCII 문자가 아닌 문자열, 즉 일부 싱글바이트 인코딩 체계나 멀티바이트 인코딩 체계로 인코딩된 문자열이나, double이 아닌
% UTF-8로 인코딩된 바이트의 시퀀스로 표현된 유니코드 문자들도 그릴 수 있습니다. 그러려면 먼저
% Screen('Preference','TextEncodingLocale', newloc)를 호출하여 Screen()에 문자열의 인코딩 체계를
% 알려주어야 합니다. 여기서 newloc은 사용할 텍스트 인코딩 체계의 이름입니다. 유효한 로캘 이름의 예로는 싱글바이트 ISO8859-1
% "Latin-1" 인코딩을 위한 'en_US.ISO8859-1', UTF-8로 인코딩된 유니코드 텍스트를 위한 'UTF-8', 기본 C 언어
% 문자 인코딩을 위한 'C' 등이 있습니다. 빈 문자열 ''을 전달하면 설정이 운영체제의 시스템 기본값으로 초기화됩니다. 이 함수는 이전
% 설정을 반환합니다. OS/X와 Linux에서는 터미널 창에서 "locale -a"를 입력하여 지원되는 모든 설정을 나열할 수 있습니다.
% MS-Windows의 경우 지원되는 코드페이지는 이 URL에서 확인할 수 있습니다:
% http://msdn.microsoft.com/en-us/library/dd317756%28VS.85%29.aspx 예를 들어
% '.1252'로 로캘을 설정하면 MS-Windows 코드페이지 1252, 즉 'windows-1252'가 선택됩니다. UTF-8로 인코딩된
% 유니코드에는 'UTF-8' 설정이 항상 작동해야 합니다. 그 밖에 지원되는 인코딩의 집합은 운영체제에 크게 의존합니다.
%
% Screen에 사용할 인코딩을 알려준 후에는 문자열을 Screen('DrawText')에 전달할 수 있습니다. Matlab이나 Octave가
% 문자열을 예상치 못한 방식이나 통제할 수 없는 방식으로 변경하지 않도록 하려면 문자열을 uint8 벡터로 전달하면 됩니다. 대부분의 경우
% 문자열을 uint8 벡터로 전달하는 것이 권장됩니다. Matlab과 Octave의 여러 버전은 운영체제마다 일반적인 char() 문자열을
% 서로 다른 방식으로 저장하고 처리하므로, 종종 예상치 못한 결과를 초래할 수 있습니다. 일부 환경에서는 일반 텍스트 문자열을 직접 전달할 수
% 있지만, 서로 다른 컴퓨터 시스템이나 Matlab, Octave 버전 간에 이식성이 보장되지는 않습니다.
%
% 특정 텍스트 문자열에 대해 예상치 못한 결과가 나오면 drawtext 작업 전에 Screen('Preference','Verbosity',
% 10)를 호출해 볼 수 있습니다. 그러면 이 함수는 전달된 문자열을 유니코드 형식으로 변환한 뒤 일련의 숫자로 출력합니다. 이를 통해 어떤
% 유니코드 문자가 생성되었는지 확인할 수 있습니다.
%
%
% Screen('DrawText')가 최종 (유니코드) 텍스트 문자열을 제대로 받았다고 가정하더라도, 문자열의 문자를 지원하는 글꼴을
% 선택했는지도 확인해야 합니다. 예를 들어 모든 글꼴이 히브리어 문자를 지원하는 것은 아닙니다. 적절한 글꼴 fontName을 선택하려면
% Screen('TextFont', window, fontName)를 사용하세요. 이런 글꼴을 찾는 방법은 운영 체제마다 다릅니다. 기본
% 텍스트 렌더러는 이름 대신 속성으로도 글꼴을 선택할 수 있으며, 예를 들어 요청한 언어를 지원하는 글꼴을 선택할 수 있습니다.
% Screen('Textfont', window, '-:lang=he')는 히브리어를 지원하는 글꼴을 선택하고,
% Screen('Textfont', window, '-:lang=ja')는 일본어 문자를 지원하는 글꼴을 선택합니다. 더 많은 예는
% DrawHighQualityUnicodeTextDemo.m의 코드를 참고하세요.
%
% 이 스크립트를 실행하려고 DrawTextEncodingLocaleSettings를 입력하면, 시스템 글꼴과 텍스트 렌더러가 이를 지원하는
% 경우 일부 히브리어 문자가 렌더링되는 것을 볼 수 있습니다. 이 코드는 UTF-8 유니코드 문자열을 'DrawText'에 전달하는 방법을
% 보여주는 예제 역할도 합니다.
%

PsychDefaultSetup(1);

try
    screenid = max(Screen('Screens'));
    w = Screen('Openwindow', screenid, 255);
    Screen('TextSize', w, 48);
    Screen('Preference', 'TextRenderer', 1);
    Screen('TextFont', w, '-:lang=he');
    
    % UTF-8로 인코딩된 히브리어 문자가 들어 있는 uint8 벡터:
    y = uint8([215  148  215  169  215  160  215  153  215  157   44   32  215  149  215  160 215  162  215  169  215  148]);
    
    if ~IsLinux
        oldone = Screen('Preference', 'TextEncodingLocale', 'UTF-8');
    else
        oldone = Screen('Preference', 'TextEncodingLocale', 'en_US.UTF-8');
    end
    
    Screen('DrawText', w, y, 10, 100);
    Screen('Flip', w);
    
    KbStrokeWait;
    Screen('CloseAll');
    Screen('Preference', 'TextEncodingLocale', oldone);
catch
    sca;
    
    if exist('oldone','var')
        Screen('Preference', 'TextEncodingLocale', oldone);
    end
    
    psychrethrow(psychlasterror);
end
