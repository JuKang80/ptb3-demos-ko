# TextureChannelsTest — 행렬 채널과 RGBA Texture 대응 테스트

> 📘 원문 번역본: [TextureChannelsTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextureChannelsTest.md)

MATLAB 이미지 행렬의 각 층이 `Screen('MakeTexture')`의 R, G, B, Alpha 채널에 올바른 순서로 매핑되는지 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
TextureChannelsTest;  % 키를 누를 때마다 빨강 -> 초록 -> 파랑 -> 검정 순서 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자를 받지 않는 테스트 함수 | — |

## 주의할 점

- 키를 누를 때마다 검은 배경 위에 빨간 사각형, 초록 사각형, 파란 사각형, 검은 화면 순서로 표시돼야 합니다.
- 다른 색이 나오거나 순서가 바뀌면 `Screen('MakeTexture')`의 RGBA 채널 경로나 시스템 엔디언(endian) 처리에 문제가 있는 상태입니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextureChannelsTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextureChannelsTest](https://psychtoolbox.org/docs/TextureChannelsTest) · 확인: 2026-12-26 · 관련: [Screen('MakeTexture')](../Screen/MakeTexture.md), [Screen('DrawTexture')](../Screen/DrawTexture.md), [TextureSharingTest](TextureSharingTest.md)</sub>
