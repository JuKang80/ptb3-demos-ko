# IOPort — 범용 포트 입출력 드라이버 개요

- 원문: https://psychtoolbox.org/docs/IOPort
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

IOPort는 범용 포트 입출력을 위한 Psychtoolbox 드라이버예요.

## 하위 명령 목록

- 일반 정보: `version = IOPort('Version')`, `oldlevel = IOPort('Verbosity' [, level])`
- 모든 입출력 포트 공통: `IOPort('Close', handle)`, `IOPort('CloseAll')`, `[nwritten, when, errmsg, prewritetime, postwritetime, lastchecktime] = IOPort('Write', handle, data [, blocking=1])`, `IOPort('Flush', handle)`, `[data, when, errmsg] = IOPort('Read', handle [, blocking=0] [, amount])`, `navailable = IOPort('BytesAvailable', handle)`, `IOPort('Purge', handle)`
- 시리얼 포트 전용: `[handle, errmsg] = IOPort('OpenSerialPort', port [, configString])`, `IOPort('ConfigureSerialPort', handle, configString)`

IOPort는 시리얼 포트(USB 경유 시리얼 포함), 병렬 포트, 네트워크 포트, 특수 디지털 입출력 박스 같은 입출력 하드웨어를 정밀하게 제어하는 MEX 파일이에요. 목표는 이런 장치들에 통일된 크로스플랫폼 인터페이스를 제공하는 거예요. 예를 들어 트리거 신호를 보내는 단계는 장치마다 메커니즘이 달라도 코드에서는 한 번만 작성하면 되게 하려는 거예요. 자극 시작 시점에 맞춰 자동으로 트리거를 보내는 경우도 예로 들어요.

다만 현재 구현은 컴퓨터 시리얼 포트 접근에 대한 통일 지원만 제공해요. 다른 기능과 장치 종류는 이후 릴리스에 추가될 예정이라고 적어요.

## 사용법

`IOPort`를 입력하면 함수 목록이 나오고, 특정 함수는 뒤에 물음표를 붙여 설명을 봐요. 예로 `IOPort('OpenSerialPort?')`와 `IOPort OpenSerialPort?` 두 형태가 같아요.
