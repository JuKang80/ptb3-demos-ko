# DatarecordingFromSerialPortDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DatarecordingFromSerialPortDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DatarecordingFromSerialPortDemo — 시리얼 포트 비동기 데이터 수집 템플릿](../../docs/PsychDemos/DatarecordingFromSerialPortDemo.md)

---

##### > Psychtoolbox > PsychDemos

시리얼 포트(serial port)로부터 비동기 데이터 수집 및 타임스탬프 기록을 수행하기 위한 템플릿입니다.

```matlab
DatarecordingFromSerialPortDemo([maxReadQuantum=15][, lineTerminator=10][, sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])
```

이 데모는 시리얼 포트 또는 USB-시리얼 변환기에 연결된 외부 장치로부터 효율적으로 데이터를 기록하는 방법을 보여 줍니다. 장치는 최대 `maxReadQuantum` 바이트 크기의 패킷으로 데이터를 스트리밍하며, 각 패킷은 특수 ASCII 또는 바이트 코드 `lineTerminator`로 끝나고, 패킷은 `sampleFreq` Hz의 속도로 스트리밍된다고 가정합니다. 대표적인 대상은 시리얼 포트 데이터 수집 장치나 아이트래커입니다.

이 데모는 처음 발견된 시리얼 포트 또는 선택적으로 `portSpec` 매개변수로 지정한 포트(예: `'COM5'`)에 연결합니다. 통신 속도(baudrate) `baudRate` 보(Baud)로 연결되며, 기본값은 흐름 제어 없음(without flow-control), 8 데이터 비트, 1 정지 비트, 패리티 없음(no parity)이지만 선택 문자열 `specialSettings`를 통해 임의의 설정을 지정할 수 있습니다(가능한 매개변수는 `IOPort OpenSerialPort?` 온라인 도움말 참조).

그다음 중단 없이 최대 1시간 분량을 기록할 수 있는 수신 버퍼 공간을 할당하고, 백그라운드 데이터 기록을 시작합니다.

데이터 패킷은 여기의 주 `while` 루프에서 시연하듯이 실시간으로 읽어 내거나, 세션이 끝난 뒤 오프라인으로 읽을 수 있습니다. 각 패킷은 `maxReadQuantum` 바이트 크기로 패딩(padding)됩니다(더 짧은 패킷에는 0이 추가됨). 각 패킷에는 패킷의 첫 번째 바이트가 수신된 시점의 `GetSecs()` 타임스탬프가 함께 제공됩니다.

물론 이 데모의 코드를 이해한 뒤 자신의 필요에 맞게 수정해야 합니다. 어떤 종류의 장치를 연결할지는 알 수 없지만, 기본 매개변수 설정이 아이트래커 같은 일부 단순한 장치에서는 그대로 동작할 수 있습니다.

정확한 타임스탬프 기록과 저지연 데이터 수신을 위해서는 시리얼 포트를 올바르게 구성해야 합니다. 관련 주제는 Psychtoolbox 포럼의 게시물(예: 메시지 9873)을 검색하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/DatarecordingFromSerialPortDemo.m`
