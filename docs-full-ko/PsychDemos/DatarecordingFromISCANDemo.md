# DatarecordingFromISCANDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DatarecordingFromISCANDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DatarecordingFromISCANDemo — ISCAN 아이트래커 시리얼 데이터 수집 템플릿](../../docs/PsychDemos/DatarecordingFromISCANDemo.md)

---

##### > Psychtoolbox > PsychDemos

시리얼 포트(serial port)로부터 비동기 데이터 수집 및 타임스탬프 기록을 수행하기 위한 템플릿입니다.

```matlab
DatarecordingFromSerialPortDemo([portSpec=auto-detect][, sampleFreq=240][maxComponents=2][, baudRate=115200][, specialSettings=None])
```

이 데모는 시리얼 포트 또는 USB-시리얼 변환기에 연결된 ISCAN 아이트래커로부터 효율적으로 데이터를 기록하는 방법을 보여 줍니다. 장치는 ASCII 스트리밍 모드에서 최대 `maxComponents`개의 시선 샘플 성분으로 구성된 패킷 단위로 데이터를 스트리밍한다고 가정합니다.

이 데모는 처음 발견된 시리얼 포트 또는 선택적으로 `portSpec` 매개변수로 지정한 포트(예: `'COM5'`)에 연결합니다. 통신 속도(baudrate) `baudRate` 보(Baud)로 연결되며, 기본값은 흐름 제어 없음(without flow-control), 8 데이터 비트, 1 정지 비트, 패리티 없음(no parity)이지만 선택 문자열 `specialSettings`를 통해 임의의 설정을 지정할 수 있습니다(가능한 매개변수는 `IOPort OpenSerialPort?` 온라인 도움말 참조).

그다음 중단 없이 최대 1시간 분량을 기록할 수 있는 수신 버퍼 공간을 할당하고, 백그라운드 데이터 기록을 시작합니다.

데이터 패킷은 여기의 주 `while` 루프에서 시연하듯이 실시간으로 읽어 내거나, 세션이 끝난 뒤 오프라인으로 읽을 수 있습니다. 각 패킷은 `maxReadQuantum` 바이트 크기로 패딩(padding)됩니다(더 짧은 패킷에는 0이 추가됨). 각 패킷에는 패킷의 첫 번째 바이트가 수신된 시점의 `GetSecs()` 타임스탬프가 함께 제공됩니다.

물론 이 데모의 코드를 이해한 뒤 자신의 필요에 맞게 수정해야 합니다. 어떤 종류의 장치를 연결할지는 알 수 없지만, 기본 매개변수 설정이 아이트래커 같은 일부 단순한 장치에서는 그대로 동작할 수 있습니다.

정확한 타임스탬프 기록과 저지연 데이터 수신을 위해서는 시리얼 포트를 올바르게 구성해야 합니다. 관련 주제는 Psychtoolbox 포럼의 게시물(예: 메시지 9873)을 검색하십시오.

ISCAN 소프트웨어 문서를 인용하면, ISCAN DQW 소프트웨어에서 다음 설정을 수행해야 합니다.

DQW에서 시리얼 출력 기능을 활성화하려면: DQW의 "System Configuration" 대화상자에서 "Serial I/O" 탭을 선택합니다. 사용 가능한 COM 채널 중 "Data I/O"로 사용할 COM 포트를 지정하고, 수신 시스템과 일치하도록 보드레이트(baud rate)를 설정한 뒤, "Output"을 활성으로 선택합니다. "OK"를 클릭해 시스템 구성 변경 사항을 등록합니다. 왼쪽 아래 DQW 화면에 "Auxiliary Output Controls" 패널이 나타날 때까지 "Options" 버튼을 클릭합니다. 그런 다음 "Serial" 탭이 전면에 나와 있지 않으면 이를 클릭합니다. 선호에 따라 출력 형식으로 "Raw Binary" 또는 "Raw ASCII"를 선택합니다. 각각 6개의 매개변수를 가진 두 개의 매개변수 뱅크(parameter bank)가 있어, 각 데이터 샘플당 최대 12개의 매개변수를 출력할 수 있습니다. 시작하려면 "Param Bank" 1을 선택하고, 각 채널 오른쪽의 "..." 버튼을 클릭해 열리는 팝업 목록에서 원하는 매개변수를 선택하여 채널(01 -> 06)을 채웁니다. 채널을 순서대로 채우고, 데이터 전송 시간을 최소화하도록 사용하지 않는 채널에는 매개변수로 `"............"`이 선택되어 있는지 확인합니다. 6개를 초과하는 매개변수가 필요하면 "Param Bank" 2를 선택하고 위와 동일하게 채널 07 -> 12를 채웁니다. 위 단계를 완료하면 "Track Active"가 활성화된 동안 매 시스템 데이터 샘플마다 지정된 COM 포트를 통해 데이터 패킷이 출력됩니다. 데이터 패킷은 채널 순서(01 -> 12)대로 지정된 비어 있지 않은 각 채널의 데이터 값으로 구성됩니다.

DQW에서 시리얼 입력 기능을 활성화하려면: DQW의 "System Configuration" 대화상자에서 "Serial I/O" 탭을 선택합니다. 사용 가능한 COM 채널 중 "Data I/O"로 사용할 COM 포트를 지정하고, 원격 데이터 송신 시스템과 일치하도록 보드레이트를 설정한 뒤, "Input"을 활성으로 선택합니다. "OK"를 클릭해 시스템 구성 변경 사항을 등록합니다. 위 단계를 완료하면 DQW 시스템은 원격 소스로부터 시리얼 명령을 수신할 준비가 됩니다. 모든 DQW 원격 시리얼 명령은 128과 255 사이(16진수 80 -> FF)의 단일 바이트입니다. "Track Active"가 활성화된 동안 DQW 시스템은 0과 127 사이(16진수 00~7F)의 모든 단일 시리얼 바이트를 동기화 데이터 마커(synchronizing data marker)로 수신 및 기록할 수 있습니다. 이 바이트들은 DQW 프로그램에서 표시 또는 기록을 위한 매개변수를 선택하는 모든 곳에서 `"SerIn0"` 매개변수로 표현됩니다. 시리얼 포트를 통해 데이터 기록을 트리거하려면, DQW의 "System Configuration" 대화상자에서 "Recording" 탭을 선택하고 기록 "Trigger"를 "Serial."로 설정합니다.

이 내용을 알아내 준 Sebastian Moeller에게 감사드립니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DatarecordingFromISCANDemo.m`
