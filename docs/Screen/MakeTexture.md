# Screen('MakeTexture')

> 📘 원문 번역본: [Screen('MakeTexture') — 원문 충실 번역](../../docs-full-ko/Screen/MakeTexture.md)

- **원문 URL**: https://psychtoolbox.org/docs/Screen-MakeTexture
- **확인 날짜**: 2026-12-22
- **번역 범위**: 공식 `Screen('MakeTexture')` 문서 전체 요약·재구성 (이미지 행렬 채널·알파·HDR, `optimizeForDrawAngle`, `specialFlags`, `floatprecision`, `textureOrientation`, `textureShader`). 단, 문서에 미기재된 `specialFlags` 비트 값 및 `specialFlags == 4`의 GPU별 최대 이미지 크기 제한은 원문 미확인(`미확인`).

## 개요

`Screen('MakeTexture')`는 2D 또는 3D 행렬 `imageMatrix`를 OpenGL **텍스처**로 변환하고, 이후 `Screen('DrawTexture')`에 전달할 수 있는 핸들(`textureIndex`)을 반환합니다. OpenGL 기반 Psychtoolbox에서는 애니메이션 중 빠른 이미지 그리기를 위해 텍스처가 기존 오프스크린 창을 대체합니다.

```matlab
textureIndex = Screen('MakeTexture', WindowIndex, imageMatrix ...
    [, optimizeForDrawAngle=0] [, specialFlags=0] [, floatprecision] ...
    [, textureOrientation=0] [, textureShader=0]);
```

## 입력 행렬 (`imageMatrix`)과 색상·알파

- **지원 채널 구성**: 단색 휘도 1채널(Luminance), LA(휘도+알파), RGB, RGBA(A는 픽셀 투명도 알파).
- **알파 범위**: 일반적으로 `0`(완전 투명) ~ `255`(완전 불투명)이며, 투명도가 실제 화면에 적용되려면 `Screen('BlendFunction', ...)`으로 알파 블렌딩을 활성화해야 합니다.
- **색상 범위 및 HDR**: `double` 정밀도 `imageMatrix`의 기대 입력 범위는 `Screen('ColorRange')` 및 `floatprecision` 설정의 영향을 받습니다. 부모 창 `WindowIndex`가 HDR 디스플레이 창이면 기본적으로 부동소수점 텍스처가 생성되며, `uint8` 행렬은 실제 HDR 색상 범위 이미지와 어울리도록 HDR 색공간의 적절한 하위 범위로 재매핑됩니다.

## 주요 선택 인자

### 1. `optimizeForDrawAngle` (기본값 `0`)
- 지정한 회전 각도에서 특히 빠르게 그려지도록 텍스처를 최적화합니다. 기본값 `0`은 정립(회전 없음) 그리기에 최적화합니다.

### 2. `specialFlags` (기본값 `0`)
원문에서 직접 확인된 플래그 값은 다음과 같습니다.

| 값 | 동작 및 유의사항 |
|---|---|
| `1` | 너비·높이가 2의 거듭제곱(예: `64×64`, `256×256`, `512×512`)이거나 GPU가 비-2의 거듭제곱(NPOT) 텍스처를 지원하면 OpenGL `GL_TEXTURE_2D` 형식으로 생성. 이동 격자 애니메이션, OpenGL 3D 함수 연동, 블러링에 유용. 현재 `specialFlags` `2` 또는 `4`와는 자동 호환되지 않음 |
| `2` | 하드웨어 내장 이중선형(bilinear) 필터링 대신 PTB 자체 고품질 프래그먼트 **셰이더** 기반 필터링 사용(프래그먼트 셰이더 지원 하드웨어 필요, 더 느리지만 일부 하드웨어에서 정밀도 향상). 부동소수점 텍스처나 `Screen('ColorRange')`의 비클램핑(unclamped) 색상 처리 시 하드웨어가 고정밀을 보장하지 못하면 PTB가 자체 셰이더 우회를 자동 활성화 |
| `4` | 초고속 텍스처 생성 경로 시도(일부 시스템에서 최소 10배 이상 빠를 수 있음). 최신 GPU·특정 최대 이미지 크기에서만 동작하며, 텍스처 스크롤이나 고정밀 필터링 등이 동작하지 않거나 품질이 떨어질 수 있어 자극이 올바르게 보이는지 검증 후 사용. `imread()` 같은 `uint8` 입력의 표준 8비트 정수 텍스처에서 가장 큰 가속 효과가 기대되며, `double` 입력의 8비트 정수 LA/RGB 텍스처에도 유효 |
| `8` | `GL_TEXTURE_2D` 텍스처의 자동 밉맵(mipmap) 생성 비활성화 |
| `32` | 인자 없는 `Screen('Close')` 호출 시 자동 닫힘 방지(`Screen('Close', textureIndex)`로 직접 닫아야 함) |

