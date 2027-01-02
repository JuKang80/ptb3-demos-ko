# AlphaImageDemo — 가우시안 마스크 이미지 블렌딩 데모

> 📘 원문 번역본: [AlphaImageDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/AlphaImageDemo.md)

`Screen('DrawTexture')`와 OpenGL Alpha 블렌딩을 사용해 마우스 커서 위치에 가우시안 투명도 마스크를 씌운 이미지를 표시하는 데모입니다.

## 자주 쓰는 예시

```matlab
AlphaImageDemo; % 인자 없이 실행 (커서 위치에 가우시안 마스크 이미지 표시)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 이 데모는 입력 인자를 받지 않습니다. | - |

## 주의할 점

- 매 프레임마다 먼저 원본 이미지 Texture를 그리고, 그 위에 가우시안 투명도 마스크 Texture를 덧그려 선택된 영역만 남기며 총 2개의 Texture만 사용합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/AlphaImageDemo/AlphaImageDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaImageDemo](https://psychtoolbox.org/docs/AlphaImageDemo) · 확인: 2026-12-26 · 관련: [AlphaRotateDemo](AlphaRotateDemo.md), [DriftDemo](DriftDemo.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
