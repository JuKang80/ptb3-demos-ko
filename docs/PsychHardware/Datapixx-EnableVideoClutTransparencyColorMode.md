# Datapixx('EnableVideoClutTransparencyColorMode') — CLUT 오버레이 투명색 켜기

> 📘 원문 번역본: [Datapixx('EnableVideoClutTransparencyColorMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableVideoClutTransparencyColorMode.md)

M16 비디오 모드에서 특정 CLUT 색상을 투명하게 처리해 그 아래 M16 자극 픽셀이 비쳐 보이게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoMode', 2);                       % M16 비디오 모드 설정
Datapixx('SetVideoClutTransparencyColor', [0 0 0]);
Datapixx('EnableVideoClutTransparencyColorMode');  % CLUT 투명색 모드 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableVideoClutTransparencyColorMode'`만 전달 | — |

## 주의할 점

- 오버레이 색상은 `SetVideoClut`로, 투명하게 처리할 기준 색상은 `SetVideoClutTransparencyColor`로 설정합니다.
- 이중 디스플레이 환경에서 콘솔 화면에는 오버레이 정보를 띄우고 주 검사 디스플레이에는 아래 M16 자극만 표시할 때 유용합니다(예제: `DatapixxM16Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableVideoClutTransparencyColorMode](https://psychtoolbox.org/docs/Datapixx-EnableVideoClutTransparencyColorMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableVideoClutTransparencyColorMode')](Datapixx-DisableVideoClutTransparencyColorMode.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('SetVideoClut')](Datapixx-SetVideoClut.md), [Datapixx('SetVideoClutTransparencyColor')](Datapixx-SetVideoClutTransparencyColor.md)</sub>
