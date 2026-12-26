# GetTouchValuators — 터치 이벤트 valuator 의미 해석

- 원문: https://psychtoolbox.org/docs/GetTouchValuators
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
event = GetTouchValuators(event, deviceInfo)
```

입력 'event'를 확장한 버전을 반환해요. 'deviceInfo'에 든 장치별 의미 매핑 정보를 이용해, 지정한 터치 입력 이벤트의 추가적인 의미 정보를 덧붙인 거예요.

## 전형적인 사용법

1. 스크립트 시작에서 deviceInfo를 받아요: `deviceInfo = GetTouchDeviceInfo(deviceIndex);`
2. 가져온 각 터치 이벤트마다 적용해요: `evt = TouchEventGet(...); evt = GetTouchValuators(evt, deviceInfo)`

어떤 정보를 얻을 수 있는지는 운영체제·디스플레이 시스템과 장치 조합에 따라 달라요. 반환되는 이벤트 구조체에는 다음 필드가 추가로 들어갈 수 있어요.

- .RawX: 터치의 원시 장치 x 위치예요.
- .RawY: 터치의 원시 장치 y 위치예요.
- .ToolX: 탐지할 수 있으면, 다가오는 도구의 원시 장치 x 위치예요.
- .ToolY: 탐지할 수 있으면, 다가오는 도구의 원시 장치 y 위치예요.
- .ToolType: 표면에 쓴 도구의 종류예요. 손가락, 손바닥, 여러 종류의 스타일러스에 대응하는 숫자가 있어요. 구체적인 숫자 값은 이 페이지에 없어 미확인이에요.
- .Pressure: 터치가 터치 장치 표면에 가하는 압력으로, 0.0~1.0 범위로 정규화돼요.
- .Distance: 터치 표면과의 거리로, 0.0~1.0 범위로 정규화돼요. 0.0은 접촉, 1.0은 탐지 가능한 범위에서 가장 멀리 떨어진 상태, 즉 표면 위에 떠 있는 상태예요.
- .TouchMajor: 터치 영역 모양을 근사하는 타원의 장축 길이로, 장치 단위예요.
- .TouchMinor: 터치 영역 모양을 근사하는 타원의 단축 길이로, 장치 단위예요.
- .WidthMajor와 .WidthMinor: 화면에 다가오는 물체 전체를 근사하는 타원의 장축·단축 너비예요. TouchMajor / WidthMajor 비율과 TouchMinor / WidthMinor 비율은 .Pressure나 .Distance 정보가 없을 때 터치가 얼마나 가깝거나 강한지를 근사하는 데 쓸 수 있어요.
- .Orientation: 터치 접촉 영역이 원형이 아니고 하드웨어가 터치 영역 방향을 탐지할 수 있으면, 방향을 도(degree) 단위로 저장해요. 0도는 위쪽을 가리키며 터치 표면의 양의 y축과 정렬돼요. 0도보다 크면 시계 방향 회전, 0도보다 작으면 반시계 방향 회전이에요. 많은 장치는 방향을 전혀 알아내지 못하거나, 접촉이 수평(90도)보다 수직(0도)에 가까울 때만 알아내요.

원문은 "> 0 degress"라고 적어요.
[역주] "degrees"의 오타예요.
