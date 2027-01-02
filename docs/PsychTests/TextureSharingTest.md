# TextureSharingTest — OpenGL 컨텍스트 간 Texture 공유 테스트

> 📘 원문 번역본: [TextureSharingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/TextureSharingTest.md)

한 온스크린 창에서 만든 Texture를 다른 온스크린 창에서도 문제없이 그릴 수 있는지 OpenGL 컨텍스트 자원 공유 기능을 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
TextureSharingTest;  % 두 개의 온스크린 창을 열어 동일 Texture 공유 렌더링 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자를 받지 않는 테스트 함수 | — |

## 주의할 점

- 첫 번째 창에서 생성한 Texture를 두 번째 창에도 정상적으로 표시해야 하며, 실패할 경우 해당 시스템의 GPU 드라이버 버그를 의심해야 합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/TextureSharingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/TextureSharingTest](https://psychtoolbox.org/docs/TextureSharingTest) · 확인: 2026-12-25 · 관련: [Screen('MakeTexture')](../Screen/MakeTexture.md), [Screen('OpenWindow')](../Screen/OpenWindow.md), [TextureChannelsTest](TextureChannelsTest.md)</sub>
