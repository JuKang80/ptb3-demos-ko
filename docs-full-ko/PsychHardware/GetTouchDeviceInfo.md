# GetTouchDeviceInfo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetTouchDeviceInfo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetTouchDeviceInfo — 터치 입력 장치 상세 정보 조회](../../docs/PsychHardware/GetTouchDeviceInfo.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
info = GetTouchDeviceInfo(deviceIndex)
```

지정한 터치 입력 장치 `'deviceIndex'`에 대한 정보가 담긴 구조체 `'info'`를 반환합니다. `'info'`에는 다음 필드가 포함됩니다.

- `'product'`, `'serialNumber'`, `'locationID'`: 이름 그대로의 의미를 가집니다.
- `'maxTouchpoints'`: 장치에서 동시에 지원하는 최대 터치 포인트 수입니다. 일반적인 터치스크린에서는 10이 매우 흔한 값입니다.
- `'touchDeviceType'`: `0` = 터치패드(Touchpad), `1` = 터치스크린(Touchscreen).
- `'valuatorInfos'`: 구조체 배열입니다. 각 슬롯에는 터치 이벤트의 일부로 반환되는 `Valuators` 벡터의 대응 값에 대한 의미, 매개변수 범위, 해상도 정보가 들어 있습니다. `i`번째 슬롯은 벡터의 `i`번째 항목에 해당합니다. 주로 `GetTouchValuators()`와 함께 사용하여 원시(raw) valuator 값을 의미 있는 값으로 매핑하는 데 사용됩니다.

### OS X

알려진 바에 따르면 macOS는 터치스크린을 의미 있는 방식으로 지원하지 않으므로, 이 함수는 현재 아무것도 반환하지 않습니다. 또한 macOS용 Psychtoolbox는 현재 터치패드 등에 대한 별도의 특별 지원을 구현하고 있지 않습니다.

### 참고 항목

`GetTouchDeviceIndices`, `GetTouchValuators`, `TouchEventGet`

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/GetTouchDeviceInfo.m` ([GitHub에서 최신 버전 보기](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/GetTouchDeviceInfo.m) | [변경 이력 보기](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/GetTouchDeviceInfo.m))
