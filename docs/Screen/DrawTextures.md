# Screen('DrawTextures') — 여러 텍스처를 한 번에 일괄 그리기

> 📘 원문 번역본: [Screen('DrawTextures') — 원문 충실 번역](../../docs-full-ko/Screen/DrawTextures.md)

하나의 텍스처를 여러 위치에 그리거나 서로 다른 여러 텍스처를 한 번의 호출로 빠르게 그립니다. 모든 인자 체계는 `Screen('DrawTexture')`와 동일합니다.

## 자주 쓰는 예시

```matlab
% 텍스처 1개를 N개 위치와 각도로 그리기 (targetRects: 4 x N, rotationAngles: 1 x N)
Screen('DrawTextures', window, textureIndex, [], targetRects, rotationAngles);
% 서로 다른 N개 텍스처를 N개 위치와 각도에 대응시켜 그리기
Screen('DrawTextures', window, textureList, [], targetRects, rotationAngles);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPointer` | 텍스처를 그릴 대상 창 핸들 | 생략 불가 |
| `texturePointer(s)` | 단일 텍스처 핸들 또는 `n`개 텍스처 핸들 벡터 | 생략 불가 |
| `sourceRect(s)` | 단일 사각형 또는 `4행 × n열` 원본 영역 행렬 | 텍스처 전체 |
| `destinationRect(s)` | 단일 사각형 또는 `4행 × n열` 대상 위치 행렬 | 창 중앙 배치 |
| `rotationAngle(s)` | 단일 각도 또는 `n`개 회전 각도 벡터 (도) | `0` |
| `filterMode(s)` | 단일 필터 모드 또는 항목별 필터 모드 벡터 | `1` (이중선형) |
| `globalAlpha(s)` | 단일 알파 값 또는 항목별 전역 알파 벡터 | `1` |
| `modulateColor(s)` | 단일 색상 또는 항목별 색상 변조 행렬 | 변조 없음 |
| `textureShader` | 그리기 시 적용할 GLSL 셰이더 핸들 | 텍스처 기본 셰이더 |
| `specialFlags` | `mor()`로 결합하는 그리기 특수 플래그 | `0` |
| `auxParameters` | 셰이더에 전달할 보조 파라미터 | 없음 |

## 주의할 점

- 선택 인자는 생략(기본값), 단일 값(전체 공통 적용), 벡터·행렬(항목별 개별 지정) 중 하나로 전달합니다. 복수 항목을 넘긴 모든 인자의 항목 수 `n`은 반드시 서로 일치해야 합니다.
- `destinationRect(s)`와 `sourceRect(s)`는 `4행 × n열` 행렬로, `texturePointer(s)`와 `rotationAngle(s)`는 길이 `n` 벡터로 전달합니다.
- 각 인자의 세부 동작과 기본값은 `Screen('DrawTexture')` 문서를 따릅니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawTextures](https://psychtoolbox.org/docs/Screen-DrawTextures) · 확인: 2026-12-23 · 관련: [MakeTexture](MakeTexture.md), [DrawTexture](DrawTexture.md)</sub>
