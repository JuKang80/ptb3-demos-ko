# ReceivingTriggerFromSerialPortDemo — 시리얼 포트 비동기 트리거 수집 템플릿

> 📘 원문 번역본: [ReceivingTriggerFromSerialPortDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ReceivingTriggerFromSerialPortDemo.md)

시리얼 포트나 USB-시리얼 변환기에 연결된 외부 연구 장비(fMRI·TMS·MEG·EEG 등)의 트리거를 백그라운드에서 비동기 수집하고 `GetSecs()` 타임스탬프를 기록하는 템플릿 데모입니다. 최대 1시간 연속 기록용 수신 버퍼를 할당한 뒤 실시간 루프 또는 세션 종료 후 오프라인으로 트리거를 읽어 들입니다.

## 자주 쓰는 예시

```matlab
ReceivingTriggerFromSerialPortDemo;                       % 자동 감지 포트·120 Hz·115200 bps로 실행
ReceivingTriggerFromSerialPortDemo(120, 115200, 'COM5');  % COM5 포트를 지정해 트리거 수신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `sampleFreq` | 외부 트리거 장치의 최대 송신 주파수(Hz) | `120` |
| `baudRate` | 시리얼 통신 보드 속도(bps, 기본 8N1·흐름 제어 없음) | `115200` |
| `portSpec` | 연결할 시리얼 포트 이름(예: `'COM5'`) | 첫 번째 포트 자동 감지 |
| `specialSettings` | `IOPort('OpenSerialPort')`에 전달할 추가 시리얼 설정 문자열 | 없음(8N1·흐름 제어 없음) |

## 주의할 점

- 정확한 타임스탬프와 저지연 수신을 위해서는 OS와 드라이버의 시리얼 포트 설정을 올바르게 구성해야 하며, 세부 옵션은 `IOPort OpenSerialPort` 도움말과 Psychtoolbox 포럼(예: 메시지 9873)을 참고합니다.
- 실제 실험에 적용할 때는 이 템플릿 코드를 장비 프로토콜과 과제 흐름에 맞게 수정해 사용합니다. 파일 위치는 `Psychtoolbox/PsychDemos/ReceivingTriggerFromSerialPortDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ReceivingTriggerFromSerialPortDemo](https://psychtoolbox.org/docs/ReceivingTriggerFromSerialPortDemo) · 확인: 2026-12-26 · 관련: [IOPort](../PsychHardware/IOPort.md), [IOPort-OpenSerialPort](../PsychHardware/IOPort-OpenSerialPort.md), [GetSecs](../PsychBasic/GetSecs.md)</sub>
