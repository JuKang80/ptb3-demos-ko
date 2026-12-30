# KbWait — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbWait
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbWait — 키가 눌릴 때까지 기다리기](../../docs/PsychBasic/KbWait.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[secs, keyCode, deltaSecs] = KbWait([deviceNumber][, forWhat=0][, untilTime=inf])
```

임의의 키가 눌릴 때까지 기다리고, 선택적으로 시각(초 단위)과 `KbCheck`와 동일한 형식의 키보드 상태 `keyCode` 벡터를 반환합니다. 또한 아래 설명과 같이 모든 키가 떼어질 때까지 기다리거나 단일 키 입력(keystroke)을 기다릴 수도 있습니다.

선택적 매개변수 `'untilTime'`을 지정하면, `KbWait`는 키보드에서 이벤트가 발생했는지 여부와 관계없이 지정한 시각까지만 기다린 뒤 반환합니다.

주의(CAUTION): `KbWait`는 키보드를 주기적으로 확인합니다. 확인에 실패할 때마다(즉, 키보드 상태에 변화가 없을 때) 다음 확인 전까지 5밀리초(5 msecs) 동안 대기합니다. 이는 시스템 부하를 줄이기 위한 조치이며 꼭 필요한 동작입니다. 그러나 반응 시간(reaction time)을 측정하려는 경우에는 모든 측정값에 최대 5밀리초의 추가 불확실성이 더해지므로 분명히 원하는 동작이 아닙니다.

`KbWait`가 항상 즉시 반환되는 문제가 있다면 "고착된 키(stuck keys)" 때문일 수 있습니다. 이 문제를 우회하는 방법은 `"help DisableKeysForKbCheck"`를 참고합니다. `"help RestrictKeysForKbCheck"`도 함께 참고합니다.

`GetChar`와 `CharAvail`은 문자 지향(character oriented)이며 느린 반면, `KbCheck`와 `KbWait`는 키 눌림 지향(keypress oriented)이며 빠릅니다.

MATLAB 명령줄에서 `KbWait` 사용하기: 프롬프트에 `"KbWait"`를 입력하고 실행을 위해 Enter/Return 키를 누르면, `KbWait`가 그 Enter/Return 키 눌림을 감지해 즉시 반환해 버립니다. 명령줄에서 `KbWait`를 테스트하고 싶다면 다음과 같이 시도합니다.

```matlab
WaitSecs(0.2); KbWait
```

선택적 두 번째 인자 `'forWhat'`을 `1`로 설정하면 `KbWait`가 키 눌림 대신 키 뗌(releasing)을 기다리게 할 수도 있습니다.

단일 키 입력을 기다리려면 `'forWhat'` 값을 `2`로 설정합니다. 그러면 `KbWait`는 먼저 모든 키가 떼어질 때까지 기다린 뒤 첫 번째 키 눌림을 기다렸다가 반환합니다. 위 예시는 다음과 같이 구현할 수 있습니다.

```matlab
KbWait([], 2);
```

`'forWhat'`을 `3`으로 설정하면 키를 누른 뒤 다시 뗄 때까지 기다립니다. 즉, `waitForAllKeysReleased -> waitForKeypress -> waitForAllKeysReleased -> 키 눌림의 [secs, keyCode] 반환` 순서로 동작합니다.

### OSX 및 Linux (OSX and Linux)

`KbWait`는 USB 장치의 HID(Human Interface Device) 클래스를 읽기 위한 범용 함수인 `PsychHID`를 사용합니다.

`KbWait`는 기본적으로 운영체제별 휴리스틱(heuristic)으로 선택된 키보드 장치를 검사하며, 대개 합리적인 장치를 선택합니다. 컴퓨터에 여러 대의 키보드가 연결되어 있는 경우 키보드 입력 장치를 더 정확히 제어하려면 `'deviceNumber'`를 전달해 다른 키보드를 검사할 수 있습니다. `'deviceNumber'`의 의미에 대해서는 `KbCheck`의 `"help KbCheck"`를 참고합니다.

---

### 관련 항목 (See also)

`KbCheck`, `KbStrokeWait`, `KbPressWait`, `KbReleaseWait`, `GetChar`, `CharAvail`, `KbDemo`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbWait.m`
