# Datapixx('RegWrPixelSync') — 지정 픽셀 시퀀스에 맞춰 레지스터 쓰기

> 📘 원문 번역본: [Datapixx('RegWrPixelSync') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWrPixelSync.md)

지정한 RGB 픽셀 시퀀스가 비디오 디스플레이에 나타나는 순간에 마이크로초 정밀도로 로컬 레지스터 캐시 변경을 Datapixx에 쓰는 비차단 하위 명령입니다.

## 자주 쓰는 예시

```matlab
pixelSeq = [255 0; 0 255; 0 0];               % 빨강-초록 2픽셀 시퀀스(3×2)
Datapixx('SetDoutValues', 1);                 % 트리거 출력 예약
Datapixx('RegWrPixelSync', pixelSeq, 255);    % 시퀀스 감지 시 적용(최대 255프레임 대기)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pixelSequence` | 8비트 RGB 픽셀 시퀀스 `3 × N` 배열(행=R/G/B, 열=픽셀 `1`~`8`개) | 필수 |
| `timeout` | 시퀀스를 기다릴 최대 비디오 프레임 수(`0`~`65535`) | `255` |

## 주의할 점

- USB 메시지는 즉시 전송되고 MATLAB 함수는 곧바로 반환되지만, Datapixx 하드웨어는 지정 픽셀 시퀀스가 표시될 때까지 기다렸다가 레지스터를 적용합니다.
- 감마 설정 때문에 프레임 버퍼 값과 실제 출력 픽셀 값이 달라질 수 있으므로, 프레임 버퍼에 시퀀스를 그린 뒤 `GetVideoLine`으로 읽어온 값을 `pixelSequence`에 넣는 것이 안전합니다.
- 지정 프레임 내에 시퀀스가 나타나지 않아 타임아웃되면 다음 `RegWrRd*` 호출 후 `GetVideoStatus`의 `pixelSyncTimeout` 필드가 `1`이 됩니다(예제: `DatapixxDacSyncDemo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWrPixelSync](https://psychtoolbox.org/docs/Datapixx-RegWrPixelSync) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWr')](Datapixx-RegWr.md), [Datapixx('RegWrVideoSync')](Datapixx-RegWrVideoSync.md), [Datapixx('RegWrRdPixelSync')](Datapixx-RegWrRdPixelSync.md), [Datapixx('GetVideoLine')](Datapixx-GetVideoLine.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
