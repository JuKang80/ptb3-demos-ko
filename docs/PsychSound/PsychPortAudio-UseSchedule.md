# PsychPortAudio('UseSchedule') — 오디오 재생 스케줄 켜기·끄기

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-UseSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PsychPortAudio('UseSchedule', pahandle, enableSchedule [, maxSize = 128]);
```

오디오 장치 `pahandle`에서 미리 짜 둔 재생 스케줄(플레이리스트와 비슷한 개념)을 켜거나 꺼요. 스케줄은 서로 다른 소리를 차례로 재생하는 순서를 정해요. `Start`를 호출하면 스케줄 처리가 시작돼 첫 소리 조각부터 순서대로 재생되고, 전체를 한 번 다 재생하면 멈춰요. 재생 중에도 새 소리 조각을 스케줄에 추가할 수 있어서 긴 소리 순서를 끊기지 않게 이어 갈 수 있어요.

스케줄의 각 슬롯은 재생할 사운드 버퍼(`bufferhandle`), 그 버퍼 안의 구간(시작점과 끝점으로 정하는 playloop), 그 구간의 반복 횟수를 정해요.

- `enableSchedule` 1: 스케줄 사용을 켜고 최대 `maxSize`개 슬롯짜리 스케줄을 만들어요. `maxSize` 기본값은 128슬롯이에요.
- `enableSchedule` 0: 스케줄 사용을 끄고 기존 스케줄을 지워요. 일반 재생 동작으로 돌아가요.
- `enableSchedule` 2: 기존 스케줄을 초기화해 모든 항목을 비워요. 스케줄 재생이 끝나거나 멈춘 뒤에는 매번 초기화하고 다시 써야 해요.
- `enableSchedule` 3: 기존 스케줄을 다시 활성화해 재재생을 준비해요.

실제 항목을 채우는 방법은 `AddToSchedule`를 보세요.

## 같이 보기
FillBuffer, Start, Stop, RescheduleStart, AddToSchedule
