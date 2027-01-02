# Datapixx('DisableVideoClutTransparencyColorMode') — CLUT 투명색 모드 끄기

> 📘 원문 번역본: [Datapixx('DisableVideoClutTransparencyColorMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableVideoClutTransparencyColorMode.md)

M16 비디오 모드에서 `SetVideoClut` 오버레이의 투명색 처리를 꺼서 모든 오버레이 픽셀이 아래 이미지를 항상 덮어쓰도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableVideoClutTransparencyColorMode');  % CLUT 오버레이 투명색 비활성화
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableVideoClutTransparencyColorMode'`만 전달 | — |

## 주의할 점

- 특정 CLUT 색상을 투명 처리해 아래 자극을 비쳐 보이게 하려면 `EnableVideoClutTransparencyColorMode`와 `SetVideoClutTransparencyColor`를 사용합니다.
- M16 모드 및 CLUT 오버레이 전체 사용법은 `DatapixxM16Demo` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableVideoClutTransparencyColorMode](https://psychtoolbox.org/docs/Datapixx-DisableVideoClutTransparencyColorMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoClutTransparencyColorMode')](Datapixx-EnableVideoClutTransparencyColorMode.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('SetVideoClut')](Datapixx-SetVideoClut.md), [Datapixx('SetVideoClutTransparencyColor')](Datapixx-SetVideoClutTransparencyColor.md)</sub>
