% DrawTextPlugin -- 플러그인 기반 Screen('DrawText') 텍스트 렌더러입니다.
%
% Screen이 외부 텍스트 렌더러 플러그인을 불러오는 데 실패하여 Screen()이 이곳으로 오라고 지시했기 때문에 이곳에 오게 되었을
% 것입니다.
%
% 모든 운영 체제에서 함수 Screen('DrawText')와 Screen('TextBounds')는 고품질 텍스트의 그리기와 처리를 위해
% 외부 텍스트 렌더링 플러그인을 사용하려고 시도합니다. 이를 통해 고급 텍스트 레이아웃과 서식, 임의의 텍스트 크기에서의 고품질 안티앨리어싱
% 텍스트 렌더링, TrueType와 같은 최신 글꼴 지원, 그리고 국제 Unicode 문자 집합 전체의 그리기 지원이 가능합니다. 모든 운영
% 체제에서 사용할 수 있다는 점은 서로 다른 시스템에서 (더) 일관된 텍스트 모양을 가능하게 합니다. 다만 이를 관리하지 않으면 운영 체제마다
% 설치된 글꼴의 차이로 인해 텍스트 모양에 약간의 차이가 생길 수 있습니다.
%
% 어떤 텍스트 렌더러를 사용할지는 Screen('Preference','TextRenderer', type)를 통해 설정할 수 있으며,
% Screen('DrawText', ...)를 처음 호출한 뒤 type = Screen('Preference','TextRenderer')는
% 실제로 사용되는 텍스트 렌더러의 'type'을 보고합니다. 'type'이 1이면 플러그인 기반 렌더러가 사용됨을 의미하고, 'type'이
% 0이나 -1이면 예를 들어 텍스트 렌더링 플러그인을 불러오는 데 실패했기 때문에 품질이 낮은 대체 렌더러가 사용됨을 의미합니다.
%
% drawtext 플러그인 렌더러를 사용할 수 없다면, 필요한 제3자 라이브러리가 설치되지 않았거나 호환되지 않는 버전일 가능성이 큽니다. 이
% 플러그인을 사용하려면 운영 체제에 FreeType-2 및 FontConfig 라이브러리가 제대로 설치되어 있어야 합니다. 즉, 시스템
% 라이브러리 검색 경로상의 어떤 폴더에든 저장되어 있어야 합니다.
%
% 필요한 제3자 라이브러리를 구하는 방법:
% ==============================================
%
% Linux:
% ------
%
% 할 일이 없습니다. Linux에서는 이 라이브러리들이 제대로 된 GNU/Linux 배포판의 기본 설치에 포함되어 있으므로, 보통 사용자가
% 수동으로 설정할 필요가 없습니다.
%
% macOS:
% ------
%
% GNU/Octave가 있는 macOS에서는 이 라이브러리들이 Octave의 일부이므로 아무것도 할 필요가 없습니다. Matlab과 함께
% macOS를 사용한다면 멀티미디어 지원도 제공하고 GStreamer가 필요한 라이브러리를 제공하는 GStreamer(도움말
% GStreamer)를 설치할 것을 권장합니다. GStreamer 외의 다른 출처로는 HomeBrew나 XQuartz(macOS용 X11)이
% 있습니다. macOS 링커가 찾을 수 있기만 하면 이 라이브러리의 다른 출처도 작동할 수 있지만, GStreamer와 HomeBrew로만
% 테스트되었습니다.
%
% 최근의 일부 Matlab 버전, 예를 들어 R2015a 및 R2015b에는 구식이며 호환되지 않는 libfreetype.6.dylib 버전이
% 포함되어 있어 문제를 일으킬 수 있습니다. 이러한 문제나 오작동, 충돌이 발생하면 해당 파일을 삭제하거나 이름을 바꾸거나 다른 곳으로
% 옮기세요. 예를 들어 R2015b에서는 다음 파일을 삭제하거나 이름을 바꿔야 합니다:
%
% /Applications/MATLAB_R2015b.app/bin/maci64/libfreetype.6.dylib
%
% Windows:
% --------
%
% MS-Windows에서는 GStreamer 멀티미디어 프레임워크를 설치해야 합니다. 설치 방법은 "help GStreamer"를 참고하세요.
% 그렇지 않으면 Psychtoolbox는 구식의 저품질 GDI 텍스트 렌더러를 대신 사용합니다. Psychtoolbox 버전 3.0.19부터는
% GStreamer v1.22 이상을 *반드시* 설치해야 합니다(최신 테스트 버전의 다운로드 링크는 "help GStreamer" 참고). 그
% 이전 버전은 모두 작동하지 않습니다!
%
% 운영 체제 업데이트 후나 새 텍스트 폰트 설치 후에 스크립트가 처음으로 텍스트 그리기 함수를 호출하면, 소위 fontconfig 캐시가 다시
% 구축되는 동안 수 초에서 심지어 수 분까지 긴 멈춤이 발생할 수 있습니다. 인내심이 중요합니다. 이 멈춤이 한 번만이 아니라 텍스트 그리기를
% 호출할 때마다 발생한다면, 시스템에 문제가 생겼을 수 있으며, 이는 저희 이슈 트래커의 GitHub 이슈 #429 및 #579에 설명되어
% 있습니다:
%
% https://github.com/Psychtoolbox-3/Psychtoolbox-3/issues/429
% https://github.com/Psychtoolbox-3/Psychtoolbox-3/issues/579
%
% 해결책은 fontconfig 캐시를 수동으로 삭제하는 것입니다. 예를 들어 사용자 이름이 "paul"이라면 다음 파일을 삭제해야 할 가능성이
% 큽니다: "C:\Users\paul\AppData\Local\fontconfig\cache"
%
% 일부 사용자는 캐시 파일의 위치가 다른 곳일 수도 있다고 보고합니다. 예를 들어 위의 사용자 "paul"의 경우
% "C:\Users\paul\.cache\fontconfig\" 아래에 있을 수 있으므로, 그 폴더에 있는 파일들도 삭제해야 합니다.
%
% Psychtoolbox의 표준 텍스트 렌더러에 관한 추가 배경 정보:
% =================================================================
%
% macOS에서는 여전히 Screen('Preference','TextRenderer', 0) 명령을 통해 Apple의 CoreText 텍스트
% 렌더러를 선택할 수 있지만, Apple의 텍스트 렌더러는 거의 모든 면에서 열등합니다. 플러그인 렌더러가 어떤 이유로 작동하지 않으면
% Apple의 CoreText 렌더러도 자동으로 선택될 것입니다. MS-Windows에서는 여전히
% Screen('Preference','TextRenderer', 0)를 통해 레거시 MS-Windows GDI 텍스트 렌더러를 선택할 수
% 있습니다. 이 렌더러는 안티앨리어싱 품질이 낮고, Screen('TextBounds')를 통한 텍스트 경계 상자 계산이 덜 정확하며, 텍스트
% 위치 지정도 덜 정확하고 텍스트 그리기 속도도 느립니다. 게다가 이 레거시 GDI 텍스트 렌더러는 HiDPI "Retina" 디스플레이에서
% 문제가 있으며 텍스트를 크기와 모양 모두 잘못 렌더링할 수 있습니다.
%
% 텍스트 렌더러 플러그인은 텍스트 렌더링 및 텍스트 처리를 위한 여러 무료 소프트웨어 라이브러리의 조합을 기반으로 하는 고속 렌더러를
% 구현합니다:
%
% * OGLFT (http://oglft.sourceforge.net/) OpenGL-FreeType 라이브러리.
% * FreeType-2 (http://freetype.sourceforge.net/) 라이브러리.
% * FontConfig (http://www.fontconfig.org) 라이브러리.
%
% FontConfig 라이브러리는 사용자 코드가 지정한 특정 글꼴 사양에 맞춰 최적의 글꼴과 글꼴 설정을 찾는 데 사용되며, 이 과정을 "글꼴
% 매핑"이라고 합니다. FontConfig는 내부적으로 FreeType-2 라이브러리를 사용해 시스템의 글꼴 파일을 처리하고 매칭 과정에
% 필요한 모든 정보를 수집합니다.
%
% 글꼴과 설정이 선택된 후에는 FreeType-2를 사용해 글꼴을 로드하고 고품질의 문자 글리프로 변환합니다. 그런 다음 OGLFT
% 라이브러리를 사용해 이 글리프들을 OpenGL로 빠르게 그리기에 최적화된 형식으로 변환합니다. OGLFT는 또한 글리프, 텍스트 레이아웃,
% 텍스트 크기 및 경계 상자의 측정, 그리고 실제 텍스트 그리기의 캐싱도 수행합니다.
%
% 실제 플러그인은 이 모든 작업을 조정하고 Screen()과 통신합니다.
%
% 플러그인의 소스 코드는 Psychtoolbox 소스 트리의 PsychSourceGL/Cohorts/FTGLTextRenderer/ 아래에서
% 찾을 수 있습니다.
%
% 플러그인 자체는 Psychtoolbox 설치의 Psychtoolbox/PsychBasic/PsychPlugins 폴더에 저장되어 있습니다.
% Screen()은 동적 로드를 위해 이 위치에서 플러그인을 찾습니다.
%
