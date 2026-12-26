# SimpleImageMixingDemo — 셰이더로 두 이미지 모핑하기

- 원문: https://psychtoolbox.org/docs/SimpleImageMixingDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `SimpleImageMixingDemo([morphType=gaussian][, showMaskOnly=0])`예요. 소속 폴더는 PsychDemos예요.

균일하지 않은 투명도 패턴으로 두 이미지·텍스처를 앞뒤로 모핑하는 셰이더 사용법을 간단히 보여 줘요. 여기서는 가우시안과 왼쪽에서 오른쪽으로 가는 램프로 예를 들지만, 사실상 어떤 투명도 마스크든 쓸 수 있어요.

입력은 두 개예요. `morphType`은 `gaussian` 또는 `ramp` 문자열이고, `showMaskOnly`는 0/1로 마스크를 볼지 모핑 결과를 볼지 정해요. Mario Kleiner의 ImageMixingTutorial.m을 보고 만들었고, Natalia Zaretskaya가 2014년 11월 25일에 썼어요.

[역주] 원문은 `gaussian`을 소문자로 표기해요.

파일 위치는 `Psychtoolbox/PsychDemos/SimpleImageMixingDemo.m`이에요.
