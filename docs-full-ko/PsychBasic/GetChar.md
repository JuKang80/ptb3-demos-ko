# GetChar — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetChar
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetChar — 키보드 문자 입력 대기 및 읽기](../../docs/PsychBasic/GetChar.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[ch, when] = GetChar([getExtendedData], [getRawCode])
```

입력된 문자를 기다렸다가 반환합니다. `GetChar`를 호출하기 전에 이미 문자가 입력되어 있었다면 `GetChar`는 해당 문자를 즉시 반환합니다. `FlushEvents`로 비워진 문자는 모두 `GetChar`에서 무시됩니다. 문자는 첫 번째 반환 인자 `"ch"`로 반환됩니다.

이 함수의 여러 제한 사항과 주의사항, 그리고 대체로 더 나은 대안을 파악하려면 `'help ListenChar'`를 주의 깊게 읽어 보세요. 또한 미국(US) 자판이 아닌 키보드 레이아웃을 사용할 때의 제한 사항, 주의사항 또는 경우에 따라 필요한 추가 설정을 확인하려면 `'help KbEventGet'`의 "international keyboard" 섹션도 함께 읽어 보세요.

주의(CAUTION): 이 도움말 전체를 완전히 읽고 이해하지 않은 채 `GetChar`가 반환하는 키 입력 타임스탬프에 의존하지 마세요. `GetChar`와 `KbCheck`에 대해 직접 타이밍 테스트를 실행하여 타이밍이 충분히 정확한지 확인해야 하며, 시간 측정이 필요한 키 입력에는 가급적 `GetChar` 사용을 피하고 대신 `KbWait`와 `KbCheck`를 사용합니다.

`GetChar`의 주된 목적은 실험 스크립트가 MATLAB 연산, 사운드 출력, 시각 자극 그리기 같은 다른 작업을 수행하는 동안 백그라운드에서 키보드 입력을 안정적으로 수집하는 것입니다. 초기에 `ListenChar`를 한 번 호출해 두면 운영체제가 모든 키보드 입력을 내부 큐(internal queue)에 기록합니다. `GetChar`는 호출될 때마다 이 큐에서 문자를 하나씩 꺼냅니다. 이 큐는 언제든지 `FlushEvents('keyDown')`을 호출하여 비울 수 있습니다.

키 입력에 즉각 반응하여 동작을 트리거하거나, 피험자의 응답을 기다리거나, 키 트리거(예: fMRI 장비)에 동기화하거나, 높은 시간 정밀도가 필요한 경우처럼 현재 키보드 상태를 확인하려면 `GetChar` 대신 `KbCheck`를 사용합니다.

`GetChar`는 모든 플랫폼에서 동작하지만, 단순히 입력된 문자를 반환하는 것 이상의 구체적인 기능은 운영체제의 종류와 버전, 사용 중인 데스크톱 GUI의 유형, MATLAB 또는 Octave 사용 여부, 그리고 MATLAB에서 Java 기반 GUI가 활성화되어 있는지 여부에 따라 달라집니다. 따라서 이식성을 위해서는 문자 코드 이외의 반환 정보는 모두 무시하는 것이 가장 좋습니다. 글자 위에 악센트(accent)를 올리는 등의 조합 문자(composed characters)는 모든 환경에서 항상 동작하지는 않습니다. 일반적으로 Linux 및 macOS에서 Java 기반 데스크톱 GUI를 사용하는 R2025a 이전 버전의 MATLAB에서만 국제 키보드와 조합 문자 처리가 최적으로 동작하며(대신 시간 정밀도는 낮음), MS-Windows, KDE 데스크톱 환경의 Linux, Octave, `-nodesktop` 모드의 MATLAB, 그리고 MATLAB R2025a 이상에서는 `KbQueues` 기반 구현을 사용하므로 타이밍과 유연성은 더 뛰어나지만 현재로서는 국제 키보드와 조합 문자 처리가 상대적으로 떨어집니다.

`"when"`은 구조체(struct)입니다. 과거에는 키 입력 시각, 입력 장치의 `"adb"` 주소, 모든 보조 키(`shift`, `control`, `command`, `option`, `alphaLock`)와 마우스 버튼의 상태를 반환했습니다. `"when.secs"`는 해당 시점의 `GetSecs` 값이 어떠했을지에 대한 추정치입니다. `GetSecs`의 시간 기준(timebase)과 다른 시간 기준에서 유도되는 경우가 있으므로 `GetSecs`가 반환한 시각과 `when.secs`를 직접 비교할 수 없습니다.

`getExtendedData`를 `0`으로 설정하면 모든 확장 타이밍/보조 키 정보를 수집하지 않으며 `"when"`이 비어 있는 상태로 반환됩니다. 이렇게 하면 이 함수 호출 속도가 빨라집니다. 생략하거나 `1`로 설정하면 `"when"` 데이터 구조체가 채워집니다. `getRawCode`를 `1`로 설정하면 `"ch"`가 사용 가능한 문자의 정수 ASCII 코드로 반환됩니다. 생략하거나 `0`으로 설정하면 `"ch"`는 `char` 형식으로 반환됩니다. Linux에서 `"matlab -nojvm"` 모드로 실행하거나 Octave에서 실행할 때는 `"when"`이 비어 있는 상태로 반환됩니다. 그 밖의 다른 운영체제에서 Octave나 `"matlab -nojvm"` 모드로 실행하거나 Windows Vista 이상 버전의 Windows OS에서 실행할 때는 `when`에 유효한 타임스탬프만 포함되고 나머지 모든 필드는 의미 없는 값이 됩니다.

`GetChar`와 `CharAvail`은 문자 지향적(character-oriented)이고 느린 반면, `KbCheck`와 `KbWait`는 키 입력 지향적(keypress-oriented)이고 빠릅니다. `<option>`이나 `<shift>` 같은 메타 키(meta key)만 눌린 경우, 키가 눌렸으므로 `KbCheck`는 참(`true`)을 반환하지만 문자가 생성되지 않았으므로 `CharAvail`은 거짓(`false`)을 반환합니다. `KbCheck`를 참고하세요.

`CharAvail`과 `GetChar`는 원시 키 입력 자체를 읽는 대신 가능하면 시스템 이벤트 큐를 사용하여 생성된 문자를 가져오려고 시도합니다. 사용자가 `"a"`를 누르면 `GetChar`는 `'a'`를 반환하지만, 사용자가 `option-e`를 누른 뒤 `"a"`를 누르면 악센트가 붙은 a(`"?"`)가 선택되며, 사용자가 option 키를 포함해 총 세 번 키를 눌렀더라도 `GetChar`는 이를 단일 문자로 처리합니다.

MATLAB의 Java 구현 내부 처리 오버헤드로 인해 키가 실제로 눌린 시점과 `CharAvail` 또는 `GetChar`가 이를 감지하는 시점 사이에 지연(delay)이 발생할 수 있습니다. `GetChar`는 내부적으로 MATLAB의 Java 구현이 사용하는 시간 기준으로 타임스탬프를 수집하는 반면, 다른 Psychtoolbox 타이밍 함수들(`GetSecs`, `Screen('Flip')`, `KbCheck`, `KbWait` 등)은 고정밀 시스템 타이머가 보고하는 시각을 사용합니다. `GetChar`가 보고하는 `"when.secs"` 시각은 Java 시간 기준에서 Psychtoolbox 시간 기준으로 변환된 값입니다. 대부분 제어하기 어려운 변환 오차 때문에 보고되는 값이 `KbWait`, `KbCheck`, `GetSecs`가 보고하는 값과 수십 밀리초에서 심지어 수백 밀리초까지 어긋날 수 있습니다. 예: Windows XP를 실행하는 고급 Pentium-4 3.2 GHz 시스템에서 40~70밀리초의 오차가 측정되었습니다.

또한 일부 Java 구현은 키보드 입력에 타임스탬프를 정확히 기록하는 데 문제나 버그가 있는 것으로 알려져 있으며, 각 운영체제의 MATLAB 버전마다 번들된 Java 버전이 다르므로 어떤 MATLAB 버전은 `GetChar`의 타이밍이 비교적 신뢰할 만한 반면 다른 버전은 그렇지 않을 수 있습니다.

---> 키 입력의 정밀한 타이밍이 중요하다면 일관된 결과를 위해 `KbCheck`, `KbWait`, `KbQueueXXX` 함수들 또는 `KbEventGet`을 사용하세요!

### Java GUI가 활성화된 R2025a 이전 MATLAB 환경 (macOS 또는 KDE 이외 데스크톱 GUI의 Linux)

**JAVA PATH**: 이러한 시스템에서 MATLAB용 `GetChar` 구현은 Java를 기반으로 합니다. 따라서 Psychtoolbox 하위 폴더 `PsychJava`가 MATLAB의 정적 클래스패스(static classpath)에 추가되어 있어야 합니다. 일반적으로 이는 Psychtoolbox 설치 프로그램이 MATLAB 파일 `"classpath.txt"`를 편집하여 자동으로 처리합니다(파일 위치를 찾으려면 `which('classpath.txt')`를 입력합니다). 설치 프로그램이 파일을 올바르게 편집하지 못한 경우 설치 프로그램의 안내에 따라 이 단계를 수동으로 수행해야 합니다. 자세한 내용은 `'help PsychJavaTrouble'`을 참고하세요.

**KEYSTROKES IN THE BACKGROUND**: `GetChar`를 호출하기 전에 이루어진 키 입력을 감지하려면 앞서 `"ListenChar"`를 호출해 두어야 합니다. `ListenChar`는 키 입력을 `GetChar` 큐로 리디렉션합니다. 스크립트 시작 부분에서 `ListenChar`를 호출하면 백그라운드 키 입력 수집과 관련하여 `GetChar`가 OS 9의 `GetChar`와 동일하게 동작합니다.

**KEYSTROKES IN MATLAB WINDOW**: 기본적으로 모든 키 입력은 MATLAB 창에도 함께 전송되어 콘솔을 지저분하게 만듭니다. `ListenChar(2)`를 호출하여 이를 억제하면 MATLAB 콘솔을 깔끔하게 유지할 수 있습니다. 다만 스크립트가 끝나기 전에 반드시 `ListenChar(1)` 또는 `ListenChar(0)`을 호출해야 합니다. `ListenChar(0)`이나 `ListenChar(1)`로 키보드 입력을 다시 활성화하지 않은 채 MATLAB이 명령 프롬프트로 돌아가면 `CTRL+C` 키 조합을 누르기 전까지 MATLAB에서 키보드가 먹통 상태가 됩니다. 이러한 입력 출력 억제 기능은 현재 `matlab -nojvm` 모드나 MATLAB 대신 GNU/Octave를 사용하는 경우에는 동작하지 않습니다. 또한 MathWorks가 JavaScript 기반 GUI로 전환하면서 해당 GUI에서 키 입력을 안정적으로 억제할 수 있는 알려진 방법이 없기 때문에 MATLAB R2025a의 GUI 모드에서도 더 이상 동작하지 않습니다.

**OTHER "when" RETURN ARGUMENT FIELDS**: 운영체제마다 키 입력에 대해 제공하는 부가 정보가 다르므로 `"when"` 반환 인자의 필드는 운영체제에 따라 차이가 있습니다. `GetChar`는 반환할 값이 없는 필드를 `NaN` 값으로 설정합니다.

---

### 관련 항목 (See also)

`ListenChar`, `CharAvail`, `FlushEvents`, `GetCharTest`, `KbCheck`, `KbWait`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetChar.m`
