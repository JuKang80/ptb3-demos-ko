# DriftDemo3 — 2의 거듭제곱 텍스처 스크롤링 최소 코드 격자 데모

> 📘 원문 번역본: [DriftDemo3 — 원문 충실 번역](../../docs-full-ko/PsychDemos/DriftDemo3.md)

너비와 높이가 2의 거듭제곱인 정적 사인 격자 `Texture` 하나를 무한 반복(스크롤링) 모드로 그려 최소한의 코드로 이동 격자를 구현하는 데모입니다. 매 프레임 `Screen('DrawTexture')`의 `srcRect`를 이동시켜 그래픽 하드웨어가 텍스처 패턴을 주기적으로 감싸도록 합니다.

## 자주 쓰는 예시

```matlab
DriftDemo3;         % 기본값(초당 1사이클, 공간 주기 32픽셀)으로 실행
DriftDemo3(2, 64);  % 초당 2사이클, 공간 주기 64픽셀로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `cyclespersecond` | 격자 이동 속도(초당 사이클 수) | `1` |
| `p` | 격자 공간 주기(픽셀, 512를 나머지 없이 나누는 값이어야 함) | `32` |

## 주의할 점

- 텍스처 크기가 2의 거듭제곱(기본 512px)이어야 하고 `p`가 전체 크기를 정확히 나누어떨어져야 동작합니다. 임의 크기·마스크 격자는 `DriftDemo2`를, GPU 셰이더 기반 고속 렌더링은 `DriftDemo4`를 참고합니다.
- 60초가 지나거나 아무 키나 누르면 종료합니다. `Screen('DrawTexture')`는 MATLAB 행렬 표시에 쓰고 기본 도형은 창에 직접 그립니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo3.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DriftDemo3](https://psychtoolbox.org/docs/DriftDemo3) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo2](DriftDemo2.md), [DriftDemo4](DriftDemo4.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
