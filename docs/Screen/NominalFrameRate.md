# Screen('NominalFrameRate') — 명목 주사율(Hz) 조회 및 전환

> 📘 원문 번역본: [Screen('NominalFrameRate') — 원문 충실 번역](../../docs-full-ko/Screen/NominalFrameRate.md)

비디오 드라이버가 보고하는 명목(nominal) 비디오 주사율(Hz)을 조회하거나, GNU/Linux X11 환경에서 목표 주사율로 전환을 시도합니다. `Screen('FrameRate')`는 이 명령의 별칭입니다.

## 자주 쓰는 예시

```matlab
nominalHz = Screen('NominalFrameRate', window);          % 정수 반올림 명목 주사율 조회
exactNominalHz = Screen('NominalFrameRate', window, 1);  % 부동소수점 정밀도로 조회 (macOS·Linux)
actualHz = Screen('NominalFrameRate', window, 2, 120);   % 120 Hz로 전환 시도 (GNU/Linux X11 전용)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtrOrScreenNumber` | 명목 주사율을 조회하거나 전환할 창 핸들 또는 화면 번호 | 생략 불가 |
| `mode` | `0`: 정수 반올림 조회, `1`: 부동소수점 조회(macOS·Linux), `2`: `reqFrameRate`로 전환 시도(GNU/Linux X11 전용) | `0` |
| `reqFrameRate` | `mode = 2`에서 전환을 요청할 목표 주사율 (Hz) | 조회 모드에서는 불필요 |

반환값 `hz`는 명목 주사율(Hz)이며, `mode = 2` 전환 시 성공하면 새 명목 주사율(`double`), 잘못된 설정이면 `-1`, 전환 실패·미지원 OS이면 `0`을 반환합니다.

## 주의할 점

- 하드웨어 제조 공차와 시스템 노이즈로 실제 모니터 갱신 간격은 명목값과 다를 수 있습니다. 정밀한 실험 타이밍 계산에는 `Screen('GetFlipInterval')`로 실측한 간격을 사용합니다.
- `mode = 2` 전환은 GNU/Linux X11 전용입니다. AMD + FreeSync 조합은 지원 범위 안에서 거의 끊김 없이 전환되지만 범위를 벗어나면 조용히 실패할 수 있고, 일반 고정 주사율 모니터에서는 모드 재설정으로 화면이 수 초간 검게 꺼질 수 있습니다.
- 다중 디스플레이에서 `mode = 2`를 쓰려면 자극 창이 주(primary) 모니터 영역을 완전히 또는 대부분 덮어야 `Screen('Flip')` 스케줄링 타이밍이 신뢰성 있게 동작합니다(자세한 설정은 `help VRRSupport` 참고).

---
<sub>출처: [psychtoolbox.org/docs/Screen-NominalFrameRate](https://psychtoolbox.org/docs/Screen-NominalFrameRate) · 확인: 2026-12-23 · 관련: [FrameRate](FrameRate.md), [GetFlipInterval](GetFlipInterval.md)</sub>
