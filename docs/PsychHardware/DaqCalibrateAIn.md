# DaqCalibrateAIn — 아날로그 입력 채널 보정

- 원문: https://psychtoolbox.org/docs/DaqCalibrateAIn
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (이력 부분은 요약)

구문: `DaqCalibrateAIn(DeviceID, AnalogChannel)` — [역주] 원문 구문 표기가 `(DeviceID](AnalogChannel))`처럼 괄호가 어긋나 있어요. 인자 순서는 DeviceID, AnalogChannel로 읽어요.

보정 핀의 출력을 측정해 장치 `DeviceID`의 입력 `AnalogChannel`을 보정하는 함수예요. USB-1608FS용으로 작성됐고, 1208FS용으로 쉽게 고칠 수는 있지만 그 장치는 출력 수준이 두 가지뿐이라 덜 유용하다고 해요.

1608FS에서는 보정 단자의 출력들과 아날로그 채널의 게인 설정을 차례로 돌며, DaqAIn·DaqAInScan 같은 다른 함수가 돌려주는 숫자의 해석에 영향을 주는 보정값을 만들어요. `AnalogChannel`은 벡터(0:7 범위)로 줘서 여러 채널을 한 번에 보정할 수 있어요. 기본 채널은 0이고, `DeviceID` 인자를 안 주면 DaqFind를 실행해 장치가 하나뿐인지 확인해요.

채널을 보정하려면 해당 핀을 17번 핀에 연결해요. 채널 0은 1번 핀을 17번에, 채널 1은 3번 핀을 17번에, 채널 2는 5번 핀을… 하는 식의 패턴이에요.
