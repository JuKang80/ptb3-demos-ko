# PsychPortAudio('UseSchedule') — 오디오 재생 스케줄 켜기·끄기

> 📘 원문 번역본: [PsychPortAudio('UseSchedule') — 원문 충실 번역](../../docs-full-ko/PsychSound/PsychPortAudio-UseSchedule.md)

오디오 장치 `pahandle`에서 여러 소리 버퍼를 차례로 재생하는 재생 스케줄(플레이리스트) 기능을 켜거나 끄고, 기존 스케줄을 비우거나 재활성화합니다.

## 자주 쓰는 예시

```matlab
PsychPortAudio('UseSchedule', pahandle, 1, 128); % 최대 128슬롯 스케줄 생성·활성화
PsychPortAudio('UseSchedule', pahandle, 2);      % 종료 후 다음 실행을 위해 스케줄 비우기
PsychPortAudio('UseSchedule', pahandle, 0);      % 스케줄 끄고 일반 재생 모드로 복귀
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `pahandle` | 스케줄을 제어할 오디오 장치 핸들 | 필수 |
| `enableSchedule` | `1`: 스케줄 생성·활성화, `0`: 스케줄 해제·삭제 후 일반 재생 복귀, `2`: 기존 스케줄 항목 비우기, `3`: 기존 스케줄 재활성화 | 필수 |
| `maxSize` | `enableSchedule = 1`일 때 생성할 최대 슬롯 수 | `128` |

## 주의할 점

- 각 슬롯은 버퍼 핸들, 버퍼 내 재생 구간, 반복 횟수로 구성되며 `AddToSchedule`로 채웁니다. 재생 중에도 새 소리 조각을 추가해 긴 소리 순서를 끊김 없이 이어 갈 수 있습니다.
- `Start`를 호출하면 첫 슬롯부터 순서대로 한 번 재생한 뒤 멈춥니다. 스케줄 재생이 끝나거나 멈춘 뒤에는 `enableSchedule = 2`(초기화) 또는 `3`(재활성화)으로 다시 준비해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPortAudio-UseSchedule](https://psychtoolbox.org/docs/PsychPortAudio-UseSchedule) · 확인: 2026-12-23 · 관련: [AddToSchedule](PsychPortAudio-AddToSchedule.md), [FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)</sub>
