# IOPort — 범용 포트 입출력 드라이버 개요

> 📘 원문 번역본: [IOPort — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort.md)

시리얼 포트(USB-시리얼 포함) 등 입출력 하드웨어를 크로스플랫폼으로 정밀하게 제어하는 Psychtoolbox MEX 드라이버입니다.

## 자주 쓰는 예시

```matlab
IOPort                              % 전체 하위 명령 목록 출력
IOPort('OpenSerialPort?')           % 특정 하위 명령 도움말 조회
portHandle = IOPort('OpenSerialPort', 'COM3', 'BaudRate=115200');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subfunction` | 하위 명령(`'OpenSerialPort'`, `'ConfigureSerialPort'`, `'Write'`, `'Read'`, `'BytesAvailable'`, `'Flush'`, `'Purge'`, `'Close'`, `'CloseAll'`, `'Verbosity'`, `'Version'`) | 전체 하위 명령 목록 출력 |
| `varargin` | 선택한 하위 명령에 전달할 포트 핸들·데이터·설정 문자열 | 명령별 기본값 |

## 주의할 점

- 시리얼·병렬·네트워크·디지털 I/O 박스에 통일된 인터페이스를 제공하는 것이 목표이며, 현재 구현은 시리얼 포트 접근을 중심으로 지원합니다.
- `IOPort('OpenSerialPort?')`와 `IOPort OpenSerialPort?` 두 형식으로 각 하위 명령의 상세 도움말을 바로 조회할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort](https://psychtoolbox.org/docs/IOPort) · 확인: 2026-12-23 · 관련: [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [IOPort('ConfigureSerialPort')](IOPort-ConfigureSerialPort.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md), [IOPort('BytesAvailable')](IOPort-BytesAvailable.md), [IOPort('Close')](IOPort-Close.md), [IOPort('CloseAll')](IOPort-CloseAll.md)</sub>
