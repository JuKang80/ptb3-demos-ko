# PsychHID('ReceiveReportsStop') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychHID-ReceiveReportsStop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychHID('ReceiveReportsStop') — HID 리포트 수신 중단](../../docs/PsychHardware/PsychHID-ReceiveReportsStop.md)

---

##### Psychtoolbox > PsychHID.{mex*} 하위 함수

```matlab
err = PsychHID('ReceiveReportsStop', deviceNumber)
```

지정한 USB HID 장치로부터 리포트(report)를 수신하고 저장하는 작업을 중단합니다.

`ReceiveReports`를 호출하면 해당 장치에서 들어오는 리포트에 대한 콜백이 (영구적으로) 활성화됩니다. 이 장치의 추가 리포트 수집을 멈추려면 `ReceiveReportsStop`을 호출하고, 수집을 재개하려면 `ReceiveReports`를 다시 호출하십시오. 수신된 모든 리포트를 가져오고 해당 장치의 `PsychHID` 내부 저장소를 비우려면 `GiveMeReports`를 호출하십시오.

`deviceNumber`는 대상 장치를 지정합니다. 반환값 `err.n`은 성공 시 `0`, 실패 시 0이 아닌 오류 코드이며, 구체적인 내용은 `err.name`과 `err.description`에 설명됩니다.

### 참고

`SetReport`, `ReceiveReports`, `GiveMeReports`
