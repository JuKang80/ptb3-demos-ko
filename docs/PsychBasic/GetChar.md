# GetChar

- **원문 URL**: https://psychtoolbox.org/docs/GetChar
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `GetChar` 문서 전체 요약·재구성 (호출 시그니처, 인자·반환값, 백그라운드 입력 수집 목적, 타이밍 정밀도 경고 및 대안 함수, 플랫폼·MATLAB 버전별 Java vs `KbQueues` 구현 차이, 문자 지향 vs 키 입력 지향 비교, Java GUI 환경에서의 `PsychJava` 경로·`ListenChar` 사용법 및 `when` 구조체 제약). 단, 입력 대기 타임아웃 지정 가능 여부, `getRawCode = 1`일 때 비-ASCII 문자 반환 형식, `when.secs` 외 실제 구조체 필드명은 원문 미기재(`미확인`).

## 개요

`GetChar`는 키보드로 입력된 문자를 기다렸다가 첫 번째 반환 인자 `ch`로 돌려주는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/GetChar.m`)

```matlab
[ch, when] = GetChar([getExtendedData], [getRawCode])
```

- 호출 이전에 이미 입력되어 큐에 쌓인 문자가 있다면 기다리지 않고 즉시 반환합니다.
- `FlushEvents`로 비워진 문자는 모두 무시합니다.
- 이 함수의 다양한 제약·주의점과 더 나은 대안을 이해하려면 `help ListenChar`를 반드시 확인해야 하며, 비-US 키보드 레이아웃 사용 시 필요한 추가 설정이나 제약은 `help KbEventGet`의 `"international keyboard"` 섹션을 참고해야 합니다.

## 주요 목적 및 타이밍 경고

> **주의 (CAUTION)**: 이 도움말 전체를 읽고 이해하기 전에는 `GetChar`가 반환하는 키 입력 타임스탬프에 의존하지 마세요. 정밀한 키 입력 시각이 필요하면 직접 `GetChar`와 `KbCheck`의 타이밍 테스트를 수행하고, 가능하면 `GetChar` 대신 `KbWait`·`KbCheck`·`KbQueueXXX` 계열·`KbEventGet`을 사용해야 합니다.

- **백그라운드 수집 용도**: MATLAB 연산, 사운드 출력, 시각 자극 그리기 등 다른 작업을 수행하는 동안 백그라운드에서 키보드 입력을 안정적으로 수집하는 것이 주된 목적입니다. 초기에 `ListenChar`를 호출해 두면 OS가 모든 키보드 입력을 내부 큐에 기록하고, `GetChar`는 호출될 때마다 큐에서 문자를 하나씩 꺼냅니다. 큐는 `FlushEvents('keyDown')`으로 언제든 비울 수 있습니다.
- **대안 함수 사용 권장**: 현재 키보드 상태 확인, 키 입력에 대한 즉각적 동작 트리거, 피험자 반응 대기, fMRI 등 키 트리거 동기화, 높은 시간 정밀도가 필요한 경우에는 `GetChar` 대신 `KbCheck`를 사용합니다.
  - **[역주]** 원문의 `"waiting for a subjects response, synchronizing to keytriggers"`에서 소유격 아포스트로피(`subject's`)와 띄어쓰기(`key triggers`)가 누락되었습니다.

## 인자 및 반환값

| 항목 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `getExtendedData` | 입력 (선택) | `1` (생략 시) | `0`으로 설정하면 확장 타이밍·수정자 키 정보를 수집하지 않고 `when`을 빈 값으로 반환해 호출 속도를 높임. 생략하거나 `1`이면 `when` 구조체를 채움 |
| `getRawCode` | 입력 (선택) | `0` (생략 시) | `1`로 설정하면 `ch`를 정수 ASCII 코드로 반환. 생략하거나 `0`이면 `char` 형식으로 반환 |
| `ch` | 출력 | — | 입력된 문자(`char` 또는 정수 ASCII 코드) |
| `when` | 출력 | — | 키 입력 부가 정보 구조체 (환경에 따라 빈 값이거나 일부 필드만 유효) |

### `when` 구조체 세부 사항 및 플랫폼별 제약

