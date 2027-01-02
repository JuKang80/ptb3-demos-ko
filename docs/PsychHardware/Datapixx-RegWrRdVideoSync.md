# Datapixx('RegWrRdVideoSync') — 다음 수직 동기 펄스에서 쓰고 다시 읽기

> 📘 원문 번역본: [Datapixx('RegWrRdVideoSync') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-RegWrRdVideoSync.md)

다음 비디오 수직 동기 펄스의 앞부분(leading edge)에서 로컬 레지스터 캐시 변경을 Datapixx에 쓰고, 새 레지스터 스냅샷이 로컬 캐시로 돌아올 때까지 대기합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMarker');                % 다음 프레임 시작 시점 마커 예약
Datapixx('RegWrRdVideoSync');         % 수직 동기 펄스까지 대기하며 쓰고 다시 읽기
onsetTime = Datapixx('GetMarker');    % 래치된 시간 태그 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 캐시 쓰기 USB 메시지는 즉시 전송되지만 Datapixx는 다음 수직 동기 펄스까지 기다렸다가 레지스터를 쓰며, 수직 동기 시작 뒤 새 스냅샷을 다시 읽을 때까지 MATLAB 실행을 멈춥니다.
- `Set*` 함수는 호스트의 로컬 레지스터 캐시에 빠르게 쓰고, `Get*` 함수는 이 로컬 캐시에서 빠르게 읽습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-RegWrRdVideoSync](https://psychtoolbox.org/docs/Datapixx-RegWrRdVideoSync) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md), [Datapixx('RegWrVideoSync')](Datapixx-RegWrVideoSync.md), [Datapixx('RegWrRdPixelSync')](Datapixx-RegWrRdPixelSync.md)</sub>
