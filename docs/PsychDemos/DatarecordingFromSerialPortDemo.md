# DatarecordingFromSerialPortDemo — 시리얼 포트 비동기 데이터 수집 템플릿

> 📘 원문 번역본: [DatarecordingFromSerialPortDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DatarecordingFromSerialPortDemo.md)

시리얼 포트나 USB-시리얼 변환기에 연결된 외부 장치(아이트래커, 데이터 수집 장치 등)의 스트리밍 패킷을 비동기 백그라운드로 기록하고 첫 바이트 수신 시각의 `GetSecs()` 타임스탬프를 붙이는 템플릿 데모입니다.

## 자주 쓰는 예시

```matlab
DatarecordingFromSerialPortDemo;                                % 기본값(15바이트, LF 종료, 120Hz)으로 수집
DatarecordingFromSerialPortDemo(15, 10, 120, 115200, 'COM5');   % COM5 포트와 통신 속도 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `maxReadQuantum` | 패킷당 최대 바이트 수 (짧은 패킷은 이 크기에 맞춰 0으로 채움) | `15` |
| `lineTerminator` | 패킷 끝을 나타내는 ASCII/바이트 구분 코드 | `10` (LF) |
| `sampleFreq` | 패킷 스트리밍 빈도 (Hz) | `120` |
| `baudRate` | 시리얼 통신 속도 (Baud) | `115200` |
| `portSpec` | 연결할 시리얼 포트 이름 (예: `'COM5'`) | 처음 찾은 시리얼 포트 자동 감지 |
| `specialSettings` | `IOPort('OpenSerialPort')`에 전달할 추가 직렬 포트 설정 문자열 | 없음 (8N1, 흐름 제어 없음) |

## 주의할 점

- 최대 1시간 연속 기록용 수신 버퍼를 할당하며, 패킷은 메인 `while` 루프에서 실시간으로 읽거나 세션 종료 후 오프라인으로 한꺼번에 읽을 수 있습니다.
- 기본 설정은 단순 장치용 출발점이므로 연결 장비 프로토콜에 맞게 코드를 수정해야 하며, 정밀한 타임스탬프와 저지연 수신을 위해 `IOPort OpenSerialPort?` 도움말을 참고해 시리얼 포트를 올바르게 설정해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DatarecordingFromSerialPortDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DatarecordingFromSerialPortDemo](https://psychtoolbox.org/docs/DatarecordingFromSerialPortDemo) · 확인: 2026-12-26 · 관련: [DatarecordingFromISCANDemo](DatarecordingFromISCANDemo.md), [IOPort-OpenSerialPort](../PsychHardware/IOPort-OpenSerialPort.md), [IOPort](../PsychHardware/IOPort.md), [GetSecs](../PsychBasic/GetSecs.md)</sub>
