# Datapixx('SetPropixxDlpSequenceProgram') — PROPixx DLP 시퀀서 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxDlpSequenceProgram
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetPropixxDlpSequenceProgram' [, program=0]);`

PROPixx DLP 시퀀서를 설정해요. PROPixx는 LED 광엔진으로 DLP 이미징 칩을 비춰요. 지정한 `program`이 비디오 비트 평면이 LED와 DLP 마이크로미러를 어떻게 구동할지 정해요.

- 0: RGB, 보통 비디오 처리예요.
- 1: RB3D, 빨강·파랑 채널에 왼쪽·오른쪽 눈 입체 회색조 이미지가 들어가요. 이 모드는 주사율(refresh rate) 120Hz 이하만 지원해요.
- 2: QUAD4X, 디스플레이 사분면 4개를 주사율 4배로, 최대 480Hz까지 투사해요. 프레임 순서는 왼쪽 위, 오른쪽 위, 왼쪽 아래, 오른쪽 아래예요.
- 5: QUAD12X, 디스플레이 사분면 4개 × RGB 채널 3개를 주사율 12배로, 최대 1440Hz까지 회색조로 투사해요. 프레임 순서는 빨강 왼쪽 위, 빨강 오른쪽 위, 빨강 왼쪽 아래, 빨강 오른쪽 아래, 초록 왼쪽 위 … 파랑 오른쪽 아래예요. 원문은 중간 순서를 줄임표로 생략해요.
- 6: RGB, 보정된 높은 비트 깊이예요.
- 9: GREY3X, 각 색 정보를 360Hz 픽셀 하나로 쓰고 사이에 빈 프레임을 넣어 720Hz를 만들어 640x1080@360Hz RGB 비디오를 1920x1080@720Hz 회색조 비디오로 바꿔요.
- 10: GREY720, 1280x720@240Hz RGB를 써서 빨강·초록·파랑 프레임을 720Hz 회색조로 차례로 보여줘요. 원문은 "10:GREY720"처럼 콜론 뒤 공백 없이 적어요.
[역주] 다른 항목과 달리 콜론 뒤 공백이 빠져 있어요. 또 프로그램 번호 3·4·7·8은 원문에 없어요.

같이 보기: 원문에 없음
