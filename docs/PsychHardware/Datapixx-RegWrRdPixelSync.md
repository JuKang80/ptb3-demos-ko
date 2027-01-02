# Datapixx('RegWrRdPixelSync') — 지정 픽셀 시퀀스에서 쓰고 다시 읽기

> 📘 원문 번역본: [Datapixx('RegWrRdPixelSync') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWrRdPixelSync.md)

지정한 RGB 픽셀 시퀀스가 비디오 디스플레이에 나타나는 순간 로컬 레지스터 캐시 변경을 Datapixx에 쓰고, 새 레지스터 스냅샷이 돌아올 때까지 대기하는 동기화 하위 명령입니다.

## 자주 쓰는 예시

```matlab
pixelSeq = [255 0; 0 255; 0 0];                    % 빨강-초록 2픽셀 시퀀스(3×2)
Datapixx('SetMarker');                             % 픽셀 표시 시점 마커 예약
isTimeout = Datapixx('RegWrRdPixelSync', pixelSeq, 255);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pixelSequence` | 8비트 RGB 픽셀 시퀀스 `3 × N` 배열(행=R/G/B, 열=픽셀 `1`~`8`개) | 필수 |
| `timeout` | 시퀀스를 기다릴 최대 비디오 프레임 수(`0`~`65535`) | `255` |
| `isTimeout` *(반환)* | 시퀀스 미감지로 타임아웃되면 `1`(true), 정상 동기화되면 `0` | — |

## 주의할 점

- 비차단 방식인 `RegWrPixelSync`와 달리, 대상 픽셀 시퀀스가 지나가고 새 레지스터 스냅샷을 읽어오거나 타임아웃될 때까지 MATLAB 실행을 멈춥니다.
- 디스플레이 감마 설정으로 실제 전송 픽셀 값이 바뀔 수 있으므로, 프레임 버퍼에 그린 뒤 `GetVideoLine`으로 읽은 값을 `pixelSequence`로 전달합니다.
- 타임아웃이 발생하면 `isTimeout`이 true가 되며 `GetVideoStatus`의 `pixelSyncTimeout` 필드도 true로 설정됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWrRdPixelSync](https://psychtoolbox.org/docs/Datapixx-RegWrRdPixelSync) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md), [Datapixx('RegWrRdVideoSync')](Datapixx-RegWrRdVideoSync.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md), [Datapixx('GetVideoLine')](Datapixx-GetVideoLine.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
