# DaqFunctions — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqFunctions
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqFunctions — Daq Toolbox 전체 함수 목록](../../docs/PsychHardware/DaqFunctions.md)

---

##### > Psychtoolbox > PsychHardware > Daq

Daq Toolbox의 함수 목록입니다.

### 아날로그 입출력 명령 (Analog input/output commands)

- `DaqAIn`: 아날로그 입력 읽기
- `DaqAInScan`: 아날로그 채널 스캔
- `DaqAInStop`: 입력 스캔 중지
- `DaqAInScanBegin`: 샘플링 시작
- `DaqAInScanContinue`: 샘플링 계속 — macOS에서 `PsychHID`로 데이터 전송
- `DaqAInScanEnd`: 샘플링 종료 — 데이터 반환
- `DaqALoadQueue`: 채널 이득 설정
- `DaqAOut`: 아날로그 출력 쓰기
- `DaqAOutScan`: 클록 동기화 아날로그 출력
- `DaqAOutStop`: 출력 스캔 중지

### 디지털 입출력 명령 (Digital input/output commands)

- `DaqDConfigPort`: 디지털 포트 구성
- `DaqDIn`: 디지털 포트 읽기
- `DaqDOut`: 디지털 포트 쓰기
- `DaqDConfigPortBit`: 개별 포트 비트 구성
- `DaqDReadBit`: 디지털 포트에서 단일 비트 읽기
- `DaqDWriteBit`: 디지털 포트에 단일 비트 쓰기

### 기타 명령 (Miscellaneous commands)

- `DaqDeviceIndex`: 장치 참조(들) 조회
- `DaqFind`: 장치가 정확히 하나 연결된 경우에만 `DeviceIndex` 반환
- `DaqBlinkLED`: LED 점멸
- `DaqCInit`: 카운터 초기화
- `DaqCIn`: 카운터 읽기
- `DaqGetAll`: 모든 아날로그 및 디지털 입력 값 조회
- `DaqGetStatus`: 장치 상태 조회
- `DaqReset`: 장치 리셋
- `DaqSetCal`: CAL 출력 설정
- `DaqCalibrateAIn`: 1608 전용 — 보정 데이터 측정 및 저장
- `DaqSetSync`: 동기화(sync) 구성
- `DaqSetTrigger`: 외부 트리거 구성

### 메모리 명령 (Memory commands)

- `DaqMemRead`: 메모리 읽기
- `DaqMemWrite`: 메모리 쓰기
- `DaqReadCode`: 프로그램 메모리 읽기
- `DaqPrepareDownload`: 프로그램 메모리 다운로드 준비
- `DaqWriteCode`: 프로그램 메모리 쓰기
- `DaqWriteSerialNumber`: 장치에 새 일련번호 쓰기

관련 항목: `Daq`, `DaqTest`, `DaqPins`, `DaqCalls`, `DaqCodes`, `DaqDeviceIndex`, `DaqDIn`, `DaqDOut`, `DaqAIn`, `DaqAOut`, `DaqAInScan`, `DaqAOutScan`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqFunctions.m`
