# Screen('AsyncFlipCheckEnd') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-AsyncFlipCheckEnd
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('AsyncFlipCheckEnd') — 비동기 Flip 완료 여부 즉시 확인](../../docs/Screen/AsyncFlipCheckEnd.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[VBLTimestamp StimulusOnsetTime FlipTimestamp Missed Beampos] = Screen('AsyncFlipCheckEnd', windowPtr);
```

이전에 예약한 비동기 Flip 작업이 완료되었는지 확인합니다(도움말은 `Screen AsyncFlipBegin?`을 참고하십시오).

이 명령은 온스크린 창 `"windowPtr"`에서 작업 완료 여부를 확인한 뒤, 작업 결과 즉 모든 자극 시작 타임스탬프와 기타 진단 정보를 반환합니다. 반환 정보에 대한 설명은 `Screen Flip?` 도움말을 참고하십시오. 작업이 아직 완료되지 않았으면 `'VBLTimestamp'`로 `0`을 반환하며 나중에 다시 시도해야 합니다. 이전에 `'AsyncFlipBegin'`을 호출하지 않은 상태에서 이 함수를 호출하면, 동기 `Screen('Flip')`이었든 오래전에 끝난 비동기 Flip이었든 관계없이 마지막으로 완료된 Flip의 결과를 반환합니다.

`Screen('AsyncFlipEnd')`는 이 명령의 블로킹(blocking) 버전을 제공합니다. 즉 참조한 작업이 아직 완료되지 않은 경우 완료될 때까지 실행을 일시 정지합니다.

### 관련 항목 (See also)

`DrawingFinished`, `WaitUntilAsyncFlipCertain`, [AsyncFlipBegin](AsyncFlipBegin.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [AsyncFlipEnd](AsyncFlipEnd.md), [Flip](Flip.md)
