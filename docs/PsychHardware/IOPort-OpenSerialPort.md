# IOPort('OpenSerialPort') — 시리얼 포트 열기

> 📘 원문 번역본: [IOPort('OpenSerialPort') — 원문 충실 번역](../../docs-full-ko/PsychHardware/IOPort-OpenSerialPort.md)

시리얼 포트(USB-시리얼 포함) 장치를 열고 통신에 사용할 핸들을 반환합니다.

## 자주 쓰는 예시

```matlab
[portHandle, errMsg] = IOPort('OpenSerialPort', 'COM3', 'BaudRate=115200 ReceiveTimeout=0.5');
% 시리얼 통신 수행
IOPort('Close', portHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | 장치 이름 또는 경로(Windows `'COM1'`, macOS `'/dev/cu.usbserial-...'`, Linux `'/dev/ttyUSB0'` 등) | 필수 |
| `configString` | 공백 등으로 구분한 `paramName=paramValue` 쌍(`BaudRate=9600`, `Parity=None`, `DataBits=8`, `StopBits=1`, `FlowControl=None`, `InputBufferSize=4096`, `ReceiveTimeout=1.0`, `StartBackgroundRead`, `ReadFilterFlags` 등) | 운영체제·드라이버 기본값 |
| `handle` *(반환)* | 열린 시리얼 포트 핸들(`Verbosity`가 `0`이고 실패하면 음수 반환) | — |
| `errmsg` *(반환)* | 성공 시 빈 문자열, 실패 시 오류 설명 문자열 | — |

## 주의할 점

- `configString`에서 등호(`=`) 주변에 공백을 넣지 말고 대소문자를 정확히 맞춰야 합니다. 알 수 없거나 현재 OS가 지원하지 않는 옵션은 오류 없이 무시됩니다.
- `StartBackgroundRead=readGranularity`를 켜면 `InputBufferSize`가 `readGranularity`의 정수배여야 하며, `ReceiveTimeout=0`은 타임아웃을 꺼 블로킹 읽기가 무한 대기할 수 있습니다.
- `ReadFilterFlags`로 CMU/PST 응답 박스 필터(`1`, `readGranularity=9` 권장), CR·LF 제거(`2`), 비동기 줄 버퍼링(`4`, 첫 바이트 타임스탬프)을 활성화할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/IOPort-OpenSerialPort](https://psychtoolbox.org/docs/IOPort-OpenSerialPort) · 확인: 2026-12-23 · 관련: [IOPort](IOPort.md), [IOPort('ConfigureSerialPort')](IOPort-ConfigureSerialPort.md), [IOPort('Write'/'Read')](IOPort-Write-Read.md), [IOPort('Close')](IOPort-Close.md), [IOPort('CloseAll')](IOPort-CloseAll.md)</sub>
