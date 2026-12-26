# DrawManuallyAntiAliasedTextDemo — 수동 안티앨리어싱 텍스트

- 원문: https://psychtoolbox.org/docs/DrawManuallyAntiAliasedTextDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`DrawManuallyAntiAliasedTextDemo([textSize=96])` — 특수 목적 응용을 위해 텍스트를 수동으로 안티앨리어싱해요.

운영체제 내장 텍스트 안티앨리어싱을 어떤 이유로 쓸 수 없을 때, 어느 정도 안티앨리어싱된 텍스트를 효율적으로 그리는 법을 보여 주는 데모예요.

방식은 이래요. 텍스트를 안티앨리어싱 없이 크게 오프스크린 창에 그린 뒤, 알파 블렌딩과 쌍선형 텍스처 필터링을 적용해 50% 크기로 줄이며 온스크린 창에 그려요. 그리는 동안 GLSL 셰이더 기반 가우시안 블러 연산자를 적용해 텍스트 윤곽의 고주파 경계가 만드는 앨리어싱을 줄여요.

동작하려면 최신 그래픽 카드가 필요하고 운영체제 안티앨리어싱만큼 효율적이지는 않지만, 제대로 하면 그래도 꽤 빠르다고 해요.

같이 보기: PsychDemos.

[역주] 원문의 "operating systems built-in"과 "operating systems anti-aliasing"은 소유격 아포스트로피가 빠져 있어요. 또 "aliasing caused high-frequency edges"는 동사가 어긋난 문장이고, gaussian은 소문자로 적혀 있어요.

파일 위치는 `Psychtoolbox/PsychDemos/DrawManuallyAntiAliasedTextDemo.m`이에요.
