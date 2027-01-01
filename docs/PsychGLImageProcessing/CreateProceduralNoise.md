# CreateProceduralNoise — GPU 실시간 노이즈 패치 프로시저럴 텍스처 생성

> 📘 원문 번역본: [CreateProceduralNoise — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreateProceduralNoise.md)

OpenGL GLSL 셰이더로 Perlin 계열 랜덤 노이즈 자극 패치를 GPU에서 빠르게 생성해 그리는 프로시저럴 텍스처를 만듭니다.

## 자주 쓰는 예시

```matlab
[noiseid, noiserect] = CreateProceduralNoise(win, 256, 256, 'ClassicPerlin', [0.5 0.5 0.5 0]);
dstRect = OffsetRect(noiserect, xc, yc);
Screen('DrawTexture', win, noiseid, [], dstRect, [], [], [], modulateColor, [], [], [contrast, seed, 0, 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 온스크린 창 핸들 | 생략 불가 |
| `width`, `height` | 노이즈 패치의 최대 2D 크기 (픽셀) | 생략 불가 |
| `noiseType` | 노이즈 알고리즘 이름 (`'Perlin'` 또는 `'ClassicPerlin'`) | `'ClassicPerlin'` |
| `backgroundColorOffset` | 최종 RGBA 색상에 더할 오프셋 색상 | `[0 0 0 0]` |
| `param1`, `param2`, `...` | 선택한 노이즈 함수 전용 추가 매개변수 | 생략 가능 |

반환값 `[noiseid, noiserect]`는 `Screen('DrawTexture(s)')`에 전달할 프로시저럴 텍스처 핸들과 지지 영역 사각형입니다.

## 주의할 점

- `Screen('DrawTexture')`의 `auxParameters`에 `[contrast, seed, 0, 0]`을 전달해 진폭(`contrast`)과 의사난수 시드(`seed`)를 제어하며, `modulateColor`로 기본 색상을 조절합니다.
- 공간 왜곡을 피하려면 그리기 대상 사각형 `dstRect`의 크기를 `noiserect`와 동일하게 맞춥니다.
- 여러 노이즈 패치를 동시에 그릴 때는 [DrawTextures](../Screen/DrawTextures.md)를 사용하면 훨씬 빠릅니다.

---
<sub>출처: [psychtoolbox.org/docs/CreateProceduralNoise](https://psychtoolbox.org/docs/CreateProceduralNoise) · 확인: 2026-12-26 · 관련: [ProceduralNoiseDemo](../PsychDemos/ProceduralNoiseDemo.md), [DrawTexture](../Screen/DrawTexture.md), [DrawTextures](../Screen/DrawTextures.md)</sub>
