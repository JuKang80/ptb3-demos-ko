# Datapixx('SetPropixxLedMask') — PROPixx LED 마스크 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxLedMask
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetPropixxLedMask' [, mask=0]);`

mask 인자에 따라 PROPixx LED를 끄는 명령이에요. mask는 어떤 색을 끌지 정하며, 값은 다음과 같아요.

- 0: 모든 LED가 켜져 있어요.
- 1: RED를 꺼요.
- 2: GREEN을 꺼요.
- 3: RED와 GREEN을 꺼요.
- 4: BLUE를 꺼요.
- 5: RED와 BLUE를 꺼요.
- 6: BLUE와 GREEN을 꺼요.
- 7: 모든 LED를 꺼요.

[역주] 원문은 "which of the color are turned off.mask"로 적혀 있어 color의 복수형과 마침표 뒤 공백이 빠져 있어요. 의미는 위와 같아요.

같이 보기: `GetVideoStatus`
