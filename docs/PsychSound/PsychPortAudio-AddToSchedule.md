# PsychPortAudio('AddToSchedule') — 스케줄에 항목 추가

- 원문: https://psychtoolbox.org/docs/PsychPortAudio-AddToSchedule
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[success, freeslots] = PsychPortAudio('AddToSchedule', pahandle [, bufferHandle=0][, repetitions=1][, startSample=0][, endSample=max][, UnitIsSeconds=0][, specialFlags=0]);
```

오디오 장치 `pahandle`의 기존 스케줄에 새 항목을 추가해요. 스케줄은 먼저 `UseSchedule`로 만들어 켜 둔 상태여야 해요. 반환값 `success`는 추가 성공 여부(1=성공, 0=실패), `freeslots`는 남은 빈 슬롯 수예요.

> [역주] 원문은 "successfull", "paramters"로 표기돼 있어요. 각각 successful, parameters의 오타로 보여요.

추가에 실패하는 경우는 스케줄이 가득 찬 때예요. 재생 중이면 잠시 뒤 다시 시도하면 돼요. 재생이 슬롯을 소비해 빈자리가 생기기 때문이에요. 재생이 멈춘 상태에서 실패하면 `UseSchedule`로 더 큰 스케줄을 다시 할당해야 해요. 스케줄 재생이 저절로 끝나거나 `Stop`으로 멈춘 뒤에는 스케줄을 비우거나 다시 활성화해 다시 써야 해요. 그러지 않으면 다음 `Start` 결과가 정해지지 않을 수 있어요. 크기를 바꾸지 않고 비우거나 재활성화하려면 `UseSchedule`의 enableFlag를 2나 3으로 호출하면 돼요.

## 선택 파라미터
- `bufferHandle`: 이 슬롯에서 재생할 오디오 버퍼 핸들이에요. 기본값 0은 `FillBuffer`로 만든 표준 오디오 버퍼를 재생해요.
- `repetitions`: 이 슬롯을 몇 번 반복 재생할지예요. 양의 소수 값도 되지만, 0(무한 반복)은 이 드라이버 릴리스에서 허용되지 않아요.
- `startSample`·`endSample`: 재생 구간(버퍼의 일부 구간으로 제한하는 재생 루프)을 정해요. `UnitIsSeconds`는 구간 경계가 오디오 샘플 프레임 단위인지 초 단위 실시간인지 알려 줘요. 자세한 설명은 `SetLoop` 도움말을 보세요.
- `specialFlags`: 슬롯 처리 방식을 바꾸는 특수 모드 플래그예요. 기본값은 0이에요. 1을 쓰거나 더하면 슬롯이 다 쓰인 뒤에도 자동으로 비활성화되지 않고, 스케줄을 반복 실행할 때 재사용돼요. 수동 초기화 없이 스케줄이 자동 반복되게 하려면 모든 슬롯에 이 플래그를 설정해야 해요.

## 명령 슬롯
`bufferHandle`에 음수를 주면 일반 재생 슬롯이 아니라 명령 슬롯이 돼요. 그 숫자가 수행할 동작을 정하는 명령 코드예요. 타이밍 관련 동작에서는 `repetitions` 파라미터를 초 단위 `tWhen` 시간 지정으로 전용해요.

현재 정의된 명령 코드는 다음과 같아요(숫자를 더해 조합해요).

- 1: 오디오 재생(과 캡처)을 즉시 일시정지하고, 주어진 `tWhen` 목표 시각에 재개해요.
- 2: 재생 종료를 주어진 `tWhen` 목표 시각으로 (다시) 예약해요.
- 명령 코드 1이나 2를 쓸 때는 `tWhen`의 종류를 함께 지정해야 해요. +4는 `tWhen`이 `GetSecs()` 방식의 절대 시스템 시간, +8은 마지막으로 요청한 재생 시작 시각으로부터의 시간 차, +16은 마지막 실제 재생 시작 시각으로부터의 시간 차예요.
- +32(마지막으로 요청한 재생 종료 시각으로부터의 시간 차)와 +64(마지막 실제 재생 종료 시각으로부터의 시간 차)는 원문이 "Broken & Defective!!"라고 명시해요. 즉 고장 나 있어 쓸 수 없어요.

예를 들어 특정 시각에 재생을 (다시) 시작하려면 명령 코드가 1+4=5이므로 `bufferHandle`을 -5로 두고, `repetitions` 파라미터에 요청 시각을 초 단위 절대 시간으로 지정해요.

## 같이 보기
FillBuffer, Start, Stop, RescheduleStart, UseSchedule
