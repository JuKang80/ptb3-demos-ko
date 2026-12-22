# Screen('DrawingFinished')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-DrawingFinished
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('DrawingFinished')` 문서 전체 요약·재구성 (최적화 힌트 역할, 중복 호출 금지, `dontclear` 일치 규칙, `sync` 기반 그리기 시간 측정 및 대안). 단, `dontclear`·`sync` 생략 시 기본값과 `telapsed` 단위는 원문 미명시(`미확인`).

## 개요

`Screen('DrawingFinished')`는 다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 호출 전까지 `windowPtr`에 추가 그리기 명령이 발행되지 않음을 Psychtoolbox에 미리 알리는 힌트 함수입니다. 경우에 따라 그리기 성능을 최적화하는 데 도움이 됩니다.

```matlab
[telapsed] = SCREEN('DrawingFinished', windowPtr [, dontclear][, sync]);
```

- **[역주]** 원문 문법 예시에는 대문자 `SCREEN`으로 표기되어 있으나, 대소문자를 구분하는 환경에서는 표준 함수명인 `Screen('DrawingFinished', ...)`를 사용해야 합니다.

## 필수 주의사항

1. **중복 호출 금지**: 원문 그대로 한 번의 `Flip` 사이(`between a Flip`)에 이 명령을 여러 번 발행하면 성능이 저하되거나 자극 표시 결과가 정의되지 않을 수 있습니다.
   - **[역주]** 원문의 `"between a Flip"`은 문법적으로 다소 어색한 표현이며, 문맥상 "직전 `Flip`과 다음 `Flip` 사이(한 프레임 주기 안)"에 한 번만 호출해야 한다는 뜻입니다.
2. **`dontclear` 값 일치**: 이어지는 `Flip` 호출에 선택 플래그 `dontclear`를 전달할 예정이라면, `DrawingFinished`에도 반드시 **동일한 `dontclear` 값**을 전달해야 합니다.

## 그리기 시간 측정 (`sync=1`)과 권장 대안

- 선택 플래그 `sync=1`을 지정하면 직전 `Flip`부터 현재 `DrawingFinished` 호출까지 모든 그리기 명령의 실행 시간을 측정할 수 있으며, `telapsed`에 그리기 완료 시점까지의 경과 시간이 반환됩니다.
- **실제 실험에서는 `sync` 플래그를 설정하지 말아야 합니다.** `sync=1`은 성능을 저하시킵니다.
- **대안**: 원문 그대로 비교적 최신 그래픽 카드는 전체 성능을 떨어뜨리지 않고도 자극 그리기·처리 시간을 `measuring precise`할 수 있는 더 세밀한 측정 방식을 제공합니다. 자세한 사용법은 `Screen GetWindowInfo?` 도움말의 `infoType` 설정 **`5`**와 **`6`**을 참고합니다.
  - **[역주]** 원문에 `"measuring precise"`로 표기되어 있으나 문법적으로는 부사 `precisely`가 맞습니다.

## 원문 미확인 사항

- `dontclear` 및 `sync` 생략 시 기본값: `미확인`
- 반환값 `telapsed`의 시간 단위 및 `sync=0`일 때의 반환값: `미확인`
- `Screen('GetWindowInfo')`의 `infoType` `5`·`6` 세부 반환 필드 구조: `미확인`

## 관련 함수

- `Screen('Flip')`, `Screen('AsyncFlipBegin')`
