# ProceduralGaborDemo — 절차적 텍스처로 Gabor 패치 빠르게 그리기

> 📘 원문 번역본: [ProceduralGaborDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralGaborDemo.md)

미리 만든 이미지 `Texture` 대신 GPU의 절차적 GLSL 셰이더로 Gabor 패치를 실시간 계산·렌더링하는 데모입니다. 단순 표시뿐 아니라 최대 그리기 속도 벤치마크와 MATLAB 기준 코드 대비 수치 정확도 검증 기능까지 제공합니다.

## 자주 쓰는 예시

```matlab
ProceduralGaborDemo;        % 기본 대칭 원형 Gabor 표시(benchmark=0)
ProceduralGaborDemo(1, 0);  % 대칭 Gabor 최대 그리기 속도 벤치마크
ProceduralGaborDemo(2, 1);  % 비대칭 타원형 Gabor의 GPU vs MATLAB 오차 검증
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `benchmark` | 실행 모드 (`0`: 일반 Gabor 표시, `1`: 최대 그리기 속도 벤치마크, `2`: GPU vs MATLAB 기준 코드 최대 오차 및 오차 지도 검증) | `0` |
| `nonsymmetric` | `0`이면 대칭 원형 Gabor(더 빠름), `1`이면 가로세로비가 1이 아닌 타원형 Gabor 허용 | `0` |

## 주의할 점

- GLSL 버텍스·프래그먼트 셰이더를 지원하는 GPU에서만 동작합니다. 대칭 원형(`nonsymmetric=0`)으로 제한하면 그리기 속도가 추가로 빨라집니다(예: 2세대 MacBook Pro 기준 약 15% 향상).
- 성능과 수치 정확도는 GPU 모델·드라이버·OS에 따라 달라지므로 실험 전 `benchmark=2`로 시스템 정확도(최신 카드 기준 13~15비트 DAC 유효 해상도 수준)를 직접 확인합니다.
- 매 프레임 많은 Gabor를 그릴 때는 루프 내 개별 호출 대신 파라미터 행렬을 한 번에 넘기는 `Screen('DrawTextures')` 일괄 그리기를 사용합니다(`ProceduralGarboriumDemo` 참고). 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralGaborDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralGaborDemo](https://psychtoolbox.org/docs/ProceduralGaborDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralGabor](../PsychGLImageProcessing/CreateProceduralGabor.md), [ProceduralGarboriumDemo](ProceduralGarboriumDemo.md), [DrawTextures](../Screen/DrawTextures.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
