# Screen('MakeTexture') — 이미지 행렬을 OpenGL 텍스처로 변환

> 📘 원문 번역본: [Screen('MakeTexture') — 원문 충실 번역](../../docs-full-ko/Screen/MakeTexture.md)

2D 또는 3D 이미지 행렬 `imageMatrix`를 OpenGL 텍스처로 변환해 `Screen('DrawTexture')`로 빠르게 그릴 수 있는 핸들 `textureIndex`를 반환합니다.

## 자주 쓰는 예시

```matlab
imageMatrix = imread('stimulus.png');
stimulusTexture = Screen('MakeTexture', window, imageMatrix);                % 표준 8비트 텍스처 생성
floatTexture = Screen('MakeTexture', window, stimulusFloatMatrix, 0, 0, 2);  % 32비트 부동소수점 텍스처 생성
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `WindowIndex` | 텍스처를 생성할 부모 온스크린 창 핸들 | 생략 불가 |
| `imageMatrix` | 1채널(휘도), 2채널(LA), 3채널(RGB), 4채널(RGBA) 2D/3D 이미지 행렬 | 생략 불가 |
| `optimizeForDrawAngle` | 가장 빠르게 그려지도록 최적화할 회전 각도 (도) | `0` (회전 없음) |
| `specialFlags` | `1`: `GL_TEXTURE_2D` 생성, `2`: PTB 고정밀 셰이더 필터링, `4`: 초고속 텍스처 생성 시도, `8`: 자동 밉맵 끔, `32`: 인자 없는 `Screen('Close')` 자동 닫힘 방지 | `0` |
| `floatprecision` | 색상 성분 정밀도 (`0`: 8비트 정수, `1`: 16비트 반정밀도 부동소수점, `2`: 32비트 단정밀도 부동소수점) | 일반 창 `0` / HDR 창 `2` |
| `textureOrientation` | 데이터 배치 변환 방식 (`0`: 표준 MATLAB 열 우선, `1`: 최적 형식 즉시 변환, `2`: 이미 최적 형식, `3`: 등방성 노이즈) | `0` |
| `textureShader` | 그리기 시 기본 텍스처 대신 실행할 사용자 GLSL 셰이더 프로그램 핸들 | `0` |

## 주의할 점

- 알파 채널 투명도(보통 `0` 완전 투명 ~ `255` 완전 불투명)가 화면에 반영되려면 먼저 `Screen('BlendFunction')`으로 알파 블렌딩을 활성화해야 합니다.
- `specialFlags = 1`(`GL_TEXTURE_2D`)은 `specialFlags = 2`·`4`와 자동 호환되지 않습니다. 또한 `specialFlags = 4`는 텍스처 스크롤이나 고정밀 필터링 품질이 떨어질 수 있으므로 자극이 올바르게 보이는지 검증한 뒤 사용합니다.
- `double` 행렬의 기대 입력 범위는 `Screen('ColorRange')`와 `floatprecision` 설정의 영향을 받으며, `floatprecision = 2`는 정밀도가 높지만 비디오 메모리를 2배 쓰고 처리 속도가 느려집니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-MakeTexture](https://psychtoolbox.org/docs/Screen-MakeTexture) · 확인: 2026-12-22 · 관련: [DrawTexture](DrawTexture.md), [TransformTexture](TransformTexture.md), [BlendFunction](BlendFunction.md), [ColorRange](ColorRange.md)</sub>
