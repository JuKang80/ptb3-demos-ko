# DatarecordingFromSerialPortDemo — 시리얼 포트 비동기 데이터 수집 템플릿

- 원문: https://psychtoolbox.org/docs/DatarecordingFromSerialPortDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`DatarecordingFromSerialPortDemo([maxReadQuantum=15][, lineTerminator=10][, sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])`

시리얼 포트에서 비동기로 데이터를 수집하고 타임스탬프를 찍는 템플릿 PsychDemos 데모예요. 시리얼 포트나 USB-시리얼 변환기에 연결된 외부 장치의 데이터를 효율적으로 기록하는 방법을 보여 줘요. 장치는 최대 `maxReadQuantum` 바이트 패킷을 스트리밍하고, 각 패킷은 특수 ASCII 또는 바이트 코드 `lineTerminator`로 끝나며, 패킷은 `sampleFreq` Hz 속도로 흘러온다고 가정해요. 전형적인 후보는 시리얼 포트 데이터 수집 장치나 아이트래커예요.

데모는 처음 찾은 시리얼 포트, 또는 선택적으로 `portSpec` 파라미터로 준 포트(예: `COM5`)에 연결해요. `baudRate` 보드 속도로 연결하는데, 기본값은 흐름 제어 없이 데이터 비트 8개, 정지 비트 1개, 패리티 없음이고, 선택 인자 `specialSettings` 문자열로 임의 설정을 줄 수 있어요(가능한 파라미터는 IOPort OpenSerialPort 온라인 도움말 참조).

그다음 최대 1시간 연속 기록용 수신 버퍼 공간을 할당하고 데이터의 백그라운드 기록을 시작해요. 데이터 패킷은 여기 메인 while 루프처럼 실시간으로 읽어 내거나, 세션 끝에 오프라인으로 읽을 수 있어요. 각 패킷은 `maxReadQuantum` 바이트 크기가 되도록 채워져요(짧은 패킷에는 0이 추가돼요). 각 패킷에는 패킷의 첫 바이트가 수신된 때의 `GetSecs()` 타임스탬프가 함께 와요.

물론 이 데모 코드를 이해하고 필요에 맞게 바꿔야 해요. 뭘 연결할지는 모르지만, 기본 파라미터 설정은 아이트래커 같은 단순 장치에서는 동작할 수 있어요. 정확한 타임스탬프와 낮은 지연의 데이터 수신을 위해서는 시리얼 포트를 제대로 설정해야 해요. 그 주제에 대한 글은 Psychtoolbox 포럼에서 검색해 보세요(예: 메시지 9873).

파일 위치는 `Psychtoolbox/PsychDemos/DatarecordingFromSerialPortDemo.m`이에요.

[역주] 원문의 "receivebufferspace"와 "Datapackets"는 띄어쓰기 없이 붙은 표기이고, "OpenSerialPort?"의 물음표는 링크 표기로 보여요.
