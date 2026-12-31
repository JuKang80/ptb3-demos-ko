# DatapixxGazeContingentDemo — DATAPixx 가로 오버레이 시선 연동 예제

VPixx DATAPixx의 가로 오버레이 알파(Alpha) 기능을 활용해 초저지연 시선 연동 표시를 구현하는 데모로, `Datapixx('SetVideoHorizontalOverlayAlpha')` 문서에서 참고 예제로 안내됩니다.

## 자주 쓰는 예시

```matlab
% DATAPixx 가로 오버레이 알파 설정 및 관련 예제 안내 확인
Datapixx SetVideoHorizontalOverlayAlpha?;
help DatapixxToolbox;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(단독 문서 없음)* | 공식 단독 페이지는 제공되지 않으며, 가로 오버레이 알파 기능의 참고 예제로 안내됨 | — |

## 주의할 점

- 가로 오버레이는 영상 프레임의 왼쪽·오른쪽 절반을 별도로 합성하며 프레임 도중에도 오버레이 경계를 여러 번 변경할 수 있어, OpenGL 페이지 `Flip`을 기다리지 않는 저지연 시선 연동 표시에 활용됩니다.
- 공식 단독 문서 페이지는 제공되지 않으며(404), 구체적인 알파 함수 설정은 `Datapixx-SetVideoHorizontalOverlayAlpha` 및 `DatapixxToolbox` 문서를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha](https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha) (DatapixxGazeContingentDemo 단독 404·예제 언급 기준) · 확인: 2026-12-26 · 관련: [Datapixx-SetVideoHorizontalOverlayAlpha](../PsychHardware/Datapixx-SetVideoHorizontalOverlayAlpha.md), [DatapixxToolbox](../PsychHardware/DatapixxToolbox.md), [DatapixxDemos](DatapixxDemos.md)</sub>
