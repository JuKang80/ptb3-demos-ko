# ExpandingRingsDemo — 절차적 텍스처로 확장 고리 자극 그리기 데모

> 📘 원문 번역본: [ExpandingRingsDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ExpandingRingsDemo.md)

GLSL 셰이더와 Psychtoolbox 순수 가상 절차적 텍스처(procedural texture)로 확장·이동하는 동심원 고리 자극을 실시간 생성하는 데모입니다. 메모리에 이미지 행렬을 미리 만들지 않고 `Screen('DrawTexture')` 호출 시 GPU가 각 출력 픽셀을 즉석에서 계산합니다.

## 자주 쓰는 예시

```matlab
ExpandingRingsDemo;     % 기본값(ringtype=0, 경계가 뚜렷한 빨강-노랑 고리) 실행
ExpandingRingsDemo(1);  % 부드러운 사인파 전환 고리(ringtype=1) 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `ringtype` | 고리 경계 전환 형태 (`0`: 빨강·노랑 고리 경계가 뚜렷함, `1`: 사인파로 부드럽게 전환) | `0` |

## 주의할 점

- 하드웨어 프래그먼트 셰이더를 지원하는 그래픽 하드웨어에서만 동작합니다.
- 셰이더 프로그램은 `Screen('DrawTexture')`의 보조 매개변수로 동적 값을 전달받아 매 프레임 자극을 갱신합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ExpandingRingsDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ExpandingRingsDemo](https://psychtoolbox.org/docs/ExpandingRingsDemo) · 확인: 2026-12-26 · 관련: [DrawTexture](../Screen/DrawTexture.md), [DriftDemo4](DriftDemo4.md), [ProceduralGaborDemo](ProceduralGaborDemo.md)</sub>
