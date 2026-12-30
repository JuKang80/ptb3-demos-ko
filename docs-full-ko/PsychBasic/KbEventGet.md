# KbEventGet — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbEventGet
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbEventGet — 키보드 큐에서 가장 오래된 이벤트 꺼내기](../../docs/PsychBasic/KbEventGet.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[event, nremaining] = KbEventGet([deviceIndex][, maxWaitTimeSecs=0])
```

대기 중인 이벤트가 있는 경우 가장 오래된 이벤트를 반환 인자 `'event'`로 반환하고, 키보드 큐의 이벤트 버퍼에 남아 있는 기록된 이벤트 개수를 반환 인자 `'nremaining'`으로 반환합니다.

기본적으로 기본 키보드 큐의 이벤트 버퍼를 확인하지만, `'deviceIndex'`를 지정하여 `'deviceIndex'`와 연결된 큐의 버퍼를 확인할 수 있습니다.

`KbEventGet()`은 포기하기 전에 적어도 하나의 이벤트가 나타날 때까지 최대 `'maxWaitTimeSecs'`초 동안 대기합니다. 기본적으로는 대기하지 않으며, 호출 시점에 큐에 쌓인 이벤트가 없으면 즉시 포기하고 반환합니다.

`'event'`는 사용 가능한 이벤트가 없으면 빈 배열(`[]`)이 되며, 이벤트가 있으면 키보드 이벤트 정보를 담은 구조체(`struct`)가 됩니다. 반환되는 `event` 구조체는 현재 다음 필드를 포함합니다.

- `'Keycode'` = 이 이벤트를 발생시킨 키 또는 버튼의 `KbCheck` / `KbName` 스타일 키코드입니다.
- `'Time'` = 이벤트가 수신된 시점의 `GetSecs` 시각입니다.
- `'Pressed'` = 키 누름(press) 이벤트이면 `1`, 키 뗌(release) 이벤트이면 `0`입니다.
- `'CookedKey'` = 키코드를 `GetChar()` 스타일의 유니코드(Unicode) 문자 코드로 변환한 값입니다. 해당 키에 대응하는 문자가 없으면 `0`, 해당 이벤트에 대해 매핑이 지원되지 않으면 `-1`입니다.

**다국어 키보드에 관한 참고 사항:** 배열이 다른 비미국(Non-US) 키보드(예: 독일어 키보드)에는 미국 키보드에 없는 키(예: 독일어 움라우트 `ö`, `ä`, `ü`, `ß` 등)가 있을 수 있습니다. 이러한 비ASCII 문자가 올바른 `'CookedKey'` 키 코드로 변환되는 방식은 운영체제의 키보드 언어 로캘 설정에 따라 달라집니다. 이 과정에서 혼동이 생길 여지가 있으며, Psychtoolbox가 선택된 키보드 배열을 잘못 감지하면 해당 키를 잘못된 문자 코드로 반환할 수 있습니다. 예를 들어 독일어 배열이 미국 배열로 잘못 감지되면 독일어 키보드의 `ö` 키가 `;` 키로 매핑될 수 있습니다. 이런 문제가 발생하면 운영체제의 GUI 설정 도구에서 올바른 키보드 배열을 선택한 뒤 `"clear all"`을 실행하고 다시 시도해 봅니다. Linux/X11에서는 KDE나 GNOME 데스크톱 환경 등에서 GUI 도구로 선택한 설정이 항상 반영되지 않는 현상이 보고되었습니다. 이 경우 터미널 명령줄 도구 `"setxkbmap"`을 사용하면 키→문자 변환에 올바른 키보드 배열이 적용되도록 강제할 수 있습니다(예: 독일어 키보드 배열 선택 시 `"setxkbmap -layout de"`). 물론 스크립트 안에서 `system('setxkbmap -layout de');`를 호출하여 같은 효과를 얻을 수도 있습니다.

Psychtoolbox는 매핑된 키를 `'CookedKey'`에 `double()` 값으로 반환하며, UTF-16(MS-Windows) 또는 UTF-32(Linux, macOS) 인코딩 및 코드 범위의 유니코드 문자 코드를 인코딩합니다. 이는 현재 MATLAB에서는 아주 잘 작동하지만, 현재 버전의 GNU/Octave(버전 5.1 기준)는 진정한 의미의 유니코드 지원이 부족하여 UTF-8 인코딩 문자열만 제한적으로 처리할 수 있습니다. 즉, Octave를 사용하는 경우 다국어 키보드로부터 올바른 `'CookedKey'` UTF-32 유니코드 문자를 수신하고 스크립트에서 `double()` 값을 조작할 수는 있지만, Octave의 문자열 처리 함수를 사용하거나 `disp()` 또는 `fprintf()`로 해당 문자를 Octave 명령 창에 출력하면 잘못된 동작이 발생할 가능성이 높습니다. 이는 현재 Octave의 설계상 제한 사항이므로 직접 우회 방법을 마련해야 합니다.

키보드 이벤트 버퍼는 키보드 큐가 수집한 정보에 접근하는 또 다른 방법입니다. 이벤트 버퍼를 사용하기 전에는 항상 `KbQueueCreate()`로 "상위 키보드 큐(parent keyboard queue)"를 생성하고 `KbQueueStart()`를 호출하여 키 이벤트 기록을 활성화해야 합니다. 구체적인 방법은 `"help KbQueueCreate"` 등을 참고합니다.

---

### 관련 항목 (See also)

`KbQueueCreate`, `KbQueueStart`, `KbQueueStop`, `KbQueueCheck`, `KbQueueWait`, `KbQueueFlush`, `KbQueueRelease`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbEventGet.m`
