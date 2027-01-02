# PsychPortAudio('RunMode') — 장치 실행 모드 설정·조회

> 📘 원문 번역본: [PsychPortAudio('RunMode') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-RunMode.md)

오디오 장치 `pahandle`의 유휴 대기 실행 모드를 `runMode`로 설정하고 이전 모드 `oldRunMode`를 반환합니다.

## 자주 쓰는 예시

```matlab
oldRunMode = PsychPortAudio('RunMode', pahandle, 1); % 재생 종료 후에도 핫 스탠바이 유지
PsychPortAudio('RunMode', pahandle, 0);              % 재생 종료 시 하드웨어·처리 정지로 자원 절약
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 실행 모드를 설정·조회할 오디오 장치 핸들 | 필수 |
| `runMode` | 실행 모드 (`0`: 재생 종료 시 하드웨어·내부 처리 완전 정지, `1`: 핫 스탠바이 유지로 저지연 재시작) | 현재 값만 조회 (장치 열 때 기본 `1`) |

## 주의할 점

- 장치가 열려 있어야 적용되며, 재생 중인 상태에서 호출하면 재생을 강제로 멈춘 뒤 모드를 바꿉니다. 슬레이브 장치에서는 `runMode` 변경을 지원하지 않습니다.
- `runMode = 1`은 `RescheduleStart`로 매우 빠르게 소리를 다시 시작할 수 있지만 무음 대기 중에도 시스템 자원을 계속 사용합니다. 반대로 `runMode = 0`은 자원을 절약하지만 다음 `Start` 시 시작 지연이 다소 길어질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-RunMode](https://psychtoolbox.org/docs/PsychPortAudio-RunMode) · 확인: 2026-12-23 · 관련: [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)</sub>
