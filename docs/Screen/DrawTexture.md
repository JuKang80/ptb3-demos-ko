# Screen('DrawTexture') — 텍스처를 창에 그리기

> 📘 원문 번역본: [Screen('DrawTexture') — 원문 충실 번역](../../docs-full-ko/Screen/DrawTexture.md)

`Screen('MakeTexture')`로 만든 텍스처를 대상 창에 빠르게 그립니다. 자르기, 크기 조절, 회전, 밉맵 블러, 전역 투명도, 색상 변조, GLSL 셰이더 적용까지 한 번에 지정할 수 있습니다.

## 자주 쓰는 예시

```matlab
Screen('DrawTexture', window, textureIndex);                                        % 창 중앙에 원본 크기로 그리기
Screen('DrawTexture', window, textureIndex, [], targetRect, 45, 1, 0.8);            % 45도 회전, 80% 불투명도로 그리기
Screen('DrawTexture', window, textureIndex, [], targetRect, 0, 1, [], [128 255 0]); % 채널별 색상 변조 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPointer` | 텍스처를 그릴 대상 창 핸들 | 생략 불가 |
| `texturePointer` | 그릴 텍스처 핸들 | 생략 불가 |
| `sourceRect` | 텍스처에서 잘라 그릴 직사각형 부분 영역 | 텍스처 전체 |
| `destinationRect` | 창에서 텍스처를 그릴 직사각형 영역 | 창 중앙 배치 |
| `rotationAngle` | 텍스처 회전 각도 (도, degree) | `0` (정립) |
| `filterMode` | 크기 조절·보간 필터 (`0`: 최근접, `1`: 이중선형, `2`~`5`: 밉맵, 음수 `-1, -2, ...`: 밉맵 고속 블러) | `1` (이중선형) |
| `globalAlpha` | 전역 알파 투명도 (`0`: 투명 ~ `1`: 불투명, 텍스처 알파와 곱셈 결합) | `1` |
| `modulateColor` | 텍스처 각 색상 채널에 곱하는 색상 변조 값 (지정 시 `globalAlpha` 무시) | 변조 없음 |
| `textureShader` | 그리기 시 적용할 GLSL 셰이더 핸들 (기존 연결 셰이더를 덮어씀) | 텍스처 기본 셰이더 |
| `specialFlags` | `mor()`로 결합하는 특수 플래그 (`kPsychUseTextureMatrixForRotation`, `kPsychDontDoRotation`) | `0` |
| `auxParameters` | 바인딩된 셰이더에 넘길 보조 파라미터 벡터 (최소 4개, 4의 배수 길이, 최대 32개) | 없음 |

## 주의할 점

- `modulateColor`를 지정하면 `globalAlpha`는 무시되고 덮어씌워집니다. `textureShader`도 `MakeTexture`에서 연결해 둔 셰이더가 있더라도 경고 없이 덮어씁니다.
- 밉맵 필터링(`filterMode` `2`~`5` 및 음수 고속 블러)은 `GL_TEXTURE_2D` 텍스처에서만 동작합니다. 음수 모드의 다운샘플링 필터는 GPU마다 달라 수학적으로 엄밀한 필터링에는 직접 작성한 GLSL 셰이더를 사용합니다.
- 같은 창에 여러 텍스처를 그릴 때는 `Screen('DrawTextures')`가 훨씬 빠르며, 반복·다중 패스 영상 처리에는 `Screen('TransformTexture')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-DrawTexture](https://psychtoolbox.org/docs/Screen-DrawTexture) · 확인: 2026-12-22 · 관련: [MakeTexture](MakeTexture.md), [DrawTextures](DrawTextures.md), [TransformTexture](TransformTexture.md)</sub>
