# ReceivingTriggerFromSerialPortDemo — 시리얼 포트 비동기 트리거 수집 템플릿

- 원문: https://psychtoolbox.org/docs/ReceivingTriggerFromSerialPortDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`ReceivingTriggerFromSerialPortDemo([sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])`

시리얼 포트에서 비동기로 트리거를 수집하고 타임스탬프를 찍는 템플릿 PsychDemos 데모예요. 시리얼 포트나 USB-시리얼 변환기에 연결된 외부 트리거 장치에서 효율적으로 트리거를 기록하는 방법을 보여 줘요. 장치는 최대 `sampleFreq` Hz 속도로 트리거 바이트를 보낸다고 가정해요. 전형적인 장치는 fMRI / TMS / MEG / EEG 시스템이나 다른 연구 장비예요.

데모는 처음 찾은 시리얼 포트, 또는 선택적으로 `portSpec` 파라미터로 준 포트(예: `COM5`)에 연결해요. `baudRate` 보드 속도로 연결하는데, 기본값은 흐름 제어 없이 데이터 비트 8개, 정지 비트 1개, 패리티 없음이고, 선택 인자 `specialSettings` 문자열로 임의 설정을 줄 수 있어요(가능한 파라미터는 IOPort OpenSerialPort 온라인 도움말 참조).

그다음 최대 1시간 연속 기록용 수신 버퍼 공간을 할당하고 데이터의 백그라운드 기록을 시작해요. 트리거는 여기 메인 while 루프처럼 실시간으로 읽어 내거나, 세션 끝에 오프라인으로 읽을 수 있어요. 각 트리거에는 수신된 때의 `GetSecs()` 타임스탬프가 붙어요.

물론 이 데모 코드를 이해하고 필요에 맞게 바꿔야 해요. 정확한 타임스탬프와 낮은 지연의 데이터 수신을 위해서는 시리얼 포트를 제대로 설정해야 해요. 그 주제에 대한 글은 Psychtoolbox 포럼에서 검색해 보세요(예: 메시지 9873).

파일 위치는 `Psychtoolbox/PsychDemos/ReceivingTriggerFromSerialPortDemo.m`이에요.

[역주] 원문의 "receivebufferspace"는 띄어쓰기 없이 붙은 표기이고, "OpenSerialPort?"의 물음표는 링크 표기로 보여요.
