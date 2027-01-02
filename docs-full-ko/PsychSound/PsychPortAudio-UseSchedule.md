# PsychPortAudio('UseSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-UseSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('UseSchedule') — 오디오 재생 스케줄 켜기·끄기](../../docs/PsychSound/PsychPortAudio-UseSchedule.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
PsychPortAudio('UseSchedule', pahandle, enableSchedule [, maxSize = 128]);
```

오디오 장치 `'pahandle'`에서 사전 프로그래밍된 오디오 재생 스케줄 사용을 활성화하거나 비활성화합니다.

스케줄은 즐겨 쓰는 오디오 플레이어의 재생 목록(playlist)과 비슷합니다. 스케줄을 사용하면 서로 다른 사운드의 시퀀스를 연속으로 재생하도록 정의할 수 있습니다. `PsychPortAudio('Start')`를 호출하면 스케줄 처리가 시작되어 첫 번째로 프로그래밍된 사운드 조각(snippet)이 재생되고, 이어서 두 번째, 세 번째, ... 순으로 전체 스케줄이 한 번 재생된 뒤 재생이 중지됩니다. 재생이 실행되는 도중에도 스케줄에 새 사운드 조각을 추가할 수 있으므로 긴 사운드 시퀀스를 끊김 없이 재생할 수 있습니다.

스케줄의 각 사운드 조각(슬롯)은 `'bufferhandle'`을 통해 재생할 사운드 버퍼를 정의하고, 그 버퍼 안에서 시작점과 끝점으로 정의되는 부분 구간(이른바 playloop) 및 해당 재생 루프의 반복 횟수를 정의합니다.

- `'enableSchedule'` = `1`: 스케줄 사용을 활성화하며 최대 `'maxSize'`개의 개별 슬롯을 가진 스케줄을 생성합니다(`'maxSize'` 기본값은 `128`개 슬롯입니다).
- `'enableSchedule'` = `0`: 스케줄 사용을 비활성화하며 PsychPortAudio가 일반 재생 동작으로 되돌아가고 기존 스케줄은 삭제됩니다.
- `'enableSchedule'` = `2`: 기존 스케줄을 리셋(reset)합니다. 즉, 모든 항목을 비워 새 항목을 다시 작성할 수 있는 상태로 만듭니다. 스케줄의 재생/처리가 끝나거나 중지될 때마다 스케줄을 리셋하고 다시 작성해야 합니다.
- `'enableSchedule'` = `3`: 기존 스케줄을 다시 활성화(reactivate)하여 재재생할 준비를 합니다.

실제 항목으로 스케줄을 채우는 방법은 하위 함수 `'AddToSchedule'`를 참고하십시오.

### 관련 항목 (See also)

[FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [AddToSchedule](PsychPortAudio-AddToSchedule.md)
