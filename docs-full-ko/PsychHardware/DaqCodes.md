# DaqCodes — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqCodes
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqCodes — USB-1208FS·1608FS·1024LS 펌웨어 명령 코드표](../../docs/PsychHardware/DaqCodes.md)

---

##### > Psychtoolbox > PsychHardware > Daq

### USB-1208FS Daq 명령 코드

| 16진수 | 10진수 | 함수 | 설명 |
|---|---|---|---|
| `0x10` | `16` | `DaqAIn` | 아날로그 입력 읽기 |
| `0x11` | `17` | `DaqAInScan` | 클록 동기화 아날로그 입력 읽기 |
| `0x12` | `18` | `DaqAInStop` | 입력 스캔 중지 |
| `0x13` | `19` | `DaqALoadQueue` | 채널 이득 설정 |
| `0x14` | `20` | `DaqAOut` | 아날로그 출력 쓰기 |
| `0x15` | `21` | `DaqAOutScan` | 클록 동기화 아날로그 출력 쓰기 |
| `0x16` | `22` | `DaqAOutStop` | 출력 스캔 중지 |
| `0x01` | `1` | `DaqDConfigPort` | 디지털 포트 구성 |
| `0x03` | `3` | `DaqDIn` | 디지털 포트 읽기 |
| `0x04` | `4` | `DaqDOut` | 디지털 포트 쓰기 |
| `0x40` | `64` | `DaqBlinkLED` | LED 점멸 |
| `0x20` | `32` | `DaqCInit` | 카운터 초기화 |
| `0x21` | `33` | `DaqCIn` | 카운터 읽기 |
| `0x46` | `70` | `DaqGetAll` | 모든 아날로그 및 디지털 입력 값 읽기 |
| `0x44` | `68` | `DaqGetStatus` | 장치 상태 읽기 |
| `0x41` | `65` | `DaqReset` | 장치 리셋 |
| `0x45` | `69` | `DaqSetCal` | CAL 출력 설정 |
| `0x43` | `67` | `DaqSetSync` | 동기화(sync) 구성 |
| `0x42` | `66` | `DaqSetTrigger` | 외부 트리거 구성 |
| `0x30` | `48` | `DaqMemRead` | 메모리 읽기 |
| `0x31` | `49` | `DaqMemWrite` | 메모리 쓰기 |
| `0x55` | `85` | `DaqReadCode` | 프로그램 메모리 읽기 |
| `0x50` | `80` | `DaqPrepareDownload` | 프로그램 메모리 다운로드 준비 |
| `0x51` | `81` | `DaqWriteCode` | 프로그램 메모리 쓰기 |
| `0x53` | `83` | `DaqWriteSerialNumber` | 장치에 새 일련번호 쓰기 |

관련 항목: `Daq`, `DaqFunctions`, `DaqPins`

### USB-1608FS 명령 코드

겹치는 모든 코드가 동일하므로 나머지 코드도 같다고 가정할 수 있습니다. 다만 아날로그 출력 포트가 없으므로 `DaqAOut`, `DaqAOutScan`, `DaqAOutStop`에 해당하는 코드(`20`, `21`, `22`)는 없습니다.

