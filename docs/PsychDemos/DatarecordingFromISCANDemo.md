# DatarecordingFromISCANDemo — ISCAN 아이트래커 시리얼 데이터 수집 템플릿

> 📘 원문 번역본: [DatarecordingFromISCANDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DatarecordingFromISCANDemo.md)

시리얼 포트나 USB-시리얼 변환기에 연결된 ISCAN 아이트래커의 ASCII 스트리밍 데이터를 백그라운드로 수집하고 `GetSecs()` 타임스탬프를 기록하는 템플릿 데모입니다. 최대 1시간 분량의 수신 버퍼를 할당해 실시간(`while` 루프) 또는 세션 종료 후 오프라인으로 패킷을 읽어 냅니다.

## 자주 쓰는 예시

```matlab
DatarecordingFromISCANDemo;                                % 시리얼 포트 자동 감지, 240Hz·구성 요소 2개로 수집
DatarecordingFromISCANDemo('COM5', 240, 2, 115200);        % COM5 포트와 통신 속도 지정
DatarecordingFromISCANDemo('COM5', 240, 4, 115200, '');    % 구성 요소 4개 및 추가 포트 설정 전달
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `portSpec` | 연결할 시리얼 포트 이름 (예: `'COM5'`) | 처음 찾은 시리얼 포트 자동 감지 |
| `sampleFreq` | 아이트래커 패킷 수신 빈도 (Hz) | `240` |
| `maxComponents` | 패킷당 최대 시선 샘플 구성 요소 개수 | `2` |
| `baudRate` | 시리얼 통신 속도 (Baud) | `115200` |
| `specialSettings` | `IOPort('OpenSerialPort')`에 전달할 추가 직렬 포트 설정 문자열 | 없음 (8N1, 흐름 제어 없음) |

## 주의할 점

- ISCAN DQW 소프트웨어의 `System Configuration -> Serial I/O`에서 데이터 입출력 COM 포트와 보드 속도를 맞추고 출력/입력을 활성화해야 합니다. DQW 원격 명령은 `128~255`(0x80~0xFF), 동기화 마커(`SerIn0`)는 `0~127`(0x00~0x7F) 단일 바이트로 전송하며, 시리얼 트리거 기록은 `Recording` 탭의 `Trigger`를 `Serial`로 지정합니다.
- 정확한 타임스탬프와 저지연 수신을 위해서는 OS 시리얼 포트 설정(`IOPort OpenSerialPort?` 참고)과 연결 장비의 패킷 형식에 맞게 템플릿 코드를 수정해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DatarecordingFromISCANDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DatarecordingFromISCANDemo](https://psychtoolbox.org/docs/DatarecordingFromISCANDemo) · 확인: 2026-12-26 · 관련: [DatarecordingFromSerialPortDemo](DatarecordingFromSerialPortDemo.md), [IOPort-OpenSerialPort](../PsychHardware/IOPort-OpenSerialPort.md), [IOPort](../PsychHardware/IOPort.md), [GetSecs](../PsychBasic/GetSecs.md)</sub>