- `when`은 (과거 구현 기준으로) 키 입력 시각, 입력 장치의 `"adb"` 주소, 모든 수정자 키(`shift`, `control`, `command`, `option`, `alphaLock`) 및 마우스 버튼 상태를 담는 구조체입니다.
- `when.secs`는 `GetSecs` 기준 시각의 추정치입니다. 원문 그대로 `GetSecs`와 다른 타임베이스(timebase)에서 유도되는 경우가 있어(`"derived sometime from a timebase different from the timebase of GetSecs"`), `GetSecs`가 반환한 시각과 `when.secs`를 직접 비교할 수 없습니다.
  - **[역주]** 원문에 `"an estimate, of what"`의 불필요한 쉼표와 `"sometime"`(`sometimes`의 오타로 보임)이 포함되어 있습니다.
- **환경별 반환 차이**:
  - Linux의 `matlab -nojvm` 모드 또는 Octave에서는 `when`이 빈 값(empty)으로 반환됩니다.
  - 그 외 운영체제의 Octave·`matlab -nojvm` 모드, 그리고 Windows Vista 이상 버전에서는 `when`에 유효한 타임스탬프만 담기고 나머지 필드는 무의미합니다.
  - 운영체제마다 제공하는 부가 정보가 다르므로 `when`의 반환 필드 구성도 OS별로 다르며, 값을 반환하지 않는 필드는 원문 표기 `'Nan'`으로 설정됩니다.
  - **[역주]** 원문의 `"the underlying operating systems provides about keystrokes, “when’ return argument fields differs"`에는 복수 주어·단수 동사 불일치(`systems provides`, `fields differs`)와 여는 큰따옴표(`“`)/닫는 작은따옴표(`’`) 혼용 오류가 있습니다. 또한 MATLAB의 표준 결측 부동소수점 상수 표기는 `'Nan'`이 아니라 `NaN`입니다.

## 플랫폼·MATLAB 버전별 구현 방식 차이

`GetChar`는 모든 플랫폼에서 동작하지만, 단순 문자 코드를 제외한 세부 기능은 OS 종류·버전, 데스크톱 GUI, MATLAB/Octave 여부, MATLAB Java GUI 활성 여부에 따라 달라집니다. 따라서 이식성을 위해서는 문자 코드 외 반환 정보를 무시하는 것이 가장 안전합니다.

- **Java 기반 데스크톱 GUI (R2025a 미만 MATLAB + Linux 비-KDE 데스크톱 또는 macOS)**: 국제 키보드 및 조합 문자(예: 글자 위 악센트) 처리가 최적이지만, 타이밍 정밀도가 떨어집니다.
- **`KbQueues` 기반 구현 (MS-Windows 전체, KDE 데스크톱 Linux, Octave, `-nodesktop` 모드 MATLAB, MATLAB R2025a 이상)**: 타이밍 정밀도와 유연성이 더 우수하지만, 현재 시점에서 국제 키보드와 조합 문자 처리는 열위입니다.

## 문자 지향 vs 키 입력 지향 및 Java 타이밍 한계

- **문자 지향(Character-oriented) vs 키 입력 지향(Keypress-oriented)**:
  - `GetChar`와 `CharAvail`은 문자 지향이며 느린 반면, `KbCheck`와 `KbWait`는 키 입력 지향이며 빠릅니다.
  - `<option>`이나 `<shift>` 같은 메타 키만 누르면 `KbCheck`는 `true`를 반환하지만, 문자가 생성되지 않으므로 `CharAvail`은 `false`를 반환합니다.
  - 가능할 경우 시스템 이벤트 큐에서 원시 키 입력 자체가 아니라 최종 생성된 문자를 가져옵니다. 예를 들어 `"a"`를 누르면 `'a'`를 반환하고, `option-e`에 이어 `"a"`를 누르면 총 3번의 키 입력이 발생했더라도 악센트가 붙은 단일 문자로 처리합니다(원문 표기 `"?"`).
  - **[역주]** 원문에서 악센트가 붙은 `a` 예시 문자가 인코딩 손상으로 `"?"`로 깨져 출력되고 있습니다.
