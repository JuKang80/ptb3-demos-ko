# Screen('Flip') — 화면 버퍼 전환 및 제시 시각 기록

> 📘 원문 번역본: [Screen('Flip') — 원문 충실 번역](../../docs-full-ko/Screen/Flip.md)

앞·뒤 디스플레이 버퍼를 수직 귀선(vertical retrace)에 동기화해 전환하고, 완료 시점의 고정밀 타임스탬프를 반환합니다.

## 자주 쓰는 예시

```matlab
vblTimestamp = Screen('Flip', window);                                              % 다음 수직 귀선에 즉시 전환
[vblTimestamp, stimulusOnsetTime, flipTimestamp, missed] = ...
    Screen('Flip', window, vblTimestamp + (waitFrames - 0.5) * flipInterval);       % 목표 프레임 시점에 맞춰 전환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 내용을 표시할 온스크린 창 핸들 | 생략 불가 |
| `when` | 전환 목표 시스템 시각(초). `0`이면 다음 귀선에, 양수면 `when` 도달 뒤 첫 귀선에 전환 | `0` |
| `dontclear` | 전환 뒤 백버퍼 처리 (`0`: 배경색으로 지움, `1`: 유지해 점진적 그리기, `2`: 미정의 상태로 둠) | `0` |
| `dontsync` | 수직 귀선 동기화 (`0`: 동기화 후 대기, `1`: 동기화하되 대기 없이 즉시 반환, `2`: 동기화·대기 없이 즉시 표시) | `0` |
| `multiflip` | `0`보다 크면 지정 창뿐 아니라 모든 온스크린 창을 함께 전환 (다중 디스플레이 스테레오 등) | `0` |

주요 반환값 `[VBLTimestamp, StimulusOnsetTime, FlipTimestamp, Missed, Beampos]`:
- `VBLTimestamp` · `StimulusOnsetTime` · `FlipTimestamp`: 실제 `Flip` 시각, 자극 시작 시각 추정치, `Flip` 실행 종료 시각입니다(`FlipTimestamp - VBLTimestamp`로 실행 소요 시간 추정).
- `Missed`: 음수면 제시 마감을 지켰고 양수면 놓쳤음을 뜻합니다(거짓 양성·거짓 음성 가능).
- `Beampos`: 측정 시점의 스캔 빔 위치이며, 미지원 환경에서는 `-1` 또는 `0`만 반환됩니다.

## 주의할 점

- 양수 `when`은 정각이 아니라 `when`에 도달한 뒤 **첫 번째 수직 귀선**에 전환합니다. 보통 목표 시각보다 반 프레임(`0.5 * flipInterval`) 일찍 지정해 마감을 안정적으로 맞춥니다.
- `dontsync = 1`은 기다리지 않고 즉시 반환하므로 모든 반환 타임스탬프가 무효가 되며, `dontclear = 2`는 전환 뒤 버퍼 상태가 정의되지 않아 버퍼 준비를 직접 책임져야 합니다.
- Vulkan 백엔드(HDR·VRR·고비트 깊이)나 VR/AR/MR/XR 디스플레이에서는 타임스탬프가 추정치로만 반환되고 `Missed`는 신뢰할 수 없습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-Flip](https://psychtoolbox.org/docs/Screen-Flip) · 확인: 2026-12-22 · 관련: [AsyncFlipBegin](AsyncFlipBegin.md), [DrawingFinished](DrawingFinished.md), [GetFlipInterval](GetFlipInterval.md), [GetFlipInfo](GetFlipInfo.md)</sub>
