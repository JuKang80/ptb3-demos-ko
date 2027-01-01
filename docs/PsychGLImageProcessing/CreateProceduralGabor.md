# CreateProceduralGabor — GPU 실시간 가보(Gabor) 패치 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralGabor — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralGabor.md)

OpenGL GLSL 셰이더를 이용해 가보(Gabor) 자극 패치를 GPU에서 빠르고 정확하게 그리는 프로시저럴 텍스처를 생성합니다.

## 자주 쓰는 예시

```matlab
[gaborid, gaborrect] = CreateProceduralGabor(win, 300, 300, 0, [0.5 0.5 0.5 0], 1, 0.5);
dstRect = OffsetRect(gaborrect, xc, yc);
Screen('DrawTexture', win, gaborid, [], dstRect, angle, [], [], ...
    modulateColor, [], kPsychDontDoRotation, [phase+180, freq, sc, contrast, aspectratio, 0, 0, 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width`, `height` | 가보의 최대 수학적 지지 영역 크기 (픽셀) | 생략 불가 |
| `nonSymmetric` | `0`이 아니면 타원형 가우시안 포락선(`aspectratio` 지원) 활성화 (연산 비용 증가) | `0` |
| `backgroundColorOffset` | 최종 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |
| `disableNorm` | `1`이면 내부 정규화 계수 `1/(sqrt(2*pi)*sc)` 비활성화 | `0` |
| `contrastPreMultiplicator` | 그리기 시 요청하는 `contrast` 값에 미리 곱할 스케일 계수 | `1` |
| `validModulationRange` | 가보 변조 출력값의 클램핑 범위 (예: `[0, 2]`로 음수 반파 차단) | `[-2, 2]` |

반환값 `[gaborid, gaborrect]`는 `Screen('DrawTexture(s)')`에 넘길 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- 정규화 0–1 색상 범위와 0.5 회색 배경, 선형 감마 환경에서 `disableNorm=1`, `contrastPreMultiplicator=0.5`, `modulateColor=[1 1 1 0]`으로 설정하면 `DrawTexture`의 `contrast` 인자가 마이켈슨 대비(Michelson contrast)와 일치합니다.
- `width`×`height`가 너무 작으면 가보 가장자리가 잘리고, 너무 크면 그리기 속도가 떨어집니다. 공간 왜곡을 막으려면 `dstRect` 크기를 `gaborrect`와 같게 유지합니다.
- 다수의 가보 패치를 한 프레임에 그릴 때는 `DrawTexture` 반복 대신 [DrawTextures](../Screen/DrawTextures.md)를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralGabor](https://psychtoolbox.org/docs/CreateProceduralGabor) · 확인: 2026-12-26 · 관련: [ProceduralGaborDemo](../PsychDemos/ProceduralGaborDemo.md), [ProceduralGarboriumDemo](../PsychDemos/ProceduralGarboriumDemo.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
