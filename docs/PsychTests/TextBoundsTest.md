# TextBoundsTest — 텍스트 경계 상자 두 방식 비교 테스트

> 📘 원문 번역본: [TextBoundsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextBoundsTest.md)

빠른 `Screen('TextBounds')`와 픽셀을 직접 읽어 정확한 경계를 계산하는 `TextBounds` 함수의 결과를 시각적으로 비교하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
TextBoundsTest;                            % 기본 문자열('Wordy')·폰트·크기로 비교
TextBoundsTest('Hello', 'Arial', 48, 30);  % 문자열, 폰트, 크기(pt), 회전각(도) 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `string` | 경계 상자를 측정할 테스트 문자열 | `'Wordy'` |
| `font` | 사용할 폰트 이름 | `'Chicago'` |
| `textSize` | 폰트 크기(pt) | `64` |
| `rotAngle` | 오프스크린에서 복사해 그릴 테스트 텍스트 회전 각도(도) | `45` |

## 주의할 점

- `Screen('TextBounds')`는 OS 폰트 메트릭을 사용해 빠르지만, 폰트 파일의 경계 정보가 부정확하면 텍스트가 잘리거나 여백이 과하게 잡힐 수 있습니다.
- `TextBounds.m`은 오프스크린 창에 텍스트를 그린 뒤 배경이 아닌 픽셀 영역을 직접 계산해 매우 정확하지만 속도가 느리므로, 꼭 필요한 경우에만 사용합니다.
- 오프스크린 창에 미리 렌더링한 뒤 필요한 영역만 실제 창으로 복사해 회전·배치하는 패턴을 참고할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/TextBoundsTest](https://psychtoolbox.org/docs/TextBoundsTest) · 확인: 2026-12-26 · 관련: [Screen('TextBounds')](../Screen/TextBounds.md), [Screen('DrawText')](../Screen/DrawText.md), [Screen('OpenOffscreenWindow')](../Screen/OpenOffscreenWindow.md)</sub>
