# DaqFind — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqFind
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqFind — 단일 연결된 DAQ 장치 인덱스 자동 탐색](../../docs/PsychHardware/DaqFind.md)

---

##### > Psychtoolbox > PsychHardware > Daq

### 문법 (Syntax)

```matlab
DeviceIndex = DaqFind
```

### 목적 (Purpose)

`PsychHID` 열거 목록에서의 DAQ 인덱스를 명시적으로 알려 주지 않아도 여러 Daq 함수가 실행될 수 있도록 합니다. 장치가 정확히 하나만 연결되어 있을 때(iff) 동작합니다.

### 변경 이력 (History)

- 12/10/07 mpr: 다른 코드의 호출들을 하나로 통합.
- 1/23/08 mpr: DAQ를 찾지 못했을 때 두 번째 시도 옵션 추가.
- 11/05/15 mk: `clear` 이후 DAQ를 찾지 못한 경우의 오류 처리 개선.

관련 항목: `DaqDeviceIndex`, `DaqReset`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqFind.m`
