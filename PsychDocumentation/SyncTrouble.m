% SyncTrouble -- 동기화 문제의 원인과 해결 방법.
%
% 이 도움말 페이지를 찾아오신 이유는 대부분, Psychtoolbox가
% "SYNCHRONIZATION FAILURE" 또는 그와 비슷한 오류 메시지를 내고
% 중단하면서 이 페이지를 읽어보라고 안내했기 때문일 것입니다.
%
% 배경: retrace와의 올바른 동기화가 중요한 이유.
%
% Screen('OpenWindow')를 실행하면 Psychtoolbox는 몇 가지 보정(calibration)
% 루틴을 돌려서, backbuffer와 frontbuffer의 교체(즉 Screen('Flip')이 하는 일)가
% 디스플레이의 수직 귀선 신호(vertical retrace signal, 흔히 VBL)에 제대로
% 동기화되는지 확인합니다. 동시에 실제 모니터의 화면 재생 주기, 즉 두 VBL
% 신호 사이의 경과 시간을 측정합니다. 깜박임과 찢어짐(tearing) 없이 정확한
% 시점에 시각 자극을 제시하려면 buffer 교체가 반드시 디스플레이의 VBL 구간
% 동안에만 일어나야 합니다. VBL(vertical blank)은 디스플레이가 마지막
% 주사선(scanline)까지 갱신을 마치고, 다시 첫 주사선부터 화면 표면을 그리기
% 시작하기 전까지 생기는 짧은 시간 틈입니다. 이 짧은 틈은 CRT 디스플레이에
% 꼭 필요한 것이며, 평판(flat panel)이나 비디오 프로젝터에서도 호환성이나
% 다른 기술적 이유로 유지되고 있습니다. Screen('Flip') 명령을 내리면 그래픽
% 하드웨어는 온스크린 윈도우의 backbuffer에서 대기 중인 그리기 작업과 이미지
% 처리 작업을 모두 마무리하여, 최종 자극 이미지가 제시될 준비를 갖춥니다.
% 그런 다음 다음 VBL 구간이 시작되기를 기다렸다가 온스크린 윈도우의
% backbuffer와 frontbuffer를 맞바꿉니다. 새로 그린 자극이 담긴 backbuffer가
% frontbuffer가 되어, 디스플레이의 다음 refresh 주기부터 이어지는 모든 refresh
% 주기에 걸쳐 화면으로 주사되어 피험자에게 표시됩니다. 다시 온스크린
% 윈도우에 새 자극을 그리고 Screen('Flip')으로 디스플레이를 갱신할 때까지
% 이 상태가 유지됩니다.
%
% 동작이 정상인 시스템에서는 이 double buffer swap이 VBL 시작 시점에
% 마이크로초보다 나은 정확도로, 1마이크로초 안에 일어납니다. 따라서 시각
% 내용의 모든 변화는 디스플레이가 갱신되지 않는 VBL 구간에서만 일어나며,
% 디스플레이의 주사 주기 도중 화면 내용을 바꿀 때 옛 자극과 새(미완성)
% 자극이 섞여 생길 수 있는 깜박임이나 tearing은 피할 수 있습니다. 이 buffer
% 교체가 일어난 정확한 시점은 Screen('Flip') 명령이 timestamp로 반환합니다.
% 이 값은 시각 자극 시작 시점을 가장 잘 정의해 주는 timestamp이며,
% Screen('Flip')의 'when' 인자를 사용하면 앞으로의 자극 시작 시점을 이 정확한
% 기준점에 맞추어 정할 수 있습니다.
%
% 동기화가 제대로 되지 않으면 애니메이션(영화/움직이는) 자극에서 매우 강한
% 깜박임과 tearing artifact가 보이고, 정적 자극을 연속으로 제시하거나 빠르게
% 제시할 때 자극 시작 시점이 전혀 정의되지 않으며, fMRI, EEG, 소리 같은 외부
% 자극·수집 장치에 시각 자극 제시를 동기화할 방법도 없습니다. 또한 자극 시작
% 시점을 정확하게 얻을 방법도 없습니다.
%
% 다만 아주 특별한 요구가 있다면, Matlab/Octave의 실행을 수직 귀선에
% 동기화하는 기능을 끄거나, Screen('Flip')의 'dontsync' 플래그를 적절히
% 설정해 자극 시작을 수직 귀선에 동기화하는 기능 자체를 완전히 끌 수
% 있습니다.
%
% tearing에 관한 더 자세한 내용은 Wikipedia의 "Tearing", "Double buffering",
% "Vertical Synchronization" 문서와 www.psychtoolbox.org의 정보 페이지를
% 참고하십시오.
%
% 테스트: Psychtoolbox가 retrace 동기화를 검사하는 방법.
%
% 온스크린 윈도우를 연 뒤, Psychtoolbox는 측정 루프를 실행하며 Screen('Flip')
% 명령을 내리고 두 번의 연속된 flip 명령 사이에 경과한 시간을 측정합니다.
% 루프를 한 번 돌 때마다 refresh 샘플 하나를 얻습니다. 각 샘플은 유효한지
% 검사합니다. 지속 시간은 4밀리초보다 길고 40밀리초보다 짧아야 하는데, 사용
% 가능한 디스플레이 장치 중 25Hz보다 느리거나 250Hz보다 빠르게 갱신되는 것은
% 없다고 가정하기 때문입니다. 또한 각 샘플은 운영체제가 제시하는 기대값과
% 비교합니다. 예를 들어 운영체제가 100Hz의 공칭 refresh rate를 보고하면 샘플
% 지속 시간은 대략 1000 ms / 100 Hz == 10밀리초여야 합니다. 어떤 컴퓨터
% 시스템에든 타이밍 jitter가 있어 기대값에서 어느 정도 벗어날 수 있으므로,
% 이 기대값 주위 ±20% 범위에 드는 샘플은 유효한 것으로 받아들입니다. 이
% 기본 검사를 통과하지 못한 샘플은 버립니다. 유효한 샘플은 평균값을 갱신하는
% 데 쓰이며, 평균의 표준편차도 함께 계산합니다. 측정 루프는 유효한 샘플을
% 최소 50개 얻었고 평균으로부터의 표준편차가 200마이크로초 미만이 되면
% 끝납니다. 5초의 측정 구간 안에 이 조건을 만족하지 못하면 보정을 중단하고
% 최대 세 번까지 다시 시도합니다. 최대 세 번의 보정 실행에서도 유효한 측정을
% 얻지 못한다면, 중대한 타이밍 문제가 있거나 그래픽 하드웨어가 buffer 교체를
% 수직 귀선에 제대로 동기화하지 못하거나, buffer 교체가 끝난 시점을 안정적으로
% 감지하지 못한다는 뜻입니다. 이 경우 "SYNCHRONIZATION FAILURE" 오류 메시지와
% 함께 중단됩니다. 이 보정 루프가 모니터 refresh의 유효한 평균 측정값을
% 내놓았다고 가정하면, 그 값을 운영체제가 보고한 값과 비교하고, Windows와
% 일부 Linux 및 macOS 시스템에서는 rasterbeam 위치를 직접 조회해 모니터
% refresh 간격을 측정하는 독립 측정 루프의 결과와도 비교합니다.
%
% 사용 가능한 모든 측정값이 비슷한 결과를 보여야만 테스트가 최종적으로
% PASSED로 판정되며, Psychtoolbox는 실행을 계속하고 계산된 모니터 refresh
% 간격을 모든 내장 타이밍 검사와 정확한 시점의 자극 제시에 내부적으로
% 사용합니다.
%
% 동기화 테스트가 실패하는 원인과 해결 방법:
%
% 동기화 실패의 원인은 여러 부류가 있습니다. 아래 목록을 차례로 내려가며
% 문제가 해결되거나 목록 끝에 도달할 때까지 원인과 해결책을 확인해 보십시오.
%
% 1. 잘못된 설정: 보통 MS-Windows 시스템에서만 문제가 되며, 그래픽 카드의
% 디스플레이 설정 제어판에서 그래픽 드라이버 매개변수 몇 가지를 사용자
% 지정할 수 있습니다. 이 설정 중 일부가 잘못되어 있으면 동기화 실패를
% 일으킬 수 있습니다.
%
% -> "Synchronize bufferswaps to the vertical retrace" 옵션이 "Application
% controlled" 또는 "Application controlled, default to on"으로 되어 있는지
% 확인하십시오. 옵션 이름은 그래픽 카드마다 다르므로 그와 비슷한 항목을
% 찾아보십시오. 다른 이름의 예로는 "Wait for vertical sync", "Wait for
% vertical refresh" 등이 있습니다. 이 설정이 강제로 off이고 *응용 프로그램
% 제어가 아니라면*, 하드웨어가 화면 표시(buffer swap)를 디스플레이의 비디오
% refresh 주기에 동기화하지 않으므로 동기화 테스트가 실패합니다.
%
% -> "Triple buffering" 설정이 꺼져 있는지 확인하고, "Multibuffering" 설정을
% 고를 수 있다면 "double buffering", "wait for 1 video refresh", "swap every
% refresh" 중 하나로 맞추십시오. 이런 옵션이 없을 수도 있지만, 있다면 다른
% 설정에서는 동기화 테스트가 운 좋게 통과하더라도 나중에 자극 시작 시점
% timestamp 기록이 오류로 실패할 수 있습니다. MS-Windows와 macOS에서는
% triple buffering이 시작 테스트 중 환영 화면이 "흔들리거나" "진동하는"
% 모습으로 나타나기도 합니다. 이것이 문제의 원인을 보여주는 시각적 표시입니다.
% 다만 어떤 종류의 triple buffering은 흔들림 같은 시각적 표시를 내지 않으므로,
% 이 진단법이 많은 문제적 triple buffering 사례를 놓칠 수 있습니다! 요즘
% MS-Windows의 많은 최신 Intel 그래픽 칩은 triple buffering을 강제하기도
% 하는데, 적어도 저희는 이를 끄는 방법을 모릅니다. 제어판 설정도, 알려진
% 꼼수도, Windows 레지스트리 조정도 소용없습니다. 그래서 현재 많은 Intel
% 그래픽 칩은 Windows에서 타이밍상 고칠 수 없는 상태로 고장 나 있습니다.
%
% -> "Buffer swap mode" 또는 "Bufferswap strategy" 옵션이 있다면 "Auto
% select", "Page flipping", "Exchange buffers" 중 하나로 설정해야 합니다.
% 소위 "Copy buffers" 또는 "Blitting" 옵션은 성능을 떨어뜨리고 타이밍을
% 부정확하게 만듭니다.
%
% -> 듀얼/멀티 디스플레이 구성에서는 MS-Windows가 한 모니터에 "primary
% monitor", "main monitor", "primary display" 역할을 지정할 수 있습니다.
% 자극 제시에 사용하는 디스플레이 장치가 이 "primary display"여야 합니다.
% 그렇지 않으면 동기화 테스트와 타이밍에서 예상치 못한 문제가 생길 수
% 있습니다.
%
% -> 듀얼 디스플레이 또는 멀티 디스플레이 모드에서는, 여러 디스플레이에
% 걸쳐 자극을 제시하려는 경우(예: 듀얼 디스플레이 구성에서 양안 입체
% 제시) 두 디스플레이의 색 심도, 해상도, refresh rate를 정확히 같게 맞추는
% 것이 중요합니다. "genlocked modes" 또는 "genlocked modes only" 옵션을 고를
% 수 있다면 그 옵션을 선택하거나 활성화하십시오. 이렇게 구성하지 않으면
% 듀얼 디스플레이 자극 제시 시 한쪽 디스플레이에서 심각한 타이밍 문제나
% tearing artifact가 생깁니다. timestamp 기록이 실패할 수도 있습니다.
%
% -> 하이브리드 그래픽 노트북(switchable graphics 노트북, 듀얼 GPU 노트북,
% 또는 마케팅 이름으로 "NVidia Optimus", "AMD Enduro")을 쓰신다면, Linux
% 시스템에서 정확한 타이밍과 성능을 얻도록 설정하는 방법과 MS-Windows에서
% 보통 피할 수 없는 심각한 타이밍 문제를 우회하는 방법을 "help
% HybridGraphics"에서 확인하십시오.
%
% 2. 일시적인 타이밍 이상 또는 시스템 오작동: Matlab/Octave를 다시 시작하거나
% 컴퓨터를 재부팅하면 도움이 될 수 있습니다. 특히 시스템을 오래 재부팅 없이
% 돌렸거나 부하가 높았거나 디스플레이 설정이나 구성을 자주 바꾼 뒤에는
% 시스템의 간헐적 문제가 이렇게 해결되기도 합니다.
%
%
% 3. 드라이버 버그: 많은 그래픽 카드 장치 드라이버에 동기화를 실패하게 하는
% 버그가 있습니다. 보통 Apple macOS나 Microsoft Windows에서만 문제가 되고,
% NVidia 독점 디스플레이 드라이버를 쓰는 Linux에서는 드물며, 오픈소스
% 드라이버를 쓰는 Linux에서는 거의 없습니다. 위의 어떤 단계로도 문제가
% 해결되지 않으면 컴퓨터 제조사나 그래픽 카드 제조사 웹사이트를 확인하거나,
% 운영체제의 "Check for driver updates" 기능으로 그래픽 카드용 새 드라이버가
% 나왔는지 확인하십시오. 새 드라이버가 있으면 업데이트하십시오. 간단한
% 드라이버 업데이트만으로 많은 문제가 해결됩니다.
%
% 4. 드라이버/하드웨어 한계:
%
% 현재의 모든 시스템은 자극을 불투명한 전체 화면 창으로 제시하지 않고
% 창 모드나 투명 모드로 제시하면 신뢰할 만한 연구용 수준의 타이밍을 제공하지
% 못합니다. 이는 동기화 실패, 부정확하거나 신뢰할 수 없는 timestamp 기록 및
% 다른 성능 문제로 이어질 수 있습니다. 비전체화면 창이나 투명 창은 개발,
% 디버깅, 여가용으로만 쓰고 실제 데이터 수집에는 쓰지 마십시오.
%
% 컴퓨터에 그래픽 카드가 두 개 이상 연결되어 활성화된 상태에서는 심각한
% 문제를 겪는 시스템이 있습니다. 이런 시스템은 단일 디스플레이 모드나 한
% 그래픽 카드에서 나오는 멀티 디스플레이 모드에서만 제대로 동작합니다.
%
% Microsoft Windows는 여러 디스플레이에 동시에 제시하면 멀티 디스플레이
% 구성에서 성능이 떨어질 수 있습니다. 다만 정확한 구성에 따라 편차가 매우
% 클 수 있습니다.
%
% MS-Windows에서는 자극 제시 창이 "keyboard focus"를 잃으면 심각한 타이밍
% 문제를 겪습니다. "keyboard focus"를 가진 창은 다른 모든 창 앞에 있는
% 전경 창이며, 제목 표시줄이 음영 대신 강조 표시되고(제목 표시줄이 있다면),
% 모든 키보드 입력(키 누름)을 받는 창입니다. 그래서 Psychtoolbox는 온스크린
% 윈도우에 "keyboard focus"를 자동으로 부여합니다. 그러나 사용자가 마우스로
% 다른 창이나 바탕 화면을 클릭하거나 ALT+TAB, Windows+TAB 같은 키 조합으로
% 창을 전환하면 우리 창이 keyboard focus를 "잃고" 심각한 타이밍 및 성능
% 문제가 생길 수 있습니다. 화면의 어떤 창이든 강조 표시되어 있다면 그 창이
% 우리 창에서 keyboard focus를 *훔친* 것입니다. 이 기이한 keyboard focus
% 문제는 MS-Windows 그래픽 하위 시스템의 불행한 설계 결정(아니라 설계
% 결함)입니다. 저희나 그래픽 카드 제조사가 손쓸 수 있는 일이 아니므로
% 받아들이고 우회하는 수밖에 없습니다. 물론 이 문제는 한 디스플레이에
% 바탕 화면과 GUI가 뜨고 다른 디스플레이에 Psychtoolbox 자극이 뜨는 멀티
% 디스플레이 구성에서 주로 문제가 되니, 가능하면 그런 구성을 피하십시오.
%
% 더 많은 예:
%
% 모든 시스템에서 그래픽 어댑터는 온스크린 윈도우가 전체 화면 창일 때만
% 제대로 시점을 맞춘 buffer swap과 retrace에 동기화된 정확한 시각 자극 시작
% timestamp를 제공할 수 있습니다. 온스크린 윈도우가 화면의 일부만 덮으면
% (즉 Screen('OpenWindow')에 기본 전체 화면 rect가 아닌 'rect' 인자를 줄 때)
% 동기화가 실패합니다. 해결책은 자극 제시에 전체 화면 창만 쓰는 것입니다.
% Windows, Linux, macOS의 그래픽 카드는 한 디스플레이의 retrace에만
% 동기화할 수 있습니다. 단일 디스플레이 구성에서는 그냥 잘 동작합니다.
% 듀얼 디스플레이 구성, 예를 들어 노트북에 외부 비디오 프로젝터나 CRT를
% 연결한 경우에는 드라이버/하드웨어가 엉뚱한 출력 장치에 동기화할 수
% 있습니다. 간단하지만 불편한 해결책은 연구 실행 중에 노트북의 내장 평판
% 패널을 꺼서 하드웨어가 외부 디스플레이에 확실히 동기화되게 하는
% 것입니다. 여러 디스플레이가 같은 내용을 보여주는 "mirror mode" 또는
% "clone mode"는 거의 항상 타이밍과 성능 문제를 일으킵니다.
%
% 5. 그래픽 시스템 과부하: 그래픽 하드웨어에 너무 많은 일을 시키면, 비디오
% 메모리 자원이 떨어지거나 필요한 기능이 없어서 하드웨어가 그리기 작업을
% 처리할 수 없는 상태로 시스템이 들어갈 수 있습니다. 그런 경우 일부 드라이버
% (예: Microsoft Windows나 MacOS-X의 드라이버)가 소프트웨어 렌더링 대체
% 경로를 활성화할 수 있습니다. 그래픽 엔진을 끄고 모든 렌더링을 CPU의 시스템
% 메모리에서 느리게 소프트웨어로 처리한 뒤 최종 이미지를 온스크린
% framebuffer로 복사하는 방식입니다. 시각적으로는 올바른 자극이 나오지만,
% 제시 타이밍은 완전히 엉망이 되고 모니터 refresh에 전혀 동기화되지
% 않습니다. Microsoft Windows에서는 Psychtoolbox가 이 경우를 감지해 Matlab
% 창에 경고를 출력합니다.
%
% 이런 과부하를 일으킬 수 있는 원인으로는, 주어진 화면 해상도에 비해 너무
% 높은 설정으로 anti-aliasing을 켠 채 실행하거나('help AntiAliasing' 참고),
% 그래픽 어댑터에 설치된 비디오 메모리 양에 비해 너무 높은 디스플레이
% 해상도로 실행하는 경우가 있습니다. 다른 경우도 있을 수 있지만 지금까지는
% 저희가 겪어본 적이 없습니다.
%
% 문제 해결: 디스플레이 해상도와 multisampling 수준을 낮추거나, 온보드
% 메모리와 성능이 더 좋은 그래픽 어댑터를 구입하십시오.
%
% 6. 일반 시스템 과부하: Psychtoolbox+Matlab/Octave 세션과 나란히 너무 많은
% 응용 프로그램을 실행하면, 그 프로그램들이 시스템에 상당한 타이밍 jitter를
% 일으켜 Psychtoolbox의 실행과 측정 루프가 비결정적이 되고 쓸 수 없을 정도가
% 될 수 있습니다.
%
% 문제 해결: 연구에 필요 없는 응용 프로그램과 서비스를 모두 종료하고
% 비활성화한 다음 다시 시도하십시오. 흔한 용의자로는 바이러스 스캐너,
% 네트워크나 하드디스크에 접근하는 응용 프로그램, iTunes 같은 프로그램,
% 시스템 소프트웨어 업데이트 등이 있습니다.
%
% 7. 일반 시스템 타이밍을 방해하는 불량 드라이버나 하드웨어: 진단하기
% 어렵습니다. 적어도 MS-Windows에서는 인터넷에서 무료 도구 "dpclat.exe"를
% 내려받을 수 있습니다. 이 도구를 실행하면 시스템 타이밍에 잠재적 문제가
% 있는지 알려주고 해결 방법을 힌트로 제시합니다.
%
% 8. 가상 머신 안에서 실행: 거의 항상 타이밍이 극도로 나빠집니다.
% PsychTweak('PrepareForVirtualmachine') 명령이 대부분의 타이밍 테스트를
% 꺼서 도움이 될 수 있습니다. 물론 데모용으로만 유용하고 실제 데이터 수집에는
% 쓰면 안 됩니다!
%
% 9. 기타: www.psychtoolbox.org Wiki의 FAQ 페이지와 Psychtoolbox 포럼에서
% 다른 문제와 해결책을 찾아보십시오.
%
% 10. 다른 모든 방법이 실패하면 포럼에 도움을 요청하십시오. 다만 포럼에서
% 질문하는 올바른 방법에 관한 안내를 먼저 읽어 주십시오. 이 안내는 Wiki의
% "Forum" 및 "Bugs" 페이지에서 볼 수 있습니다. 안내를 읽지 않아 기본적인
% 내용을 빠뜨려 저희 시간을 허비한다고 판단되면, 도움 요청을 그냥 무시하겠습니다.
% 유료 전문 지원을 추가하려면 "help PsychPaidSupportAndServices"를
% 사용하십시오.
%
%
% 동기화 테스트를 무시하는 방법:
%
% 이상의 설명에도 불구하고, retrace와의 완벽한 동기화나 밀리초 단위로 정확한
% 자극 제시 타이밍은 신경 쓰지 않지만 다른 응용 프로그램을 나란히 실행하는
% 것이 중요하거나, 실험 개발·디버깅 중이거나 발표 중 온라인 데모를 빠르게
% 보여줘야 해서 자극을 빨리 띄우는 것이 중요한 경우가 있을 수 있습니다.
% 이런 상황에서는 스크립트 맨 위, Screen('OpenWindow')를 처음 호출하기 전에
% Screen('Preference','SkipSyncTests', 1); 명령을 추가할 수 있습니다. 그러면
% 최악의 경우 동기화 테스트의 최대 지속 시간이 3초로 줄어들고, 동기화
% 테스트가 완전히 실패하더라도 Psychtoolbox가 스크립트 실행을 계속하도록
% 강제합니다. Psychtoolbox는 여전히 Matlab/Octave 명령 창에 오류 메시지를
% 출력하고, 1초 동안 빨간색 깜박임 경고 표시를 보여서 문제를 계속 상기시킵니다.
% 시각적 경고는 모두 끌 수 있습니다: Screen('Preference','VisualDebugLevel', 0);
% 명령 창으로의 모든 출력도 끌 수 있습니다: Screen('Preference',
% 'SuppressAllWarnings', 1);
%
% 그래픽 시스템은 기본적으로 동작하지만 컴퓨터의 타이밍이 아주 불안정하다면,
% 다음 설정으로 테스트에 사용하는 임계값을 조정할 수 있습니다.
%
% Screen('Preference','SyncTestSettings' [, maxStddev=0.001 secs][, minSamples=50][, maxDeviation=0.1][, maxDuration=5 secs]);
%
% 'maxStddev'는 허용할 수 있는 타이밍 불안정의 정도, 즉 측정한 타이밍 샘플의
% 계산된 평균으로부터의 표준편차를 정합니다. 기본값은 0.001, 즉 1밀리초입니다.
%
% 'minSamples'는 테스트 성공에 필요한 유효 측정값의 최소 개수를 정합니다.
% 기본적으로 유효한 샘플을 최소 50개 요구합니다.
%
% 'maxDeviation'은 측정한 비디오 refresh 간격 지속 시간이 운영체제가 제시하는
% 값(공칭값)에서 벗어날 수 있는 최대 백분율 편차의 허용 임계값을 정합니다.
% 기본값 0.1은 측정값과 기대값 사이에 ±10%의 허용 오차를 두고, 이를 넘으면
% 테스트를 실패 처리합니다.
%
% 'maxDuration'은 한 번의 테스트 실행 최대 지속 시간(초)을 정합니다. 기본값은
% 실행당 5초이며, 필요하면 3회 반복합니다. 정상 동작하는 시스템이라면 1초
% 안에 테스트를 마칩니다.
%
% 경험상 특히 Microsoft Windows는 이런 매개변수를 약간 조정해야 할 수
% 있습니다. 이런 구성 중에는 타이밍이 꽤 불안정한 경우가 있기 때문입니다.
%
%
% 더 많은 테스트 방법:
%
% macOS: OSXCompositorIdiocyTest() 스크립트는 macOS 사용자라면 반드시
% 실행해야 할 "필수" 테스트로, 시스템에 macOS compositor 버그가 없는지
% 확인해 줍니다. 이 테스트가 실패하면 시각 자극 제시 타이밍을 신뢰할 수
% 없다고 봐야 합니다. "Apple silicon" 기반 ARM Mac, 즉 Apple 자체 독점 AGFX
% 그래픽 칩을 쓰는 Apple M1 SoC(M1, M1 Pro, M1 Max, ...)에서 macOS를
% 실행하는 경우, 현재로서는 데스크톱 compositor의 간섭을 막을 알려진 방법이
% 없으므로 시각 자극 제시 타이밍은 현재로선 고칠 수 없이 망가진 것으로 봐야
% 합니다!
%
% MS-Windows에서는 Screen('Preference', 'VisualDebugLevel', 6)을 시도해 볼
% 수 있습니다. 온스크린 윈도우가 데스크톱 합성(desktop composition)의 영향을
% 받아 어떤 올바른 시각 자극 제시 타이밍이든 망가뜨리는 상황이라면, 이
% VisualDebugLevel 값을 설정했을 때 창이 보이지 않게 될 수 있습니다. 즉,
% Octave나 Matlab 명령 창의 상태 출력은 정상 동작을 암시하는데도 창이 전혀
% 보이지 않거나, 데이터 수집 세션 도중에 창이 사라지는 일이 생긴다면,
% DWM 데스크톱 compositor가 활성화되어 간섭하고 있다는 분명한 징후입니다.
% 시각 자극 스크립트를 실행한 뒤 ALT+TAB을 누르거나 다른 응용 프로그램
% 창을 클릭해 보면 이 점을 배울 수 있습니다. Psychtoolbox 온스크린 윈도우가
% 전경 상태를 잃고 DWM이 개입해 간섭하며, 이 진단 설정 때문에 창이 보이지
% 않게 됩니다. 2021년 12월 업데이트: 알 수 없는 이유로 최근 Windows 10/11
% 버전의 모든 드라이버+GPU 구성에서 "DWM 합성 중 창이 보이지 않는" 동작이
% 더 이상 예전처럼 작동하지 않습니다. 따라서 보이지 않는 창은 DWM 합성을
% 뜻하지만, 보이는 창이라고 해서 불행히도 더 이상 DWM 합성이 없다는 것을
% 100% 보장하지는 않습니다.
%
% Linux: Psychtoolbox에는 타이밍 문제를 감지하는 여러 장치가 있으며, 거의
% 항상 Octave나 Matlab 명령 창에 무시하기 어려운 경고 메시지를 띄웁니다.
% 조용한 실패로부터 보호해 주는 가장 앞선 진단 장치를 갖추고 있습니다.
%
% VBLSyncTest() 스크립트는 여러 조건에서 특정 구성의 Psychtoolbox 타이밍을
% 평가할 수 있게 해 줍니다. 조정 가능한 매개변수 여러 개를 제공하고 끝에는
% 그래프를 몇 개 그려 주므로, 사용하려면 'help VBLSyncTest'를 읽는 것 말고는
% 방법이 없습니다.
%
% PerceptualVBLSyncTest() 스크립트는 화면에 깜박이는 자극을 보여주며
% 동기화가 제대로 되는지 시각적으로 평가할 수 있게 해 줍니다. Linux에는
% 테스트와 timestamp 기록에 대한 추가 접근법으로 PerceptualVBLSyncTestFlipInfo()와
% PerceptualVBLSyncTestFlipInfo2()도 있습니다.
%
% FlipTimingWithRTBoxPhotoDiodeTest()는 외부 측정 장비를 이용해 아주 다양한
% 테스트를 할 수 있게 해 줍니다. VRRTest()는 가변 refresh 디스플레이 구성을
% 테스트할 수 있게 해 주며, 주로 Linux에서만 적용됩니다.
%
% 더 읽을거리: 타이밍 문제에 관한 더 자세한 내용은 'help BeampositionQueries'를
% 참고하십시오. 멀티 GPU 머신과 관련된 문제와 주의사항은 'help
% HybridGraphics'를 참고하십시오.
%
%
% Linux 관련 팁:
%
% 1. 다른 운영체제에서와 마찬가지로, 일반(비전체화면) 창, 즉 Psychtoolbox
% 화면(X-Screen이라고도 함)의 데스크톱 전체를 덮지 않는 창이나,
% PsychDebugWindowConfiguration() 명령을 쓴 경우처럼 투명 창에서는 정확한
% 시점의 시각 자극 시작과 자극 시작 timestamp 기록을 신뢰할 수 없습니다.
% 회전된 디스플레이 출력(90, 180, 270도 등)이나 mirror/clone 모드도 다른
% 시스템에서처럼 올바른 타이밍을 막습니다. Psychtoolbox의 PsychImaging 명령과
% Panelfitter(PanelFitterDemo 참고)는 타이밍이 제대로 동작하면서 디스플레이
% 출력을 회전하거나 크기를 조정할 수단을 제공합니다.
%
% 창은 투명하지 않고 테두리/장식이 없으며 전체 화면이어야 하고, X-Window
% 시스템의 X-Screen 하나를 완전히 덮어야 합니다. 멀티 디스플레이 구성에서는
% 창이 연결된 모든 디스플레이를 덮거나, 그래픽 드라이버 제어판 GUI 또는
% /etc/X11/xorg.conf 파일로 디스플레이별 별도 X-Screen을 설정해서 모든 자극
% 디스플레이가 PTB 온스크린 윈도우로 완전히 덮이는 하나(또는 여러 개)의
% X-Screen으로 묶이고, 조작자 GUI 디스플레이 같은 나머지 디스플레이는 다른
% X-Screen으로 묶이도록 해야 합니다. 이런 구성을 가장 쉽게 설정하는 방법은
% XOrgConfCreator() 스크립트를 사용한 뒤 XOrgConfSelector() 스크립트를 쓰는
% 것입니다.
%
% "page flipping"이 사용되지 않는다는 엉뚱한 경고가 나오는 원인 중 하나는
% 데스크톱 GUI가 화면 알림 메시지를 보여주는 경우입니다. 예를 들어 "You
% have new mail!", "New software updates available", "Meeting reminder at XXX
% clock", "Network connection lost" 같은 메시지가 담긴 작은 팝업 상자
% 말입니다. 실험 세션 중에 이런 일이 생기면 팝업이 자극 온스크린 윈도우의
% 일부를 한동안 가리게 되어 자극 제시 타이밍을 일시적으로 해치고, Screen('Flip')
% 한 번마다 그런 경고 메시지를 하나씩 출력합니다. 실험 세션 중에는 알림이나
% 알림 팝업의 원인을 꺼서 이 일을 피하십시오.
%
% 이런 엉뚱한 경고가 나오는 또 다른 원인은 보통 실험 세션 시작 시점의 낮은
% 시스템 메모리입니다. 그러면 그래픽 드라이버가 정밀한 타이밍에 필요하지만
% 메모리를 더 많이 쓰는 최적화된 page-flipping 모드를 쓸 수 없습니다.
% 시스템은 메모리를 확보하려고 시도한 뒤 page-flipping으로 전환하므로, 몇 초
% 실행하면 경고가 결국 사라집니다. 이 현상이 일어났다는 표시는 실험을 다시
% 실행할 때 문제가 사라지거나, 필요 없는 응용 프로그램을 닫아 스크립트
% 시작부터 충분한 빈 메모리가 있으면 문제가 사라진다는 점입니다. 이런 종류의
% 낮은 RAM 문제는 RAM이 많지 않고 Intel 통합 그래픽 칩을 쓰는 머신에서 특히
% 잘 생깁니다. 이런 칩은 충분한 빈 시스템 RAM에 의존하기 때문입니다.
%
% 2. 타이밍 문제의 큰 원인은 3D 데스크톱 compositor입니다. 데스크톱
% compositor를 쓰지 않는 사용자 인터페이스(예: 기본 설정의 GNOME-2 클래식
% 2D 데스크톱, LXDE, XFCE)를 쓰거나, 원하는 데스크톱 compositor를
% "unredirect_fullscreen_windows"로 설정해 Psychtoolbox 전체 화면 창에서는
% compositor를 끄십시오.
%
% 데스크톱 compositor를 어떻게 설정하나요? 최신 Linux 배포판에서는 보통
% 일반적인 사용에 수동 조작이 필요 없습니다.
%
% - Ubuntu의 GUI는 "단일 디스플레이 단일 x-screen" 구성이나, 시각 자극
%   디스플레이가 하나 또는 여러 개의 보조 X-Screen(screen 1, 2, ...)에
%   연결된 멀티 디스플레이 구성에서 별도 설정이 필요 없습니다.
%
% - Compiz compositor를 쓰는 아주 오래된 GUI에서는 다음 명령이 그 설정
%   단계를 대신해 줄 수 있습니다.
%   PsychGPUControl('FullScreenWindowDisablesCompositor', 1);
%   다만 이 명령은 Psychtoolbox 설치 중에 자동으로 실행되므로 보통은 필요
%   없습니다. X-Screen 0에 연결된 디스플레이에 대한 멀티 디스플레이 자극
%   제시는 제대로 동작하지 않을 수 있습니다. 적어도 오래전 Ubuntu 16.04.0
%   LTS에서 테스트했을 때 그랬습니다. Compiz에서 그런 구성을 쓰고 싶은
%   드문 경우라면 Psychtoolbox 포럼에서 그런 레거시 데스크톱 환경의 설정
%   도움을 요청하십시오.
%
% - GNOME-3에서는 특별한 설정이 필요 없습니다.
%
% - KDE 단일 디스플레이 구성에서는 보통 특별한 설정이 필요 없습니다.
%
% - KDE 멀티 디스플레이 구성은 보통 수동 설정이 어느 정도 필요합니다.
%   (K)Ubuntu 14.04 LTS에서 이렇게 하십시오: "KDE System Settings" 열기 ->
%   "Display and Monitor" -> "Compositor" -> "Allow applications to block
%   compositing" -> 확인란 체크 -> "Apply" -> 완료.
%
%   KDE에서 디스플레이 타이밍과 관련해 PTB 경고나 오류가 계속 나오거나
%   그래픽 성능을 최대로 끌어올리고 싶다면, 실험 세션 시작 전과 종료 후에
%   SHIFT + ALT + F12를 눌러 실험 스크립트가 실행되는 동안 compositor를
%   완전히 끄거나, 합성 기능 자체를 완전히 끌 수도 있습니다. "KDE System
%   Settings" -> "Compositor"에서 "Enable compositor on startup" 확인란을
%   해제하면 KDE가 비합성 GUI로 시작합니다. 이 GUI도 여전히 보기 좋고
%   사용하기 편하면서 PTB의 그래픽 및 타이밍 요구에 자원을 더 내줍니다.
%
% NVidia 독점 그래픽 드라이버를 쓴다면, 잦은 동기화 실패나 그 밖의 동기화
% 관련 경고, 또는 PerceptualVBLSyncTest 중 불규칙하고 고르지 않은 깜박임이
% 데스크톱 compositor를 쓰고 있다는 징후입니다. radeon, nouveau, intel 같은
% 무료 오픈소스 그래픽 드라이버를 쓰는 Linux에서는 그런 경우 PTB가
% page-flipped되지 않은 flip에 관한 경고를 출력합니다. NVidia 독점
% 드라이버가 이를 감지할 만큼 최신이면 triple buffering이나 one-buffering에
% 관한 비슷한 경고도 출력합니다.
%
% 3. timestamp 기록 문제의 또 다른 원인은 triple buffering입니다.
%
% Psychtoolbox는 적어도 무료 그래픽 드라이버를 쓰는 경우
% "PsychOSGetSwapCompletionTimestamp"의 오류와 몇 가지 시스템 구성 문제를
% 경고로 알려줍니다.
%
% 2015년 4월 이후의 Psychtoolbox 버전은 NVidia 카드용 nouveau 그래픽
% 드라이버와 Intel 그래픽 칩용 Intel 그래픽 드라이버의 triple buffering을
% 자동으로 처리할 수 있습니다. 적어도 Ubuntu 14.04.2 LTS 이후와 함께
% 제공되는 드라이버에서는 그렇기 때문에, 일반 실험 스크립트에는 특별한
% 설정이 필요 없습니다. 정확한 시각 자극 시작 타이밍과 timestamp 기록은
% 그 오픈소스 그래픽 드라이버의 triple buffering과 완전히 호환됩니다.
%
% Psychtoolbox 시각 자극 제시 타이밍에 triple buffering이 여전히 골칫거리인
% 특이한 구성을 쓰고 있다면, 그래픽 드라이버에서 triple buffering을 끄는
% 방법을 계속 읽어 보십시오.
%
% triple buffering은 xorg.conf의 드라이버별 옵션으로 끌 수 있습니다.
% XOrgConfCreator와 XOrgConfSelector 스크립트로 시스템을 최적 타이밍이나
% 멀티 디스플레이 구성에 맞게 쉽게 설정하십시오. 이 스크립트들이 설정
% 과정을 안내해 줍니다.
%
% 아주 특별한 요구가 있어서 XOrgConfCreator가 해결해 주지 못한다면:
%
% Psychtoolbox의 "PsychHardware/LinuxX11ExampleXorgConfs/" 하위 폴더에는
% 최적의 타이밍, 특수한 멀티 디스플레이 구성, 고색 심도 디스플레이에 맞게
% 그래픽 드라이버를 설정하는 방법을 보여주는 xorg.conf 샘플 파일 모음이
% 있습니다. 가장 간단한 경우에는 그래픽 카드에 맞는 적절한 파일을
% /etc/X11/xorg.conf.d/ 디렉터리에 xorg.conf라는 이름으로 복사하면 됩니다.
% 즉 파일 이름을 xorg.conf로 바꾼 뒤 /etc/X11/xorg.conf.d/에 복사하십시오.
%
% 그런 다음 로그아웃했다가 다시 로그인하면 변경 사항이 적용됩니다.
%
% 더 복잡한 구성에서는 여러 샘플 파일의 코드 조각을 하나의 xorg.conf
% 파일로 합쳐야 할 수 있습니다.
%
% 오픈소스 intel, nouveau, radeon 그래픽 드라이버를 쓰는 Linux에서는
% OMLBasicTest() 스크립트로 몇 가지 정확성 검사를 추가로 할 수 있습니다.
%

% History:
% 17.06.2006 written (MK).
% 09.10.2012 Add Linux-specific section (MK).
% 29.09.2013 Update to current state (MK).
% 05.10.2014 Update to current state (MK).
% 24.12.2014 Update to state where we provide our own ddx'en (MK).
% 12.03.2015 Update to the state where we only provide intel-ddx for XOrg 1.16 (MK).
% 19.04.2015 Update: Intel ddx 2.99.914 and 2.99.917's triple-buffering is
%            now compatible with PTB, no need for Option TripleBuffer off anymore. (MK).
% 09.10.2021 Revamp, making it closer to Ubuntu 20.04-LTS.
% 28.01.2022 Reformat some. Explain triple-buffer jitter indicator, Intel
%            triple-buffer brokeness on Windows, Apple ARM SoC brokeness
%            and unreliable connection DWM - invisible windows on current
%            Windows 10/11. (MK)
