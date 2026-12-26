# TextOffByOneBugTest — DrawText의 1픽셀 어긋남 버그 시연

- 원문: https://psychtoolbox.org/docs/TextOffByOneBugTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. 원문 첫머리에는 함수 이름이 `TextBug`로 적혀 있어요.

[역주] 페이지 제목은 TextOffByOneBugTest인데 본문 첫머리 표기는 TextBug예요. 어느 쪽이 실제 파일·함수 이름인지는 파일 경로 표기(`TextOffByOneBugTest.m`)를 기준으로 봐야 해요.

Screen('Drawtext')의 오프바이원(off-by-one) 버그를 보여 줘요. 렌더링된 텍스트가 있어야 할 자리보다 오른쪽으로 1픽셀 밀려 그려져서, 맨 왼쪽 픽셀은 비고 문자열의 맨 오른쪽 픽셀은 잘려 나가요.

시연 방식은 글자를 두 번 그리는 거예요. 먼저 공백을 붙인 문자열의 일부로 초록색으로 그려 잘림이 생기지 않게 하고, 그다음 공백 없이 검은색으로 덮어 그려요. 내장 간격이 없는 Sloan 폰트에서는 많은 글자에서 초록색 오른쪽 가장자리가 드러나요. 프로그램은 각 글자의 경계 상자(bounding box)도 구하는데, Sloan에서는 위쪽 경계가 항상 0으로 올바르지만 왼쪽 경계도 0이어야 하는데 항상 1로 나와요.

Denis Pelli가 2007년 3월 21일에 작성했고, Sloan 폰트는 원문에 적힌 주소(http://psych.nyu.edu/pelli/software.html)에서 내려받을 수 있다고 해요. 현재도 그 주소에서 받을 수 있는지는 미확인이에요.

원본 파일은 `Psychtoolbox/PsychTests/TextOffByOneBugTest.m`이에요.