### 3. `floatprecision`
텍스처의 색상 성분 저장·처리 정밀도를 지정합니다.

| 값 | 저장 형식 및 특징 |
|---|---|
| `0` (일반 모드 기본값) | 색상 성분당 8비트 부호 없는 정규화(`unorm`) 정수. 일반 디스플레이에서 `imread()` 표준 이미지를 표시하는 데 적합 |
| `1` | 16비트 반정밀도 부동소수점(`fp16`). 대부분 표시 목적에 적합하고 최신 그래픽 하드웨어에서 빠름. 16비트 부동소수점 미지원 시: 비-HDR 모드에서는 지원 시 15비트 부호 있는 정수 텍스처로 대체(더 정밀하나 `[-1.0, 1.0]` 범위 밖 저장 불가), HDR 창에서는 함수 실패, OpenGL-ES 하드웨어에서는 32비트 부동소수점 텍스처 선택 |
| `2` (HDR 온스크린 창 기본값) | 색상 성분당 32비트 단정밀도 부동소수점. 복잡한 연산·영상 처리와 HDR에 유용하지만 더 느리고 비디오 메모리를 2배 사용 |

- 원문 그대로: 부모 창 `WindowIndex`가 HDR 온스크린 창이면 HDR 모드의 높은 색상 정밀도와 넓은 값 범위를 `accomodate`하기 위해 `floatprecision` 기본값이 `0` 대신 `2`가 됩니다.
- **[역주]** 원문에 `"accomodate"`(`accommodate`의 오타)가 있습니다. (또한 원문에 `"hardwares"`·`"textures color component"`처럼 소유격 아포스트로피가 빠진 표기가 일부 있습니다.)

### 4. `textureOrientation` (기본값 `0`)
`Screen('TransformTexture')` 등 영상 처리 시 데이터 배치 변환 여부를 제어합니다.

| 값 | 의미 |
|---|---|
| `0` (기본값) | 표준 MATLAB 열 우선(column-major) 형식. 일반 그리기에는 효율적이나 `TransformTexture` 사용 시 필요 시점에 변환 수행 |
| `1` | 최적화된 형식으로 즉시 변환 요청 |
| `2` | MATLAB 행렬이 이미 최적 형식으로 변환되어 있음을 알림(추가 변환 생략) |
| `3` | 완전 등방성(isotropic) 텍스처로 방향성이 없어 변환 불필요(무작위 노이즈 등 비상관 픽셀 분포에만 적합) |

### 5. `textureShader` (기본값 `0`)
- OpenGL GLSL **셰이더** 프로그램 핸들을 전달하면 `Screen('DrawTexture')`로 그릴 때 기본 텍스처 그리기 대신 해당 셰이더가 바인딩·실행됩니다.
- 주요 용도:
  1. 텍스처에 대한 간단한 즉석(on-the-fly) 영상 처리
  2. 절차적 셰이딩(procedural shading): 실제 이미지 대신 픽셀별 파라미터만 담아 두고, 그리기 시점에 수식으로 가보 패치 같은 자극을 실시간 계산
- 참고: `Screen('SetOpenGLTexture')`를 사용하면 실제 데이터 행렬 없이 셰이더와 가상 크기만으로 가상 텍스처를 생성할 수 있습니다.

## 원문 미확인 사항

- `specialFlags`에서 원문에 기재되지 않은 비트 값(예: `16`)과 각 플래그의 정확한 비트 조합 제약: `미확인`
- `specialFlags == 4`가 허용하는 구체적인 최대 이미지 크기: `미확인`

## 관련 함수

- `Screen('DrawTexture')`, `Screen('TransformTexture')`, `Screen('BlendFunction')`
