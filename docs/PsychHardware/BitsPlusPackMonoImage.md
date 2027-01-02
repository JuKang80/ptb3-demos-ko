# BitsPlusPackMonoImage — Bits++ Mono++용 14비트 단색 이미지 패킹

> 📘 원문 번역본: [BitsPlusPackMonoImage — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusPackMonoImage.md)

단색(grayscale) 이미지를 Cambridge Research Systems Bits++ Mono++ 모드에서 요구하는 14비트 RGB 패킹 이미지(상위 8비트 빨강, 하위 6비트 초록, 파랑 0)로 변환하는 함수입니다.

## 자주 쓰는 예시

```matlab
packedImg = BitsPlusPackMonoImage(monoImage);  % 14비트 단색 이미지를 Mono++용 RGB 이미지로 패킹
[packedImg, reconNew, reconOld] = BitsPlusPackMonoImage(monoImage);  % 디버깅용 복원 이미지 함께 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `theMonoImage` | Mono++ 모드로 출력할 고비트 깊이 단색 이미지 행렬 | 필수 |

## 주의할 점

- Bits++ Mono++는 왼쪽 정렬(left-adjusted) 패킹을 사용합니다: 상위 8비트(MSB)는 빨강(R) 채널, 하위 6비트(LSB)는 초록(G) 채널 상위 6비트에 담기고 나머지 2비트와 파랑(B) 채널은 `0`으로 채워집니다.
- 실시간 자극 생성에서는 CPU 패킹 대신 `PsychImaging`의 GPU `EnableBits++Mono++Output` 파이프라인을 사용하는 편이 훨씬 빠릅니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusPackMonoImage](https://psychtoolbox.org/docs/BitsPlusPackMonoImage) · 확인: 2026-12-24 · 관련: [BitsPlusPackColorImage](BitsPlusPackColorImage.md), [BitsPlusImagingPipelineTest](BitsPlusImagingPipelineTest.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
