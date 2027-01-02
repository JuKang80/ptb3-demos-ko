# BitsPlusMovieDemo — Bits++ CLUT 애니메이션 역위상 격자 데모

> 📘 원문 번역본: [BitsPlusMovieDemo — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusMovieDemo.md)

Cambridge Research Systems Bits++ 박스를 이용해 룩업 테이블(CLUT) 애니메이션 방식으로 역위상(counterphase) 깜빡이는 격자 자극을 제시하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
BitsPlusMovieDemo;  % Bits++ CLUT 애니메이션으로 역위상 격자 자극 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- 빠른 프레임 전환(blit)을 위해 각 프레임의 CLUT를 오프스크린 메모리에 미리 계산해 둡니다.
- 이 데모는 각 CLUT마다 개별 오프스크린 창을 생성하지만, 실제 실험 코드에서는 큰 오프스크린 창 하나에 여러 rect 영역으로 나누어 저장하면 사전 계산 속도가 크게 빨라집니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusMovieDemo](https://psychtoolbox.org/docs/BitsPlusMovieDemo) · 확인: 2026-12-24 · 관련: [BitsLutStereoDemo](BitsLutStereoDemo.md), [BitsPlusSetClut](BitsPlusSetClut.md), [Screen('OpenOffscreenWindow')](../Screen/OpenOffscreenWindow.md)</sub>
