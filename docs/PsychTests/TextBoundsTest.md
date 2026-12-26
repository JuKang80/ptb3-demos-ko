# TextBoundsTest — 텍스트 경계 상자 두 방식 비교 테스트

- 원문: https://psychtoolbox.org/docs/TextBoundsTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 `TextBoundsTest([string] [, font] [, textSize] [, rotAngle])`예요. 문자열의 경계 사각형(경계 상자)을 빠르게 구하는 Screen('TextBounds')와, 매우 정확하지만 느린 TextBounds.m 함수를 테스트해요.

Screen('TextBounds')는 운영체제가 주는 문자열 경계 다각형 정보를 써서 경계 상자를 계산해요. 빠르지만 OS의 조판 알고리즘과 폰트 정의 파일에 담긴 정보가 서로 잘 맞아야 해요. 보통은 그렇지만, 경계를 제대로 인코딩하지 않았거나 OS가 다루지 못하는 특이한 조판의 폰트에서는 경계가 너무 크거나 작게 나와 텍스트가 잘려 보일 수 있어요.

TextBounds.m의 TextBounds()는 다른 방식을 써요. 제공된 창(보통 문자열을 충분히 담을 만큼 큰 오프스크린 창)에 텍스트를 그리고, 그 이미지를 다시 읽어 배경이 아닌 픽셀의 정확한 경계 상자를 계산해요. OS 기능과 폰트 파일의 (잘못된) 정보에 의존하지 않아 매우 견고하고 정확하지만, 아주 느려서 꼭 필요할 때만 쓰는 게 좋아요.

이 테스트 스크립트는 두 방식의 동작을 확인하고, 두 방식이 돌려준 정보를 써서 그린 텍스트에 테두리를 두르거나, 오프스크린 창에 미리 그린 뒤 의미 있는 부분만 실제 이미지 창으로 옮겨 특이하고 어려운 텍스트를 그리는 코드 예시도 제공해요.

선택 인자는 모두 의미 있는 기본값이 있어요. string은 그릴 문자열로 기본값은 "Wordy", font는 폰트 정의 파일 이름으로 기본값은 "Chicago", textSize는 폰트 크기로 기본값은 64pt, rotAngle은 테스트로 옮겨 그린 텍스트의 방향으로 기본값은 45도예요.

[역주] 원문에 `accomodate`(accommodate), `way to big`(way too big), `ie.` 표기가 있어요.

원본 파일은 `Psychtoolbox/PsychTests/TextBoundsTest.m`이에요.
