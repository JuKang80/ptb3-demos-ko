# DaqWriteSerialNumber — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DaqWriteSerialNumber
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DaqWriteSerialNumber — 장치 일련번호 새로 쓰기](../../docs/PsychHardware/DaqWriteSerialNumber.md)

---

##### > Psychtoolbox > PsychHardware > Daq

```matlab
err = DaqWriteSerialNumber(DeviceIndex, serialstring)
```

USB-1208FS: 장치에 새 일련번호(8문자 문자열)를 씁니다. 일련번호는 8바이트로 구성되며 일반적으로 ASCII 숫자 또는 16진수 숫자입니다(예: `'00000001'`). 새 일련번호는 장치에 프로그래밍되지만 하드웨어 리셋이 이루어지기 전까지는 사용되지 않습니다. 작성자가 아는 한 일련번호의 유일한 용도는 같은 컴퓨터에 연결된 여러 대의 USB-1208FS 장치를 구분하는 것입니다.

관련 항목: `DaqWriteCode`, `Daq`, `DaqTest`, `PsychHIDTest`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/Daq/DaqWriteSerialNumber.m`
