# ListenChar — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ListenChar
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ListenChar — 문자 입력 듣기 켜고 끄기](../../docs/PsychBasic/ListenChar.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
function ListenChar([listenFlag])
```

Psychtoolbox 함수 `"GetChar"`에 키보드 입력 듣기(listening)를 시작하거나 중지하도록 지시합니다. 인자를 전달하지 않으면 `ListenChar`는 기본적으로 듣기를 활성화합니다. `0`을 전달하면 문자 듣기를 끄고 수집된 문자를 보관하는 버퍼를 초기화합니다. `1`을 전달하거나 아무 값도 전달하지 않으면 듣기를 활성화합니다. `2`를 전달하면 듣기를 활성화하고, 이에 더해 키 입력이 MATLAB이나 Octave 창으로 출력되는 것을 억제합니다. 이 모드는 주의해서 사용해야 합니다. 스크립트가 오류로 중단되면 사용자가 `CTRL+C`를 눌러 키보드 입력을 다시 활성화하기 전까지 MATLAB이나 Octave의 키보드가 먹통 상태에 놓일 수 있습니다. MS-Windows의 `-nojvm` 모드 MATLAB에서는 `'listenFlag'` 값 `2`가 조용히 무시됩니다.

`listenFlag`로 `-1`을 전달하면 키 입력이 MATLAB이나 Octave 명령창으로 들어가는 것만 억제하고, `CharAvail`이나 `GetChar`에서 사용할 문자는 수집하지 않습니다. 이를 통해 키보드 큐(keyboard queue)로 문자와 키 입력을 받는 동시에 `ListenChar`로 문자 출력 억제를 병행할 수 있습니다. `listenFlag` `-1`로 억제를 켠 경우 MATLAB과 Octave로의 키 입력을 다시 활성화하는 방법은 `listenFlag` `0`으로 호출하는 것뿐입니다. `listenFlag` `-1`을 사용해도 키보드 큐가 차단되지 않으므로, 키보드 입력을 받고 싶다면 입력에는 키보드 큐(`KbEventAvail`, `KbEventGet`, `KbEventFlush` 참고)를 사용하고, MATLAB/Octave 명령창이나 콘솔로의 문자 출력을 억제하는 데는 `ListenChar(-1)`과 `ListenChar(0)`을 사용하는 편이 더 나은 방법일 수 있습니다.

`GetChar`, `CharAvail` 또는 `FlushEvents`를 호출하면 듣기가 자동으로 켜지므로, 듣기를 켜기 위해 이 함수가 반드시 필요한 것은 아닙니다. 하지만 듣기를 비활성화하거나 MATLAB으로의 키보드 입력 억제 모드와 비억제 모드 사이를 전환하는 유일한 방법입니다.

`ListenChar`, `CharAvail`, `GetChar` 명령은 사용 중인 운영체제, Java 기반 GUI 유무에 따른 MATLAB 환경 또는 Octave 사용 여부, `Screen()` 온스크린 창이 열려 있는지 여부, `KbQueueXXX` 함수를 병행 사용하는지 여부에 따라 다양한 제약과 한계가 따른다는 점에 유의합니다. 따라서 아주 단순한 용도가 아니라면 이 함수들을 사용하는 것이 번거로울 수 있습니다. 단순히 키보드 입력만 필요하다면 `KbCheck`, `KbWait`, `KbStrokeWait`/`KbPressWait`/`KbReleaseWait`를 사용하는 편이 종종 더 간단합니다. 백그라운드 키 입력 수집에는 `KbQueueCheck`, `KbQueueWait`, `KbTriggerWait` 같은 `KbQueue` 함수들이 더 적합합니다. `KbEventAvail`과 `KbEventGet`을 사용하는 것이 `GetChar` 계열보다 더 편리하고 유연하며 제약과 함정도 적은 경우가 많습니다.

### 주요 제약 및 주의사항 (Some of the restrictions and caveats)

1. R2025a 이전 MATLAB 버전에서 Java 기반 GUI를 활성화한 경우, Linux(단, KDE 외의 데스크톱 GUI에서만)와 macOS에서 매우 잘 동작합니다.
2. Microsoft Windows에서 Java GUI가 있는 구버전 MATLAB과 함께 사용할 때는 어떤 `KbQueue` 함수도 동시에 사용할 수 없습니다. 즉, `ListenChar`, `ListenChar(1)`, `ListenChar(2)`, `FlushEvents`, `CharAvail` 또는 `GetChar`를 한 번이라도 호출한 이후에는 `KbQueueCreate`/`Start`/`Stop`/`Check`/`Wait`는 물론 `KbWaitTrigger`, `KbEventFlush`, `KbEventAvail`, `KbEventGet`도 사용할 수 없습니다. 이러한 함수를 사용하려면 먼저 `ListenChar(0)`을 호출한 뒤 `KbQueueCreate`를 호출해야 합니다. 반대로 `KbQueueCreate`를 호출한 이후에는 `CharAvail`, `FlushEvents`, `GetChar`가 제대로 동작하지 않으며 `ListenChar`도 제한될 수 있습니다. 이들을 다시 사용하려면 먼저 `KbQueueRelease`를 호출해야 합니다. 단, 마우스나 조이스틱 등 다른 장치의 사용은 `GetChar` 계열 사용 중에도 금지되지 않습니다.
3. GUI 없는 `"matlab -nojvm"` 또는 `"matlab -nodesktop"` 모드로 MATLAB을 사용하거나, R2025a 이후 버전의 MATLAB을 사용하거나, MATLAB 대신 GNU/Octave를 사용하는 경우에도 2번과 동일한 제약이 적용되어 기본 키보드의 `KbQueue`를 병행 사용할 수 없습니다. 다른 입력 장치에 대해서는 `KbQueue`를 사용할 수 있으며, Linux와 macOS에서는 기본 키보드가 아닌 다른 키보드에 대해서도 사용할 수 있습니다.

기본 키보드에서 `KbQueue`와 병행 동작하는 유일한 기능은 `ListenChar(2)` 동안 키 입력 문자가 MATLAB이나 Octave 창으로 흘러 들어가는 것을 억제하는 기능뿐입니다(적어도 Linux와 macOS에서 R2025a 이전 MATLAB 버전과 Java 기반 GUI를 사용하는 경우). Windows의 `"matlab -nojvm"` 모드에서는 이 출력 유입을 전혀 막을 수 없습니다. 그러나 `ListenChar(2)` 모드로 전환했을 때, 병행 사용 중인 키보드 큐에서 `KbQueueStart`가 호출되지 않은 상태(즉, 중지된 상태)라면 Linux에서는 `CTRL+C`를 눌러 빠져나올 수 없습니다. macOS에서는 키보드 큐가 중지된 상태일 때 `CTRL+C`도, 폭주한 스크립트 중지도 모두 동작하지 않습니다.

4. Linux에서는 예외적으로 3번 상황에서도 특정 조건하에(예: `ListenChar(2)`를 사용하지 않고 MATLAB/Octave가 대화형 모드가 아닌 경우) 일부 `GetChar`, `CharAvail` 기능이 여전히 동작할 수 있습니다.

또한 `GetChar`는 1번 경우에만 연결된 여러 키보드로부터 키 입력을 수집할 수 있습니다. 그 밖의 모든 경우에는 기본 키보드 장치에 대해서만 키 입력을 수집하거나 `CTRL+C` 누름에 반응할 수 있으며, 다른 연결된 키보드는 무시합니다.

2번과 3번 경우의 또 다른 제약은 비미국(non-US) 배열의 국제 키보드와 비ASCII/Latin-1 문자에 특별한 처리가 필요할 수 있으며, Octave에서는 이러한 문자를 처리하는 데 일부 문제가 있을 수 있다는 점입니다. 자세한 설명은 `"help KbEventGet"`을 참고합니다.

요약하자면, `GetChar` 계열과 최신 `KbQueue` 함수를 혼용하는 것은 일반적으로 권장되지 않으며, 불가피하게 혼용해야 한다면 앞서 언급한 모든 제약을 피하기 위해 각별한 주의를 기울여야 합니다. 또한 `KbQueue` 함수들은 보통 타이밍 정밀도가 더 높으며, 적어도 Linux와 macOS에서는 여러 키보드를 각각 유연하게 제어할 수 있습니다.

더 자세한 설명은 `"GetChar"`의 도움말을 참고합니다.

---

### 관련 항목 (See also)

`GetChar`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/ListenChar.m`
