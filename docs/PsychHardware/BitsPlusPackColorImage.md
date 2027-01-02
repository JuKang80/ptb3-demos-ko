# BitsPlusPackColorImage — Bits++ Color++용 컬러 이미지 패킹

> 📘 원문 번역본: [BitsPlusPackColorImage — 원문 충실 번역](../../docs-full-ko/PsychHardware/BitsPlusPackColorImage.md)

입력 컬러 이미지를 Cambridge Research Systems Bits++의 Color++ 출력 형식(인접 두 픽셀에 상위/하위 바이트 분할)으로 변환하는 함수입니다.

## 자주 쓰는 예시

```matlab
packedImg = BitsPlusPackColorImage(inImage);        % 0~1 범위 입력을 공간·색상 자동 스케일링해 변환
packedImg = BitsPlusPackColorImage(inImage, 0, 0);  % 이미 크기 조정된 0~65535 정수 이미지 변환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `inImage` | Bits++ Color++ 형식으로 변환할 입력 컬러 이미지 행렬 | 필수 |
| `SPACESCALE` | `1`이면 함수 내부에서 공간 크기 조정 수행, `0`이면 사전 조정 완료로 간주 | `1` |
| `COLORSCALE` | `1`이면 입력 범위 `[0, 1]`로 간주해 스케일링, `0`이면 `[0, 65535]` 정수 입력으로 간주 | `1` |

## 주의할 점

- 출력 이미지는 짝수 픽셀 경계에 표시되며 열(너비) 수가 짝수라고 가정합니다.
- `SPACESCALE = 1`로 공간 크기 조정을 수행할 때는 `COLORSCALE = 1`을 함께 사용해야 합니다. 정수 색상을 미리 스케일링한 뒤 공간 보간을 적용하면 정수 가정이 깨질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/BitsPlusPackColorImage](https://psychtoolbox.org/docs/BitsPlusPackColorImage) · 확인: 2026-12-24 · 관련: [BitsPlusPackMonoImage](BitsPlusPackMonoImage.md), [BitsPlusImagingPipelineTest](BitsPlusImagingPipelineTest.md), [BitsPlusPlus](../PsychGLImageProcessing/BitsPlusPlus.md)</sub>
