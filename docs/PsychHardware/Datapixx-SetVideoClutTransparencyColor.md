# Datapixx('SetVideoClutTransparencyColor') — 투명하게 비칠 CLUT 색상 지정

> 📘 원문 번역본: [Datapixx('SetVideoClutTransparencyColor') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoClutTransparencyColor.md)

M16 비디오 모드 오버레이에서 아래쪽 회색조 이미지가 비쳐 보이게 할 투명 CLUT 색상을 지정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoClutTransparencyColor', [0 0 0]);   % 검정을 투명색으로 지정
Datapixx('EnableVideoClutTransparencyColorMode');
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `color` | 투명색으로 쓸 RGB 강도 3원소 벡터(각 성분 `0`~`1` 범위) | 필수 |

## 주의할 점

- M16 비디오 모드는 `SetVideoClut`로 색상을 불러오는 오버레이를 지원하며, 이 명령으로 지정한 색상이 투명 처리됩니다.
- 실제 투명색 모드를 활성화하려면 `EnableVideoClutTransparencyColorMode`를 함께 사용하며, 예제는 `DatapixxM16Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoClutTransparencyColor](https://psychtoolbox.org/docs/Datapixx-SetVideoClutTransparencyColor) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('SetVideoClut')](Datapixx-SetVideoClut.md), [Datapixx('EnableVideoClutTransparencyColorMode')](Datapixx-EnableVideoClutTransparencyColorMode.md)</sub>
