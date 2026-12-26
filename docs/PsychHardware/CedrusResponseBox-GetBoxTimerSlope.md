# CedrusResponseBox('GetBoxTimerSlope') — 박스 타이머 드리프트 비율 계산

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`slope = CedrusResponseBox('GetBoxTimerSlope', handle)`

컴퓨터 시계와 장치 시계 사이의 기울기(드리프트)를 계산해요. `slope`는 박스 시간으로 1초가 "지날" 때마다 컴퓨터에서 `GetSecs` 시간으로 몇 초가 "지나는지"를 알려줘요. 장치를 열 때 드라이버가 장치 기본 타이머에서 타임스탬프를 하나 찍어 두고, 이 함수가 타임스탬프를 하나 더 찍어 차이의 비율을 계산해요. `CedrusResponseBox('Open')` 뒤에 이 함수를 부르기까지 오래 기다릴수록 시계 드리프트 추정이 정확해져요.
