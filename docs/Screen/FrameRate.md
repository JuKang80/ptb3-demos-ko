# Screen('FrameRate') — 공칭 주사율(Hz) 조회 및 전환

> 📘 원문 번역본: [Screen('FrameRate') — 원문 충실 번역](../../docs-full-ko/Screen/FrameRate.md)

`Screen('NominalFrameRate')`의 별칭으로, 비디오 드라이버가 보고하는 공칭 주사율(Hz)을 조회하거나 GNU/Linux X11 환경에서 주사율 전환을 시도합니다.

## 자주 쓰는 예시

```matlab
nominalHz = Screen('FrameRate', window);          % 정수 반올림 공칭 주사율 조회
exactNominalHz = Screen('FrameRate', window, 1);  % 부동소수점 정밀도로 조회 (macOS·Linux)
actualHz = Screen('FrameRate', window, 2, 120);   % 120 Hz로 전환 시도 (GNU/Linux X11 전용)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 공칭 주사율을 조회하거나 전환할 창 핸들 또는 화면 번호 | 생략 불가 |
| `mode` | `0`: 정수 반올림 조회, `1`: 부동소수점 조회(macOS·Linux), `2`: `reqFrameRate`로 전환 시도(GNU/Linux X11 전용) | `0` |
| `reqFrameRate` | `mode = 2`에서 전환을 요청할 목표 주사율 (Hz) | 조회 모드에서는 불필요 |

반환값 `hz`는 공칭 주사율(Hz)이며, `mode = 2` 전환 시 성공하면 새 공칭 주사율(double), 잘못된 설정이면 `-1`, 전환 실패·미지원 OS이면 `0`을 반환합니다.

## 주의할 점

- 제조 공차 등으로 실제 주사율은 공칭 값과 다를 수 있습니다. 정밀한 실험 타이밍 계산에는 `Screen('GetFlipInterval')`로 실측한 간격(초, 실측 주사율은 `1 / flipInterval`)을 사용합니다.
- `mode = 2` 전환은 GNU/Linux X11 전용입니다. AMD + FreeSync 조합에서는 지원 범위 안에서 빠르게 전환되지만 범위를 벗어나면 오류 없이 조용히 실패할 수 있고, 일반 고정 주사율 모니터에서는 화면이 수 초간 꺼질 수 있습니다.
- 다중 디스플레이에서 `mode = 2`를 쓰려면 자극 창이 기본(primary) 모니터 영역을 대부분 또는 완전히 덮어야 `Flip` 예약 타이밍이 정확히 동작합니다(자세한 설정은 `help VRRSupport` 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-FrameRate](https://psychtoolbox.org/docs/Screen-FrameRate) · 확인: 2026-12-23 · 관련: [NominalFrameRate](NominalFrameRate.md), [GetFlipInterval](GetFlipInterval.md)</sub>
