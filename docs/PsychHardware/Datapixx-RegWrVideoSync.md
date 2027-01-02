# Datapixx('RegWrVideoSync') — 다음 수직 동기 펄스에서 레지스터 캐시 쓰기

> 📘 원문 번역본: [Datapixx('RegWrVideoSync') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWrVideoSync.md)

다음 비디오 수직 동기 펄스의 앞부분(leading edge)에서 호스트의 로컬 레지스터 캐시 변경을 Datapixx에 쓰도록 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMarker');                % 다음 프레임 시작 시점 마커 예약
Datapixx('RegWrVideoSync');           % 다음 수직 동기 펄스에서 쓰기 예약
Screen('Flip', window);               % 새 비디오 프레임 제시와 동기화
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- USB 메시지는 즉시 전송되어 함수는 빠르게 반환하지만, Datapixx 하드웨어는 다음 수직 동기 펄스가 시작될 때까지 기다렸다가 레지스터를 씁니다.
- 뒤에 `Screen('Flip', window)`를 붙이면 새 이미지 제시와 동기화할 수 있지만, `Screen('Flip', window, when)` 형태를 쓰면 레지스터 쓰기보다 이미지 제시가 여러 프레임 늦어질 수 있습니다.
- `Set*` 함수는 로컬 캐시에 쓰고 `Get*` 함수는 로컬 캐시에서 읽습니다. 예시는 `DatapixxDacSyncDemo.m`, `DatapixxAdcAcquireDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWrVideoSync](https://psychtoolbox.org/docs/Datapixx-RegWrVideoSync) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWr')](Datapixx-RegWr.md), [Datapixx('RegWrRdVideoSync')](Datapixx-RegWrRdVideoSync.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md)</sub>
