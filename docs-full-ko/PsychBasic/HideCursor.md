# HideCursor — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/HideCursor
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [HideCursor — 화면의 마우스 커서 숨기기](../../docs/PsychBasic/HideCursor.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
HideCursor([screenidOrWindow=0][, mouseid])
```

`HideCursor`는 `'screenidOrWindow'`와 연결된 마우스 커서를 숨깁니다.

`'screenidOrWindow'`는 이 함수를 적용할 화면(screen)이나 온스크린 창(onscreen window)을 지정할 수 있게 합니다.

기본적으로 Linux/X11에서는 0번 화면의 커서가, Windows와 Mac OS/X에서는 모든 화면의 커서가 숨겨집니다. 선택적 인자이지만, 여러 운영체제 간 크로스 플랫폼 호환성을 위해 이 매개변수를 명시적으로 전달하는 것을 강력히 권장합니다.

커서 위치가 열려 있는 온스크린 창 위에 있지 않은 경우 이 함수가 아무런 효과를 내지 못할 수 있습니다. 커서가 다른 응용 프로그램 창과 상호작용하는 동안에는 커서의 가시성이나 모양이 Psychtoolbox의 제어 아래에 있지 않을 수 있기 때문입니다. 또한 열려 있는 온스크린 창이 전혀 없는 상태에서 호출해도 아무 동작을 하지 않을 수 있습니다. 이러한 이유로 `HideCursor` 호출은 `Screen('OpenWindow')` 또는 `PsychImaging('OpenWindow')` 호출 이전이 아니라 이후에 배치해야 합니다.

`'mouseid'`는 Linux/X11에서 여러 커서 중 어떤 커서를 숨길지 정의합니다. 이 매개변수는 다른 운영체제에서는 조용히 무시됩니다.

---

### 관련 항목 (See also)

`ShowCursor`, `SetMouse`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/HideCursor.m`
