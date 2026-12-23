# PsychPortAudio — 고음질·고정밀 사운드 드라이버 개요

- 원문: https://psychtoolbox.org/docs/PsychPortAudio
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

PsychPortAudio는 PortAudio 사운드 라이브러리를 기반으로 만든 Psychtoolbox-3용 고정밀 사운드 드라이버예요. 다른 모든 사운드 드라이버와 기존 SND() 함수를 대체해요.

## 하위 명령 분류

- 일반 정보: Version, Verbosity, GetOpenDeviceCount, GetDevices
- 일반 설정: EngineTunables, RunMode
- 장치 설정·종료: Open, OpenSlave, Close, SetOpMode, LatencyBias, Volume
- 버퍼: FillBuffer, CreateBuffer, DeleteBuffer, RefillBuffer, SetLoop
- 재생·캡처: Start, RescheduleStart, GetStatus, GetAudioData, Stop
- 스케줄: UseSchedule(기본 maxSize=128), AddToSchedule

개요 페이지의 GetStatus 사용법은 `status = PsychPortAudio('GetStatus' pahandle);`로 적혀 있어요.
[역주] 'GetStatus'와 pahandle 사이에 쉼표가 빠진 원문 표기로 보여요.

## 주요 기능

- 잘 동작하는 하드웨어에서는 다른 드라이버보다 시작 지연이 매우 낮은 즉시 재생
- 미래의 지정 시각에 재생 시작 예약. 예를 들어 시각 자극 시작 시점에 소리 시작을 맞춰 둘 수 있고, 일부 시스템에서는 밀리초 이하 정확도가 가능해요
- 소리 시작을 기다리거나 코드 실행을 바로 이어가기
- 비동기 동작으로 배경 재생
- 무한 반복 또는 n회 반복 재생
- 복잡한 오디오 스케줄(플레이리스트) 정의와 고정밀 시작·중지·전환 제어
- 고급 오디오 믹싱, 핵심 이벤트의 타임스탬프와 상태 반환
- 8채널 사운드 카드 같은 다채널 장치, 일부 시스템에서 다채널 캡처와 전이중 캡처·재생
- 사운드 카드 여러 개를 열거해 병렬 사용
- 낮은 CPU 부하

원문은 MATLAB 사운드 기능보다 신뢰할 수 있다고 적으며 "Matlabs"라고 표기해요.
[역주] 소유격 아포스트로피가 빠진 표기로 보여요.

저지연 설정은 InitializePsychSound 도움말을, 기본 데모는 BasicSoundOutputDemo와 BasicSoundInputDemo를 보라고 안내해요. 스케줄·변조·믹싱 데모와 음성 반응 시간, 입력 장치 타이밍 측정, 오디오-시각 자극 시작 동기화 예시도 언급해요. 원문은 동기화를 "synched"라고 적어요.
[역주] synced의 비표준 표기로 보여요.

## 주의

PsychPortAudio()를 처음 호출하기 전에 반드시 InitializePsychSound를 호출해야 해요. 빠뜨리면 드라이버 초기화가 "Invalid MEX file" 오류로 실패할 수 있어요.
