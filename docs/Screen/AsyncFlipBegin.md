# Screen('AsyncFlipBegin') — 비동기 화면 전환(Flip) 예약

> 📘 원문 번역본: [Screen('AsyncFlipBegin') — 원문 충실 번역](../../docs-full-ko/Screen/AsyncFlipBegin.md)

온스크린 창의 화면 전환(`Flip`)을 예약하고 완료를 기다리지 않고 즉시 제어권을 돌려줍니다. `Flip`이 진행되는 동안 키보드 확인·오디오·I/O 같은 비그래픽 작업을 병행할 수 있습니다.

## 자주 쓰는 예시

```matlab
Screen('AsyncFlipBegin', win, vbl + 0.5 * ifi);
% 비동기 Flip 진행 중 키보드·사운드 등 비그래픽 작업 수행
[vbl, onset, flipTime, missed, beampos] = Screen('AsyncFlipEnd', win);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 화면을 전환할 온스크린 창 핸들 | 생략 불가 |
| `when` | 요청하는 자극 시작 시점 (`stimulus onset time`) | `0` (다음 수직 귀선 시점) |
| `dontclear` | 전환 후 백 버퍼 지우기 옵션 (`Screen Flip?` 참조) | `Flip` 기본값 |
| `dontsync` | 수직 귀선 동기화 옵션 (`Screen Flip?` 참조) | `Flip` 기본값 |
| `multiflip` | 다중 창 전환 옵션 (`0` 이외의 값은 허용하지 않음) | `0` |

반환값 `[VBLTimestamp, StimulusOnsetTime, FlipTimestamp, Missed, Beampos]`는 직전에 완료된 `Flip`의 타임스탬프와 진단 정보를 돌려줍니다.

## 주의할 점

- 특별한 이유가 없다면 동기 `Screen('Flip')`을 사용합니다. 비동기 `Flip` 진행 중에는 해당 창의 텍스처와 오프스크린 창에 접근할 수 없으며, 이미징 파이프라인을 켜더라도 드라이버 버그로 타이밍 오류·자극 손상·시스템 충돌이 생길 수 있고 `Screen('GetImage')`는 여전히 금지합니다.
- `multiflip`에 `0`이 아닌 값이나 `'UserspaceBufferDrawingPrepare'` 훅 체인은 사용할 수 없으며, 감마 테이블 비동기 갱신과 `stereomode 10`도 신뢰할 수 없는 타이밍이나 화면 찢어짐을 일으킬 수 있습니다.
- 이전 비동기 `Flip`이 아직 남아 있을 때 다시 호출하면 이전 작업이 끝날 때까지 기다린 뒤 결과를 반환합니다. 정밀한 제어에는 `AsyncFlipEnd`나 `AsyncFlipCheckEnd`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-AsyncFlipBegin](https://psychtoolbox.org/docs/Screen-AsyncFlipBegin) · 확인: 2026-12-23 · 관련: [AsyncFlipEnd](AsyncFlipEnd.md), [AsyncFlipCheckEnd](AsyncFlipCheckEnd.md), [WaitUntilAsyncFlipCertain](WaitUntilAsyncFlipCertain.md), [Flip](Flip.md), [DrawingFinished](DrawingFinished.md)</sub>
