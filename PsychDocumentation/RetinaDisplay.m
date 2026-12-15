% RetinaDisplay - HiDPI "Retina" 디스플레이를 다루는 방법.
%
% 표준 X11 디스플레이 시스템을 쓰는 Linux에서는 특별한 조치가 필요 없으며,
% Psychtoolbox가 보기에 HiDPI "Retina" 디스플레이는 일반 디스플레이처럼
% 그냥 동작합니다.
%
% Apple OSX에서는 Psychtoolbox가 기본적으로 Retina 디스플레이에서 표준
% 해상도 디스플레이를 에뮬레이션하여, Retina 디스플레이 시대 이전에 작성된
% 기존 사용자 코드나 Psychtoolbox 3.0.11 이하 버전에서 작성된 코드가 계속
% 동작하게 해 줍니다. Retina 디스플레이의 기본 고해상도를 완전히 활용하려면
% imaging pipeline 작업 PsychImaging('AddTask', 'General', 'UseRetinaResolution');을
% 사용하십시오. 그러면 전체 해상도가 드러나지만 그래픽 카드에 더 많은
% 그래픽 성능을 요구합니다.
%
% MS-Windows에서는 상황이 어려울 수 있습니다. 사용 중인 Windows 버전과
% Matlab 버전, 그리고 실행 중인 다른 응용 프로그램과 그 응용 프로그램이
% HiDPI Retina 디스플레이에서 그 응용 프로그램이 어떤 상태인지에 따라 달라집니다.
%
% Windows XP와 그 이전 버전에서는 그냥 잘 동작하지만, Retina 디스플레이에
% 표시하면 응용 프로그램 창이 아주 작아 보입니다.
%
% Windows Vista와 Windows 7에서는 Psychtoolbox가 전체 화면 온스크린
% 윈도우에서는 기본적으로 DWM(Desktop Window Manager)을 끕니다. 그러면
% 최적의 디스플레이 타이밍 정밀도를 보장하고 Retina 디스플레이 문제를
% 피할 수 있으며, 사실상 시스템을 Windows XP 시스템처럼 만들어 줍니다.
% DPI aware 응용 프로그램은 이런 구성에서도 계속 올바르게 표시되지만,
% DPI aware가 아닌 앱은 Retina 디스플레이에서 작고 쓰기 어렵게 보일 수
% 있습니다. R2015b보다 오래된 모든 Matlab 버전은 DPI aware가 아니므로
% 이런 문제를 겪을 가능성이 큽니다.
%
% Windows 8 이후에서는 Psychtoolbox가 DWM을 끌 수 없습니다. 표준 해상도
% 디스플레이에 Psychtoolbox 창을 표시하면 아마 잘 동작할 것입니다. HiDPI
% Retina 디스플레이에 표시하려면 GNU/Octave를 쓰거나, DPI aware인 Matlab
% 버전, 즉 적어도 R2015b 이상을 쓰도록 해야 합니다. 또한 다른 DPI aware가
% 아닌 응용 프로그램이 실행 중이지 않거나, 적어도 자극 모니터에 표시되지
% 않도록 해야 할 것입니다. 그런 응용 프로그램이 DWM 사용을 유발해 자극
% 타이밍 문제를 일으키기 때문입니다.
%
% 그리고 Windows 8 이후에서는 자극 디스플레이가 지정된 "primary display"여야
% 합니다. DPI 설정은 항상 primary display에 적용되므로, 이렇게 해야 DPI
% 설정이 자극 디스플레이에 적용됩니다. primary display가 아닌 디스플레이에
% 표시되는 응용 프로그램은 그 디스플레이의 DPI 설정이 primary display와
% 다르면 DWM 스케일링의 영향을 받습니다. 실행 중인 Matlab이나 Octave가
% 그런 DPI가 다른 디스플레이에서 DWM을 유발해 해를 끼칠 수 있습니다.
% 타이밍 정밀도를 위해 자극 디스플레이를 지정된 primary display로 만드는
% 것이 일반적으로 좋습니다. 이는 디스플레이 설정 제어판에서 "Make this my
% main display" 확인란 같은 항목으로 설정할 수 있습니다.
%
% Retina 디스플레이와 함께 쓰면서 이런 문제를 우회하거나 해결할 수 없는
% Matlab 버전이나 Windows 8 이후 버전을 꼭 써야 한다면, Windows DPI 설정을
% 덮어쓰는 방법도 있습니다. 디스플레이 제어판 어딘가의 고급 설정이나 "Make
% text appear bigger or smaller" 항목에 있을 수 있으니, Google 검색으로
% 찾아보십시오. 그러면 Retina 디스플레이에서 응용 프로그램이 너무 작게
% 보이는 대가를 치르는 대신 DPI 관련 타이밍 문제가 사라집니다. 또 다른
% 방법은 HiDPI/Retina 디스플레이에 표시하려는 모든 응용 프로그램(Matlab도
% 포함!)의 DPI 스케일링을 끄는 것입니다. 그러면 리스케일링과 DWM 유발을
% 피할 수 있지만, Retina 디스플레이에서 그 응용 프로그램 GUI가 너무 작게
% 보이는 대가를 치릅니다. 응용 프로그램 아이콘을 마우스 오른쪽 버튼으로
% 클릭하고, 컨텍스트 메뉴에서 "Properties" 항목을 선택한 다음, 속성 대화
% 상자에서 "Compatibility" 탭을 선택하면 됩니다. 그 탭에서 "Disable display
% scaling on high DPI settings" 항목을 체크한 뒤 "OK"를 클릭해 새 설정을
% 적용하고 응용 프로그램을 다시 시작하십시오.
%
% Windows 멀티 디스플레이 구성에서 한 사용자가 HiDPI를 고치기 위해 해야
% 했던 또 다른 특이 사례는 Psychtoolbox 포럼 메시지 #23414를 참고하십시오.
%
% https://groups.yahoo.com/neo/groups/PSYCHTOOLBOX/conversations/messages/23414
%
% Windows는 올바른 시각 자극 제시와 자극 제시 타이밍 자체에도 문제가
% 많을 뿐 아니라, HiDPI/Retina 디스플레이와 함께 쓰면 특히 문제가 많을 수
% 있습니다. 그러므로 Linux로 옮기는 것이 좋은 생각일 수 있고, Windows를
% 꼭 써야 한다면 Windows 7을 고수하거나, 그보다 늦은 Windows 버전을 써야
% 한다면 Windows 10으로 올리는 것이 좋습니다. 그런 다음 단일 디스플레이
% 구성으로 제한하거나, DPI aware 응용 프로그램만 이 구성에서 실행되도록
% 하는 것도 좋은 생각일 것입니다.
%
% 행운을 빕니다!
%
