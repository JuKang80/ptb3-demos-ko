# Datapixx('SetVideoGreyscaleMode') — 단일 색상 채널 회색조 표시 설정

> 📘 원문 번역본: [Datapixx('SetVideoGreyscaleMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoGreyscaleMode.md)

지정한 한 색상 채널만 사용해 디스플레이에 회색조 이미지를 출력하도록 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoGreyscaleMode', 1);   % 빨간 채널 기준 회색조 표시
Datapixx('RegWrRd');
Datapixx('SetVideoGreyscaleMode', 0);   % 정상 RGB 모드로 복원
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 회색조 출력 채널(`0`=정상 RGB, `1`=빨강 채널, `2`=초록 채널, `3`=파랑 채널) | `1` |

## 주의할 점

- 하위 명령 이름은 영국식 철자(`Greyscale`)를 사용하므로 호출 시 철자에 유의합니다.
- 변경한 모드는 `RegWr` 또는 `RegWrRd`를 호출해야 하드웨어에 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoGreyscaleMode](https://psychtoolbox.org/docs/Datapixx-SetVideoGreyscaleMode) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md)</sub>
