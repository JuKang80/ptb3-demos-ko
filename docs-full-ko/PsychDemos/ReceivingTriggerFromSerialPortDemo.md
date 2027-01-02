# ReceivingTriggerFromSerialPortDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/ReceivingTriggerFromSerialPortDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [ReceivingTriggerFromSerialPortDemo — 시리얼 포트 비동기 트리거 수집 템플릿](../../docs/PsychDemos/ReceivingTriggerFromSerialPortDemo.md)

---

##### > Psychtoolbox > PsychDemos

시리얼 포트(serial port)로부터 비동기 트리거 수집 및 타임스탬프 기록을 수행하기 위한 템플릿입니다.

```matlab
ReceivingTriggerFromSerialPortDemo([sampleFreq=120][, baudRate=115200][, portSpec=auto-detect][, specialSettings=None])
```

이 데모는 시리얼 포트나 USB-시리얼 변환기에 연결된 외부 트리거 장치로부터 효율적으로 트리거를 기록하는 방법을 보여 줍니다. 장치는 초당 최대 `'sampleFreq'` Hz 속도로 트리거 바이트를 전송한다고 가정합니다. 대표적인 장치는 fMRI / TMS / MEG / EEG 시스템이나 기타 연구 장비입니다.

데모는 처음 발견된 시리얼 포트 또는 선택적으로 `'portSpec'` 매개변수로 지정된 포트(예: `'COM5'`)에 연결합니다. 통신 속도는 `'baudRate'` Baud이며 기본적으로 흐름 제어 없음(without flow-control), 데이터 비트 8, 정지 비트 1, 패리티 없음으로 연결하지만, 선택적 `'specialSettings'` 문자열을 통해 임의의 설정을 지정할 수 있습니다(가능한 매개변수는 `IOPort OpenSerialPort?` 온라인 도움말 참고).

그다음 최대 1시간 동안 중단 없이 기록할 수 있는 수신 버퍼 공간(receivebufferspace)을 할당한 뒤 백그라운드 데이터 기록을 시작합니다.

트리거는 여기의 메인 `while` 루프에서 시연하는 것처럼 실시간으로 읽어 오거나, 세션 종료 시 오프라인으로 읽어 올 수 있습니다.

각 트리거에는 수신 시점의 `GetSecs()` 타임스탬프가 부여됩니다.

물론 이 데모의 코드를 이해한 뒤 자신의 필요에 맞게 수정하여 사용해야 합니다.

정확한 타임스탬프 기록과 저지연 데이터 수신을 위해서는 시리얼 포트가 올바르게 설정되어 있는지 반드시 확인하십시오. 해당 주제에 대한 게시글(예: 메시지 9873)을 Psychtoolbox 포럼에서 검색해 보십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/ReceivingTriggerFromSerialPortDemo.m`
