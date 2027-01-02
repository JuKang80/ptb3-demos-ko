# IOPort('ConfigureSerialPort') — 열린 시리얼 포트 옵션 설정 및 변경

> 📘 원문 번역본: [IOPort('ConfigureSerialPort') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-ConfigureSerialPort.md)

이미 열려 있는 `IOPort` 시리얼 포트 장치에 `paramName=paramValue` 형식의 설정 문자열을 적용해 통신 옵션을 설정하거나 재설정합니다.

## 자주 쓰는 예시

```matlab
portHandle = IOPort('OpenSerialPort', portName);
IOPort('ConfigureSerialPort', portHandle, 'BaudRate=115200 ReceiveTimeout=0.5');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `IOPort('OpenSerialPort')`로 얻은 시리얼 포트 핸들 | 필수 |
| `configString` | 공백 등으로 구분한 `paramName=paramValue` 쌍의 설정 문자열 | 필수 |

## 주의할 점

- 모든 설정에는 합리적인 기본값이 있으며, 현재 운영체제가 지원하지 않는 설정 항목은 자동으로 무시됩니다.
- 지정 가능한 전체 파라미터 목록(`BaudRate`, `DataBits`, `Parity`, `StopBits`, 백그라운드 읽기 등)은 `IOPort('OpenSerialPort?')` 도움말에서 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-ConfigureSerialPort](https://psychtoolbox.org/docs/IOPort-ConfigureSerialPort) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('OpenSerialPort')](IOPort-OpenSerialPort.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md), [IOPort('Close')](IOPort-Close.md)</sub>
