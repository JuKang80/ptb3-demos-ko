# KbCheck — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbCheck
> 확인 날짜: 2026-12-26
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (MIT/GPL 원저작자 귀속)
> 실기 검증: 미검증 (문서 번역 기준)
> 요약본: [KbCheck — 지금 눌린 키 상태 확인하기](../../docs/PsychBasic/KbCheck.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[keyIsDown, secs, keyCode, deltaSecs] = KbCheck([deviceNumber])
```

키보드 상태(`keyIsDown`), 상태 확인 시각(`secs`), 그리고 키보드 스캔 코드(`keyCode`)를 반환합니다.

- `keyIsDown`: `<shift>`, `<control>`, `<caps lock>` 같은 수정 키(modifiers)를 포함하여 어떤 키든 눌려 있으면 `1`, 그렇지 않으면 `0`입니다.
- `secs`: `GetSecs`가 반환하는 기준의 키 입력 시각입니다.
- `keyCode`: 256개 원소의 논리(logical) 배열입니다. 이 논리 배열 내의 각 비트는 키보드 키 하나를 나타냅니다. 키가 눌려 있으면 해당 비트가 설정되고(`1`), 그렇지 않으면 지워집니다(`0`). `keyCode`를 키 번호 벡터로 변환하려면 `FIND(keyCode)`를 사용하십시오. 특정 키의 `keyNumber`를 찾으려면 `KbName` 또는 `KbDemo`를 사용하십시오.
- `deltaSecs`: 이번 `KbCheck` 조회와 가장 최근의 이전 조회(있는 경우) 사이의 시간(초 단위)입니다. 이 값은 반응시간(reaction time) 측정 등에서 일종의 신뢰 구간(confidence interval) 역할을 합니다. `KbCheck`가 참가자에 의해 키가 눌렸다는 정보를 반환했다면, 참가자는 시각 `'secs'`에서의 이번 `KbCheck` 호출과 가장 최근의 이전 호출 사이 어느 시점에든 키를 눌렀을 수 있습니다. 따라서 `'deltaSecs'`는 키 누름이 일어났을 수 있는 구간 `[secs - deltaSecs; secs]`를 알려 줍니다. 실용적인 관점에서 이는 "측정된" 반응시간(RT)이 가장 최근 두 키보드 확인 사이의 간격인 `'deltaSecs'`초보다 더 정확할 수 없음을 의미합니다. 그러나 일반 컴퓨터 키보드는 최대 50밀리초(50 msecs)의 추가 지연과 타이밍 불확실성을 유발할 수 있으므로 실제 불확실성은 `'deltaSecs'`보다 더 클 수 있다는 점에 유의하십시오. `'deltaSecs'`는 단지 하한(lower bound)일 뿐입니다!

> [역주] 원문에 문장 시작이 소문자인 `"for practical purpose"`(`For practical purposes`) 및 복수형에 아포스트로피를 쓴 `"RT's"`(`RTs`) 표기가 있습니다.

`KbCheck`와 `KbWait`는 `<caps lock>`, `<shift>`, `<command>`, `<control>`, `<option>` 같은 메타 키(meta keys)를 포함하여 지금 어떤 키든 눌려 있는지 판별합니다. 보고되지 않는 유일한 키는 컴퓨터 전원을 켜는 데 사용하는 시작 키(삼각형 기호)입니다.

일부 노트북(Laptop) 사용자는 "고착 키(stuck keys)" 문제를 겪었습니다. 일부 키가 항상 "눌림(down)" 상태로 보고되어 `KbWait`가 즉시 반환되고 `KbCheck`가 항상 `keyIsDown == 1`을 보고하는 현상입니다. 이는 종종 특수 기능 키 때문입니다. 이러한 키나 시스템 기능에는 제조사 고유 키 코드가 할당되어 있는데, 예를 들어 노트북 덮개(lid)의 상태(열림/닫힘)가 어떤 특수 키 코드로 보고될 수 있습니다. 노트북 덮개가 열려 있을 때마다 이 키가 눌린 것으로 보고됩니다. `KbCheck`와 `KbWait`가 무시할 키 코드 목록을 전달함으로써 이 문제를 우회할 수 있습니다. 방법에 대해서는 `"help DisableKeysForKbCheck"`를 참고하십시오.

참가자가 누른 키들은 종종 MATLAB 명령 창에도 나타나 불필요한 문자 쓰레기로 창을 어지럽힙니다. MATLAB으로의 키보드 입력을 비활성화하면 이런 일이 일어나지 않도록 막을 수 있습니다. 스크립트 시작 부분에 `ListenChar(2);` 명령을, 스크립트 끝부분에 `ListenChar(0);` 명령을 추가하여 MATLAB으로의 키 입력 전달을 비활성화/활성화하십시오. 스크립트가 중단되어 키보드가 먹통이 된 경우 `CTRL+C`를 눌러 키보드 입력을 다시 활성화하십시오 — 이는 `ListenChar(0)`과 같습니다. 자세한 정보는 `'help ListenChar'`를 참고하십시오.

`GetChar`와 `CharAvail`은 문자 지향적(character-oriented)이며 느린 반면, `KbCheck`와 `KbWait`는 키 누름 지향적(keypress-oriented)이며 빠릅니다. 메타 키만 눌린 경우, 키가 눌렸으므로 `KbCheck`는 참(`true`)을 반환하지만 문자가 생성되지 않았으므로 `CharAvail`은 거짓(`false`)을 반환합니다. `GetChar`를 참고하십시오.

`KbCheck`와 `KbWait`는 MEX 파일이므로 처음 호출될 때 로드하는 데 시간이 걸립니다. 그 이후에는 (예: 디렉터리를 변경하거나 `CLEAR MEX`를 호출하여) 플러시하기 전까지 로드된 상태로 유지됩니다.

`KbCheck`는 USB 장치의 휴먼 인터페이스 장치(Human Interface Device, HID) 클래스로부터 데이터를 읽기 위한 범용 함수인 `PsychHID` 함수를 사용합니다.

`KbCheck`는 기본적으로 운영체제 의존적 휴리스틱(heuristic)으로 선택된 키보드 장치를 검사하며, 이는 보통 합리적인 선택을 합니다. 키보드 입력 장치를 더 잘 제어하기 위해, 컴퓨터에 여러 키보드가 연결되어 있다면 `'deviceNumber'`를 전달하여 다른 키보드를 검사할 수 있습니다.

`'deviceNumber'`: `'deviceNumber'`가 `-1`이면 `KbCheck`는 모든 키보드 장치를 조회하여 그 "병합된 상태(merged state)"를 반환합니다. `'keyCode'` 벡터는 모든 키보드의 모든 키 상태를 나타내며, 어떤 키보드에서든 최소 하나의 키가 눌려 있으면 `'keyIsDown'` 플래그가 `1`이 됩니다. `'deviceNumber'`가 `-2`이면 `KbCheck`는 모든 키패드(keypad) 장치(있는 경우)를 조회하여 그 "병합된 상태"를 반환하며, `'deviceNumber'`가 `-3`이면 모든 키보드와 키패드 장치를 조회하여 그 "병합된 상태"를 반환합니다. `'deviceNumber'`가 `0`보다 크면 해당 `'deviceNumber'`에 대응하는 지정된 HID 키보드 장치만 조회합니다. `GetKeyboardIndices()` 함수를 사용하면 연결된 모든 키보드 또는 특정 기준에 맞는 키보드의 장치 번호를 조회할 수 있으며, `GetKeypadIndices()` 함수는 키패드에 대해 같은 기능을 제공합니다.

Microsoft Windows에서는 `KbCheck`가 서로 다른 키보드 장치를 구분해 지정할 수 없으므로, `'deviceNumber'`에 의한 선택은 실제로 Linux와 macOS에서만 동작합니다.

시간을 절약하기 위해 `PsychHID`와 `KbCheck`는 장치를 열거하고 키보드 수를 한 번만 센 뒤 그 결과를 캐시합니다. 실행 중인 실험 세션 도중에 키보드를 추가하거나 제거하면 이 캐시를 플러시해야 합니다. 그렇지 않으면 새 키보드가 인식되지 않거나, 존재하지 않는 키보드에 접근하려다 `KbCheck`가 치명적 오류를 발생시킬 수 있습니다.

> [역주] 원문에 `"Otherwise the new keyboard won't noticed"`로 `"be"`가 누락되어 있습니다(`won't be noticed`).

그러나 일반적으로 다른 여러 Psychtoolbox 함수들도 장치와 장치 설정을 캐시할 수 있으며 이러한 예기치 않은 하드웨어 구성 변경에 혼란을 겪을 수 있으므로, 실행 중인 세션 도중에 장치를 추가하거나 제거하도록 허용하는 것은 상당히 좋지 않은 생각입니다.

```matlab
clear PsychHID; % 장치를 새로 열거하도록 강제합니다.
clear KbCheck; % 키보드 장치의 영구 캐시를 지웁니다.
```

소소한 보너스로, `KbCheck`는 키나 버튼이 있는 다른 HID 휴먼 입력 장치들도 마치 키보드인 것처럼 조회할 수 있습니다. 마우스의 `deviceIndex`를 전달하면(`GetMouseIndices`가 이를 제공합니다), 마우스 버튼 상태를 키보드 상태로 보고합니다.

> [역주] 원문 웹 페이지에서 링크 변환 오류로 `"deviceIndex of a mouse (GetMouseIndices) will provide with them"`처럼 괄호와 `"you"`가 어긋나 있습니다(원래 의미: `(GetMouseIndices will provide you with them)`).

조이스틱(Joysticks), 게임패드(Gamepads) 및 기타 입력 컨트롤러에서도 유사한 동작이 보통 작동합니다. 다만 MS-Windows에서는 `KbCheck`가 여러 마우스를 개별적으로 구분/지정할 수 없습니다. 이는 Linux와 macOS에서만 동작합니다.

---

### 관련 항목 (See also)

`FlushEvents`, `KbName`, `KbDemo`, `KbWait`, `GetChar`, `CharAvail`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbCheck.m`
