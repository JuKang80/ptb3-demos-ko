# BitsPlusEncodeClutRow — Bits++ CLUT 데이터를 이미지 행으로 인코딩

> 📘 원문 번역본: [BitsPlusEncodeClutRow — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusEncodeClutRow.md)

원하는 256×3 14비트 CLUT 데이터를 Cambridge Research Systems Bits++ 장치가 인식하는 unlock 코드 포함 이미지 행(첫 줄 또는 마지막 줄)으로 인코딩하는 함수입니다.

## 자주 쓰는 예시

```matlab
clut = round(linspace(0, 65535, 256)' * [1 1 1]);
clutRow = BitsPlusEncodeClutRow(clut);  % 이미지 상단/하단에 삽입할 T-Lock 행 생성
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `theClut` | 256개 항목 × 3채널(RGB)로 구성된 Bits++용 14비트 CLUT 행렬 | 필수 |

## 주의할 점

- 반환된 `bitsPlusClutRow`를 자극 이미지의 첫 번째(또는 마지막) 행에 배치해 출력하면 Bits++가 unlock 코드를 감지해 하드웨어 256×3 14비트 CLUT를 갱신합니다.
- 현대 PTB 코드에서는 수동 행 인코딩보다 `PsychImaging`의 `BitsPlusPlus` 파이프라인과 `Screen('LoadNormalizedGammaTable')` 조합을 사용하는 편이 간편하고 안전합니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusEncodeClutRow](https://psychtoolbox.org/docs/BitsPlusEncodeClutRow) · 확인: 2026-12-24 · 관련: [BitsPlusSetClut](BitsPlusSetClut.md), [BitsPlusBlank](BitsPlusBlank.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