- **Java 타임베이스 변환 오차**:
  - MATLAB Java 구현의 내부 처리 오버헤드로 인해 키 입력 시점과 `CharAvail`/`GetChar`의 감지 시점 사이에 지연이 생길 수 있습니다.
  - `GetChar`는 내부적으로 MATLAB Java 구현의 타임베이스를 사용하는 반면, 다른 Psychtoolbox 타이밍 함수(`GetSecs`, `Screen('Flip')`, `KbCheck`, `KbWait` 등)는 고정밀 시스템 타이머를 사용합니다.
  - Java 타임베이스를 Psychtoolbox 타임베이스로 변환할 때 제어하기 어려운 오차가 발생해 `when.secs`가 `KbWait`·`KbCheck`·`GetSecs` 결과와 수십~수백 밀리초까지 어긋날 수 있습니다(원문 예시: Windows-XP Pentium-4 3.2 Ghz 시스템에서 `40~70 ms` 오차 측정).
  - 일부 Java 구현에는 키 입력 타임스탬프 버그가 존재하며, MATLAB 버전·OS마다 번들된 Java 버전이 달라 버전별로 타이밍 신뢰도가 다릅니다.
  - **[역주]** 원문 HTML에 중대한 렌더링 오류가 있습니다: (1) `other Psychtoolbox timing functions (GetSecs, Screen('Flip'), KbCheck, KbWait, ...)` 부분이 잘못된 자동 링크 파싱으로 `<a href="(GetSecs), [Screen](Screen)('[Flip](Flip)'), [KbCheck](KbCheck), [KbWait](KbWait), ...">(GetSecs</a>` 형태로 깨져 화면에 `(GetSecs`만 표시되고 닫는 괄호와 나머지 함수들이 숨겨져 있습니다. (2) `Matlabs`, `Psychtoolboxs`, `GetChars`에 소유격 아포스트로피가 빠져 있고 `GetChars`가 존재하지 않는 문서 링크로 걸려 있습니다. (3) `3.2 Ghz`의 표준 단위 표기는 `3.2 GHz`입니다.

## macOS 및 비-KDE Linux (MATLAB R2025a 미만, Java GUI) 전용 설정

1. **JAVA PATH**: 이 환경의 `GetChar`는 Java 기반이므로 Psychtoolbox 하위 폴더 `PsychJava`가 MATLAB 정적 classpath(`classpath.txt`, 위치 확인: `which('classpath.txt')`)에 등록되어야 합니다. 보통 설치기가 자동 편집하며, 실패 시 수동으로 추가해야 합니다(`help PsychJavaTrouble` 참고).
   - **[역주]** 원문의 `"more infos"`는 불가산 명사 `information`의 구어적 오용으로 `more info`가 표준입니다.
2. **백그라운드 키 입력 수집**: `GetChar` 호출 이전에 눌린 키를 감지하려면 미리 `ListenChar`를 호출해 키 입력이 `GetChar` 큐로 전달되도록 해야 합니다. 스크립트 시작 시 `ListenChar`를 호출하면 백그라운드 수집 측면에서 OS 9 `GetChar`와 동일하게 동작합니다.
3. **MATLAB 창 출력 억제**: 기본적으로 모든 키 입력이 MATLAB 명령창에도 전달되어 화면을 어지럽힙니다. `ListenChar(2)`로 출력을 억제할 수 있으나, 스크립트 종료 전 반드시 `ListenChar(1)` 또는 `ListenChar(0)`으로 입력을 복구해야 합니다. 복구 없이 명령 프롬프트로 돌아가면 `CTRL+C`를 누를 때까지 MATLAB 키보드가 응답하지 않습니다.
   - 이 출력 억제 기능은 `matlab -nojvm` 모드, GNU/Octave, 그리고 MathWorks가 JavaScript 기반 GUI로 전환한 **MATLAB R2025a GUI 모드**에서는 동작하지 않습니다.
   - **[역주]** 원문에서 기업명이 `"Mathworks"`로 표기되어 있으며(공식 표기 `MathWorks`), `"JavaScript"`에 불필요한 내부 문서 링크가 걸려 있습니다.

## 원문 미확인 사항

- `GetChar` 호출 시 최대 대기 시간(timeout)을 지정하는 방법 유무: `미확인`
- `getRawCode = 1` 설정 시 ASCII 범위를 벗어나는 유니코드·다국어 문자의 반환 형식: `미확인`
- `when` 구조체에서 `when.secs`를 제외한 나머지 필드들의 정확한 MATLAB 필드명: `미확인`

## 관련 함수

- `ListenChar`, `CharAvail`, `FlushEvents`, `GetCharTest`, `KbCheck`, `KbWait`
