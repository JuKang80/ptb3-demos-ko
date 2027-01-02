# PsychPortAudio('SetOpMode') — 장치 동작 모드 재정의·조회

> 📘 원문 번역본: [PsychPortAudio('SetOpMode') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-SetOpMode.md)

열려 있는 오디오 장치 `pahandle`의 기본 동작 모드를 `opModeOverride`로 재정의하고 이전·현재 모드 `oldOpMode`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldOpMode = PsychPortAudio('SetOpMode', pahandle);    % 현재 동작 모드 조회
PsychPortAudio('SetOpMode', pahandle, 3 + 4);         % 전이중(3)에 실시간 모니터링(+4) 플래그 추가
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 동작 모드를 변경·조회할 오디오 장치 핸들 | 필수 |
| `opModeOverride` | 재정의할 새 동작 모드 플래그 (예: 전이중 장치에서 `+4`로 소프트웨어 저지연 모니터링 켜기·끄기) | 현재 값만 조회 (`Open`의 `mode` 초기값 유지) |

## 주의할 점

- 장치가 열려 있어야 적용되며, 동작 중인 상태에서 호출하면 장치를 강제로 멈춘 뒤 모드를 변경합니다.
- 장치를 연 뒤에는 재생↔캡처 또는 단방향↔전이중 같은 기본 방향은 바꿀 수 없으며, 열린 상태에서 변경할 수 없는 플래그는 무시됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-SetOpMode](https://psychtoolbox.org/docs/PsychPortAudio-SetOpMode) · 확인: 2026-12-23 · 관련: [Open](PsychPortAudio-Open.md), [Close](PsychPortAudio-Close.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)</sub>