| 16진수 | 10진수 | 함수 | 설명 |
|---|---|---|---|
| `0x01` | `1` | `DaqDConfigPort` | 디지털 포트 구성 |
| `0x02` | `2` | `DaqDConfigPortBit` | 개별 디지털 포트 비트 구성 |
| `0x03` | `3` | `DaqDIn` | 디지털 포트 읽기 |
| `0x04` | `4` | `DaqDOut` | 디지털 포트 쓰기 |
| `0x05` | `5` | `DaqDReadBit` | 디지털 포트 비트 읽기 |
| `0x06` | `6` | `DaqDWriteBit` | 디지털 포트 비트 쓰기 |
| `0x10` | `16` | `DaqAIn` | 아날로그 입력 채널 읽기 |
| `0x11` | `17` | `DaqAInScan` | 아날로그 채널 스캔 |
| `0x12` | `18` | `DaqAInStop` | 입력 스캔 중지 |
| `0x13` | `19` | `DaqALoadQueue` | 채널/이득 큐 로드 |
| `0x20` | `32` | `DaqCInit` | 카운터 초기화 |
| `0x21` | `33` | `DaqCIn` | 카운터 읽기 |
| `0x30` | `48` | `DaqMemRead` | 메모리 읽기 |
| `0x31` | `49` | `DaqMemWrite` | 메모리 쓰기 |
| `0x40` | `64` | `DaqBlinkLED` | LED 점멸 |
| `0x41` | `65` | `DaqReset` | USB 인터페이스 리셋 |
| `0x42` | `66` | `DaqSetTrigger` | 외부 트리거 구성 |
| `0x43` | `67` | `DaqSetSync` | 동기화 입출력 구성 |
| `0x44` | `68` | `DaqGetStatus` | 장치 상태 조회 |
| `0x45` | `69` | `DaqSetCal` | 보정 출력 설정 |
| `0x46` | `70` | `DaqGetAll` | 모든 아날로그 및 디지털 입력 값 조회 |
| `0x50` | `80` | `DaqPrepareDownload` | 프로그램 메모리 다운로드 준비 |
| `0x51` | `81` | `DaqWriteCode` | 프로그램 메모리 쓰기 |
| `0x52` | `82` | *(미작성)* | 프로그램 메모리 체크섬 반환 |
| `0x53` | `83` | `DaqWriteSerialNumber` | 장치에 새 일련번호 쓰기 |
| `0x54` | `84` | *(미작성)* | 프로그램 메모리 업데이트 |
| `0x55` | `85` | `DaqReadCode` | 프로그램 메모리 읽기 |

### USB-1024LS 및 유사 장치 명령 코드

1x08 시리즈와는 상당히 다릅니다. 특이사항으로 이 장치들은 인터럽트 엔드포인트 0 전송을 사용하므로 `reportId`가 항상 `0`이어야 합니다. 같은 이유로 출력 리포트는 길이가 항상 8바이트여야 하며, 그보다 짧으면 패딩(padding)을 채워야 합니다! 장치의 포트 C는 하위 포트(`low`)와 상위 포트(`high`) 두 개의 포트로 취급되므로 다루기가 다소 까다로울 수 있습니다.

이 정보는 Warren Jasper(`<wjasper@tx.ncsu.edu>`)가 작성한 GPL 크로스 플랫폼 무료 HID 장치 라이브러리 `libhid`의 서브루틴 파일 `usb-1024LS.h` 및 `.c`에 포함된 코드와 명령 코드를 기반으로 합니다. 실제 장치에서는 아직 테스트하지 않았습니다! (MK)

| 16진수 | 10진수 | 함수 | 설명 |
|---|---|---|---|
| `0x0d` | `13` | `DaqDConfigPort` | 디지털 포트 구성 (`portid`: `portA = 0x1`, `portB = 0x4`, `portClow = 0x8`, `portCHi = 0x2`) |
| `0x03` | `3` | `DaqDIn` | 디지털 포트 읽기 |
| `0x01` | `1` | `DaqDOut` | 디지털 포트 쓰기 |
| `0x02` | `2` | `DaqDReadBit` | 디지털 포트 비트 읽기 *(미작성)* |
| `0x03` | `3` | `DaqDWriteBit` | 디지털 포트 비트 쓰기 *(미작성)* |
| `0x0b` | `11` | `DaqBlinkLED` | LED 점멸 |
| `0x11` | `17` | `DaqReset` | USB 인터페이스 리셋 *(미작성)* |
| `0x05` | `5` | `DaqCInit` | 카운터 초기화 |
| `0x04` | `4` | `DaqCIn` | 카운터 읽기 |
| `0x0a` | `10` | `DaqWriteCode` | 프로그램 메모리 쓰기 *(미작성)* |
| `0x09` | `9` | `DaqReadCode` | 프로그램 메모리 읽기 *(미작성)* |
| `0x0c` | `12` | `DaqWriteSerialNumber` | 장치에 새 일련번호 쓰기 *(미작성)* |

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqCodes.m`
