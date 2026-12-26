# GetTouchDeviceInfo — 터치 장치 정보 조회

- 원문: https://psychtoolbox.org/docs/GetTouchDeviceInfo
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
info = GetTouchDeviceInfo(deviceIndex)
```

지정한 터치 입력 장치 'deviceIndex'에 대한 정보를 담은 구조체 'info'를 반환해요. 필드는 다음과 같아요.

- 'product', 'serialNumber', 'locationID': 이름 그대로예요.
- 'maxTouchpoints': 장치가 동시에 지원하는 터치 지점의 최대 개수예요. 일반적인 터치스크린에서는 10이 꽤 흔한 숫자예요.
- 'touchDeviceType': 0은 터치패드, 1은 터치스크린이에요.
- 'valuatorInfos': 구조체 배열이에요. 각 칸에는 터치 이벤트의 일부로 반환되는 Valuators 벡터의 대응 값에 대한 의미, 매개변수 범위, 해상도 정보가 들어 있어요. i번째 칸이 i번째 벡터 항목에 대응해요. 주로 GetTouchValuators()와 함께 써서 원시 valuator 값을 의미 있는 값으로 바꾸는 데 써요.

## 운영체제별

- macOS: 현재 아무것도 반환하지 않아요. 아는 한 macOS가 의미 있는 방식으로 터치스크린을 지원하지 않고, macOS용 Psychtoolbox도 터치패드 등에 대한 특별한 지원을 구현하지 않았기 때문이에요.

## 같이 보기
GetTouchDeviceIndices, GetTouchValuators, TouchEventGet
