# AlphaRotateDemo — 가우시안 마스크 회전 격자 데모

> 📘 원문 번역본: [AlphaRotateDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/AlphaRotateDemo.md)

`Screen('DrawTexture')`와 Alpha 블렌딩을 이용해 가우시안 투명도 마스크가 씌워진 회전 격자 자극을 표시하는 데모입니다.

## 자주 쓰는 예시

```matlab
AlphaRotateDemo;        % 기본값(numFrames = 1, ifis = 2)으로 실행
AlphaRotateDemo(12, 1); % 격자 Texture 12장, 매 주사(1 IFI)마다 갱신
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numFrames` | 이동·회전 격자 애니메이션에 사용할 격자 Texture 개수 | `1` |
| `ifis` | 각 Texture를 그리는 사이에 기다릴 모니터 주사 횟수(IFI 배수) | `2` |

## 주의할 점

- 매 프레임마다 먼저 격자 Texture를 그린 뒤, 그 위에 가우시안 투명도 마스크 Texture를 덮어 선택된 영역 외부를 가립니다.
- PTB-3에서는 구버전 `Screen('CopyWindow')` 대신 `Screen('DrawTexture')`와 VBL 동기화(`Flip`)로 회전 자극을 렌더링합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/AlphaRotateDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AlphaRotateDemo](https://psychtoolbox.org/docs/AlphaRotateDemo) · 확인: 2026-12-26 · 관련: [AlphaImageDemo](AlphaImageDemo.md), [DrawTexture](../Screen/DrawTexture.md), [BlendFunction](../Screen/BlendFunction.md)</sub>
