# MaxPriority — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MaxPriority
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MaxPriority — 지정 함수와 호환되는 최대 우선순위 조회](../../docs/PsychBasic/MaxPriority.md)

---

##### > Psychtoolbox > PsychPriority

```matlab
priorityLevel = MaxPriority([windowPtrOrScreenNumber],['WaitBlanking'],['PeekBlanking'],...
                            ['BlankingInterrupt'],['SetClut'],['ClutMovie'],...
                            ['SND'],['sound'],['speak'],...
                            ['GetSecs'],['WaitSecs'],['cputime'],...
                            ['KbCheck'],['KbWait'],['CharAvail'],['GetChar'],...
                            ['EventAvail'],['GetClicks'],['GetMouse'],['GetTicks'])
```

`MaxPriority.m`은 순서와 무관하게 하나 이상의 함수 이름 목록을 받아, 이 컴퓨터에서 지정된 모든 함수가 정상적으로 동작할 수 있는 최대 `priorityLevel`을 반환합니다. `RUSH`를 호출하기 전에 `MaxPriority`를 사용해, 실행(rush)하려는 모든 함수와 호환되는 가장 높은 `priorityLevel`을 선택할 수 있습니다.

이름 일치 여부 검사 시 대소문자는 구분하지 않습니다.

### OS X

OS X에서는 모든 우선순위 단계가 모든 함수에 대해 안전합니다. `MaxPriority`는 항상 가장 높은 우선순위 단계인 `9`를 반환합니다.

다른 플랫폼과의 호환성을 유지하려면 OS X 스크립트에서도 상수 `9`를 직접 쓰지 말고 `MaxPriority`를 사용하는 것을 권장합니다.

### WINDOWS

`MaxPriority`가 반환하는 `Priority` 단계는 `0`, `1`, `2`입니다. 키보드나 마우스 입력을 받지 않는다면 `1`보다 큰 우선순위 단계를 사용하는 것이 가능하며 `MaxPriority`에서도 허용되지만, 중요한 시스템 프로세스 다수의 실행을 방해하고 Windows 실행 안정성을 심각하게 떨어뜨릴 수 있으므로 `1`보다 큰 단계의 사용은 권장하지 않습니다.

### LINUX

최대 `99`단계까지 설정할 수 있지만 `MaxPriority`는 항상 `1`을 반환합니다. 특정 환경이나 상황에 맞춘 조정이 꼭 필요한 경우가 아니라면 가장 낮은 단계(`1`)를 유지하는 것을 권장합니다.

---

### 관련 항목 (See also)

`RUSH`, `Priority`, `MovieDemo`, `ScreenTest`, `SCREEN Preference MaxPriorityForBlankingInterrupt`, `SCREEN Preference SetClutPunchesBlankingClock`

- 원문 파일 경로: `Psychtoolbox/PsychPriority/MaxPriority.m`
