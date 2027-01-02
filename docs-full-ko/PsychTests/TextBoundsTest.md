# TextBoundsTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TextBoundsTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TextBoundsTest — 텍스트 경계 상자 두 방식 비교 테스트](../../docs/PsychTests/TextBoundsTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
TextBoundsTest([string] [, font] [, textSize] [, rotAngle])
```

텍스트 문자열의 경계 사각형(bounding box)을 빠르게 구하는 `Screen('TextBounds')`와, 매우 정밀하지만 느린 `TextBounds.m` 함수를 모두 테스트합니다.

`Screen('TextBounds')`는 운영체제가 제공하는 텍스트 문자열의 경계 다각형 정보를 이용해 경계 상자를 계산합니다. 이 방식은 빠르지만, OS의 조판(typesetting) 알고리즘과 글꼴 정의 파일에 인코딩된 정보가 서로 잘 맞아떨어지는지에 의존합니다. 보통은 문제가 없지만, 자체 경계를 올바르게 인코딩하지 않았거나 OS 기능이 제대로 처리하지 못하는 특이한 방식으로 조판되는 일부 특수 글꼴이 있습니다. 이러한 경우 `TextBounds`가 지나치게 크거나 작게 계산되어 텍스트가 잘려 보일 수 있습니다.

`TextBounds.m`에 구현된 `TextBounds()` 함수는 다른 접근 방식을 사용합니다. 주어진 창(보통 해당 텍스트 문자열을 넉넉히 담을 수 있을 만큼 훨씬 큰 오프스크린 창)에 텍스트 문자열을 그린 뒤, 그 문자열의 이미지를 다시 읽어 들여 배경이 아닌 픽셀의 정확한 경계 상자를 계산합니다. 이 방식은 OS 기능이나 글꼴 파일의 (오류가 있는) 정보와 무관하므로 매우 견고하고 정확합니다. 그러나 매우 느리므로 정말 필요할 때만 이 방식을 사용해야 합니다.

이 테스트 스크립트는 두 방식의 동작을 모두 테스트하는 동시에, 두 방식이 반환한 정보를 활용하여 그려진 텍스트에 테두리를 두르거나, 특이하고 다루기 어려운 텍스트를 충분히 큰 오프스크린 창에 미리 그린 다음 그중 실제로 "의미 있는" 부분만 실제 이미지 창으로 블릿(blitting)해 그리는 코드 예제도 제공합니다.

### 선택적 매개변수 (모두 의미 있는 기본값이 있음)

- `'string'`: 그릴 텍스트 문자열입니다. 기본값: `"Wordy"`
- `'font'`: 글꼴 정의 파일 이름입니다. 기본값: `"Chicago"`
- `'textSize'`: 텍스트 글꼴 크기입니다. 기본값: `64` pts.
- `'rotAngle'`: 테스트 블릿 텍스트의 회전 각도입니다. 기본값: `45`도.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/TextBoundsTest.m`
