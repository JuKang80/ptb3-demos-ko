# WaitTicks — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/WaitTicks
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [WaitTicks — 시스템 틱 단위 대기 (구버전 호환용)](../../docs/PsychBasic/WaitTicks.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
WaitTicks(wait)
```

요청한 시스템 틱(system ticks) 수만큼 대기합니다. 1틱은 1/60.15초입니다.

**타이밍 조언 (TIMING ADVICE):** 어떤 MEX 함수나 M 파일에 처음 접근할 때 MATLAB은 디스크에서 이를 불러오는 데 수백 밀리초가 걸립니다. 변수를 할당하는 데도 시간이 걸립니다. 보통은 타이밍 측정을 시작하기 전에 사용할 모든 함수가 메모리에 로드되어 있고 사용할 모든 변수가 할당되어 있도록 하여 이러한 지연이 타이밍 측정에 포함되지 않도록 하는 것이 좋습니다. MEX 파일은 플러시하기 전까지(예: 디렉터리를 변경하거나 `CLEAR MEX`를 호출하기 전까지) 로드된 상태로 유지됩니다. M 파일과 변수는 `clear`로 지우기 전까지 메모리에 유지됩니다.

### Windows

`WaitTicks`는 `WaitSecs.m`을 사용하여 구현되며, Mac 버전과 일관성을 유지하기 위해 각 틱은 1/60.15초로 해석됩니다. (Windows에서 시스템 틱은 보통 1밀리초이지만 정밀도는 시스템마다 다릅니다. 여기서는 해당 시스템 틱을 무시합니다.)

### OS X

`"Ticks"` 함수들은 사용이 중단(deprecated)되었으므로 대신 `"Secs"` 함수를 사용합니다. 시간을 측정하려면 `GetTicks` 대신 `GetSecs`를 사용하고, 지연 대기를 하려면 `WaitTicks` 대신 `WaitSecs`를 사용합니다.

`"Secs"` 함수들은 OS 9, Windows, OS X에서 모두 제공되며 `"Ticks"` 함수들보다 더 정밀하고 정확합니다.

`WaitTicks`는 OS 9에서와 정확히 동일하게 동작하며, 시스템 틱 카운트를 읽기 위해 Psychtoolbox MEX 함수 `GetTicks`에 의존합니다.

---

### 관련 항목 (See also)

`GetTicks`, `GetSecs`, `WaitSecs`

### 변경 이력 (History)

- `6/14/95 dhb`: 도움말 추가.
- `1/29/97 dhb`: 주석 보강.
- `3/15/97 dgp`: 주석 확장.
- `3/15/99 xmz`: Windows 조건 분기 추가.
- `2/12/04 awi`: OS X 분기 추가. Windows 분기에서 정수 개의 틱만큼 대기하도록 수정. 플랫폼 테스트 표현식 단순화. 미지원 플랫폼 검사 추가. 주석에 OS X 섹션 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/WaitTicks.m`
