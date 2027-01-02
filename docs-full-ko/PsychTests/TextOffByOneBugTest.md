# TextOffByOneBugTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TextOffByOneBugTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TextOffByOneBugTest — DrawText 1픽셀 밀림 버그 테스트](../../docs/PsychTests/TextOffByOneBugTest.md)

---

##### > Psychtoolbox > PsychTests

`TextBug`

`Screen('Drawtext')`의 1픽셀 밀림(off-by-one) 버그를 시연합니다. 렌더링된 텍스트가 원래 위치보다 오른쪽으로 +1픽셀 밀려 그려집니다. 이로 인해 가장 왼쪽 픽셀은 사용되지 않고 문자열의 가장 오른쪽 픽셀이 잘려 나갑니다.

여기서는 글자를 두 번 그려 이 버그를 시연합니다. 먼저 (잘림이 발생하지 않도록) 공백이 추가된 문자열의 일부로 초록색으로 그린 뒤, 공백을 추가하지 않고 검은색으로 덮어씁니다. 적어도 내장 간격이 없는 Sloan 글꼴에서는 렌더링된 많은 문자에서 초록색 오른쪽 가장자리가 뚜렷하게 보입니다. 또한 이 프로그램은 각 문자의 경계 상자(bounding box)를 구합니다. Sloan 글꼴의 경우 위쪽 경계는 항상 0으로 올바르지만, 왼쪽 경계는 항상 1로 나오며 이 역시 0이어야 합니다.

Denis Pelli March 21, 2007 (`denis.pelli@...`)

Sloan 글꼴은 다음 주소에서 내려받을 수 있습니다:
https://psych.nyu.edu/pelli/software.html

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/TextOffByOneBugTest.m`
