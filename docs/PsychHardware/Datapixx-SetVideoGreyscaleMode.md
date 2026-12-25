# Datapixx('SetVideoGreyscaleMode') — 한 색상 채널만 회색조로 표시

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoGreyscaleMode
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoGreyscaleMode' [, mode=1]);`

한 색상 채널만 회색조 이미지로 표시하도록 디스플레이를 설정해요.

회색조 `mode`는 어떤 색상 채널을 쓸지를 정해요. `mode`는 다음 값 중 하나를 취할 수 있어요.

- 0: 회색조 모드를 끄고 정상 RGB 색상을 표시해요.
- 1: 빨간 색상 채널로 정의한 회색조 이미지를 표시해요.
- 2: 초록 색상 채널로 정의한 회색조 이미지를 표시해요.
- 3: 파란 색상 채널로 정의한 회색조 이미지를 표시해요.

원문은 Greyscale로 적어요.
[역주] 영국식 표기예요. 미국식 표기는 Grayscale이에요.

같이 보기: `SetVideoMode`
