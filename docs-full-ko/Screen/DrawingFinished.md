# Screen('DrawingFinished') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-DrawingFinished
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('DrawingFinished') — 프레임 그리기 완료 힌트 전달](../../docs/Screen/DrawingFinished.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[telapsed] = SCREEN('DrawingFinished', windowPtr [, dontclear][, sync]);
```

다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령 전까지 `'windowPtr'`에 더 이상 그리기 명령이 전달되지 않을 것임을 Psychtoolbox에 알립니다. 이는 특정 상황에서 그리기 성능을 최적화할 수 있게 해 주는 힌트입니다. `Flip` 사이에 이 명령을 여러 번 호출하지 마십시오. 성능이 저하되거나 심지어 정의되지 않은 자극 표시가 발생할 수 있습니다!

뒤따르는 `Flip` 명령에 선택적 `'dontclear'` 플래그를 전달할 예정이라면, 이 명령에도 `Flip` 명령에 전달할 것과 동일한 `'dontclear'` 플래그 값을 반드시 제공해야 합니다.

선택적 플래그 `sync=1`을 설정하면 가장 최근 `Flip`과 이 명령 사이의 모든 그리기 명령 실행 시간을 측정할 수 있습니다. 이 경우 `telapsed`는 그리기 완료 시점의 경과 시간입니다. 실제 실험에서는 `sync` 플래그를 설정하지 마십시오. 성능이 저하됩니다!

최근 일부 그래픽 카드는 자극을 그리고 처리하는 데 소요된 시간을 더 정밀하게 측정하는 방법을 제공합니다. 이 메커니즘의 사용법은 `Screen GetWindowInfo?` 도움말의 `'infoType'` 설정 `5`와 `6`에 관한 설명을 참고하십시오. 이 방법은 전체 성능을 저하시키지 않으면서도 정밀하게 측정할 수 있다는 장점도 있습니다.

### 관련 항목 (See also)

[Flip](Flip.md), [AsyncFlipBegin](AsyncFlipBegin.md)
