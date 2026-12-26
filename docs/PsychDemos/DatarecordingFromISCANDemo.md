# DatarecordingFromISCANDemo — ISCAN 아이트래커 시리얼 데이터 수집 템플릿

- 원문: https://psychtoolbox.org/docs/DatarecordingFromISCANDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (DQW 설정 인용 포함, 설명으로 재구성)

시리얼 포트에서 비동기로 데이터를 수집하고 타임스탬프를 찍는 템플릿 PsychDemos 데모예요.

`DatarecordingFromSerialPortDemo([portSpec=auto-detect][, sampleFreq=240][maxComponents=2][, baudRate=115200][, specialSettings=None])`

[역주] 원문 호출 구문의 함수명은 DatarecordingFromISCANDemo가 아니라 DatarecordingFromSerialPortDemo로 적혀 있고, `[maxComponents=2]` 앞에는 쉼표가 없어요. 실제 호출명은 미확인이에요.

시리얼 포트나 USB-시리얼 변환기에 연결된 ISCAN 아이트래커의 데이터를 효율적으로 기록하는 방법을 보여 줘요. 장치는 ASCII 스트리밍 모드로 최대 `maxComponents`개의 시선 샘플 구성 요소를 담은 패킷을 스트리밍한다고 가정해요.

데모는 처음 찾은 시리얼 포트, 또는 선택적으로 `portSpec` 파라미터로 준 포트(예: `COM5`)에 연결해요. `baudRate` 보드 속도로 연결하는데, 기본값은 흐름 제어 없이 데이터 비트 8개, 정지 비트 1개, 패리티 없음이고, 선택 인자 `specialSettings` 문자열로 임의 설정을 줄 수 있어요(가능한 파라미터는 IOPort OpenSerialPort 온라인 도움말 참조).

그다음 최대 1시간 연속 기록용 수신 버퍼 공간을 할당하고 데이터의 백그라운드 기록을 시작해요. 데이터 패킷은 여기 메인 while 루프처럼 실시간으로 읽어 내거나, 세션 끝에 오프라인으로 읽을 수 있어요. 각 패킷은 `maxReadQuantum` 바이트 크기가 되도록 채워져요(짧은 패킷에는 0이 추가돼요). 각 패킷에는 패킷의 첫 바이트가 수신된 때의 `GetSecs()` 타임스탬프가 함께 와요.

[역주] 원문의 "receivebufferspace"와 "Datapackets"는 띄어쓰기 없이 붙은 표기이고, "OpenSerialPort?"의 물음표는 링크 표기로 보여요. `maxReadQuantum`은 위 호출 구문에 없어요.

물론 이 데모 코드를 이해하고 필요에 맞게 바꿔야 해요. 뭘 연결할지는 모르지만, 기본 파라미터 설정은 아이트래커 같은 단순 장치에서는 동작할 수 있어요. 정확한 타임스탬프와 낮은 지연의 데이터 수신을 위해서는 시리얼 포트를 제대로 설정해야 해요. 그 주제에 대한 글은 Psychtoolbox 포럼에서 검색해 보세요(예: 메시지 9873).

ISCAN DQW 소프트웨어에서는 다음 설정을 해야 해요(ISCAN 소프트웨어 문서 인용).

DQW에서 시리얼 출력을 켜려면 "System Configuration" 대화상자에서 "Serial I/O" 탭을 고르세요. 사용 가능한 COM 채널 중 "Data I/O"로 쓸 COM 포트를 지정하고, 수신 시스템에 맞는 보드 속도를 정하고, "Output"을 활성으로 고르세요. "OK"를 눌러 시스템 구성 변경을 등록하세요. "Auxiliary Output Controls" 패널이 DQW 화면 왼쪽 아래에 나타날 때까지 "Options" 버튼을 누르세요. 그다음 "Serial" 탭이 앞에 있지 않으면 누르세요. 선호에 따라 출력 유형으로 "Raw Binary"나 "Raw ASCII"를 고르세요. 파라미터가 여섯 개씩 든 파라미터 뱅크 두 개로, 데이터 샘플마다 최대 12개 파라미터를 출력할 수 있어요. 시작하려면 "Param Bank" 1을 고르고 채널(01 -> 06)을 원하는 파라미터로 채우세요. 각 채널 오른쪽의 "…" 버튼을 눌러 열리는 팝업 목록에서 고르면 돼요. 채널을 순서대로 채우고, 데이터 전송 시간을 줄이려면 쓰지 않는 채널에는 파라미터 "……………."가 선택돼 있는지 확인하세요. 파라미터가 6개를 넘으면 "Param Bank" 2를 골라 위와 같이 채널 07 -> 12를 채우세요. 위 단계를 마치면 "Track Active"가 켜져 있을 때마다 시스템 데이터 샘플마다 지정한 COM 포트로 데이터 패킷이 출력돼요. 데이터 패킷은 채널 순서(01 -> 12)대로 지정한 파라미터의 비어 있지 않은 채널 데이터 값들로 이뤄져요.

DQW에서 시리얼 입력을 켜려면 "System Configuration" 대화상자에서 "Serial I/O" 탭을 고르세요. 사용 가능한 COM 채널 중 "Data I/O"로 쓸 COM 포트를 지정하고, 원격 데이터 송신 시스템에 맞는 보드 속도를 정하고, "Input"을 활성으로 고르세요. "OK"를 눌러 시스템 구성 변경을 등록하세요. 위 단계를 마치면 DQW 시스템은 원격 소스에서 시리얼 명령을 받을 준비가 돼요. 모든 DQW 원격 시리얼 명령은 128과 255 사이(80 -> FF Hex)의 단일 바이트예요. "Track Active"가 켜져 있을 때마다 DQW 시스템은 0과 127 사이(00과 7F Hex)의 단일 시리얼 바이트를 동기화 데이터 마커로 받아 기록할 수 있어요. 이 바이트는 DQW 프로그램에서 표시나 기록용 파라미터 선택이 이뤄지는 곳마다 파라미터 "SerIn0"으로 표시돼요. 시리얼 포트로 데이터 기록을 트리거하려면 DQW "System Configuration" 대화상자에서 ?Recording? 탭을 고르고 기록 ?Trigger?를 ?Serial.?로 설정하세요.

[역주] 원문의 `?Recording?`, `?Trigger?`, `?Serial.?` 물음표는 따옴표가 깨진 표기로 보여요.

이걸 알아낸 Sebastian Moeller에게 감사해요.

파일 위치는 `Psychtoolbox/PsychDemos/DatarecordingFromISCANDemo.m`이에요.
