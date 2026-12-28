# Screen('BlendFunction') — 알파 블렌딩과 색상 쓰기 마스크 설정

> 📘 원문 번역본: [Screen('BlendFunction') — 원문 충실 번역](../../docs-full-ko/Screen/BlendFunction.md)

지정한 창의 알파 블렌딩 모드와 색상 채널별 쓰기 마스크를 조회하거나 변경하고, 이전 설정을 반환합니다.

## 자주 쓰는 예시

```matlab
% 안티앨리어싱·마스크 텍스처용 표준 알파 블렌딩 활성화
Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
% 빨강·초록 채널만 쓰기 허용하고 이전 설정 저장
[oldSrc, oldDst, oldMask] = Screen('BlendFunction', win, GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA, [1 1 0 0]);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowIndex` | 설정을 조회·변경할 온스크린 창, 오프스크린 창 또는 텍스처 핸들 | 생략 불가 |
| `sourceFactorNew` | 새로 그리는 원본 색상의 블렌딩 계수 (초기 기본값 `GL_ONE`) | 현재 설정 조회 |
| `destinationFactorNew` | 창에 이미 있는 대상 색상의 블렌딩 계수 (초기 기본값 `GL_ZERO`) | 현재 설정 조회 |
| `colorMaskNew` | `[R G B A]` 채널별 쓰기 마스크 (`0` 초과 허용, `0` 차단) | `[1 1 1 1]` (모든 채널 허용) |

반환값 `[sourceFactorOld, destinationFactorOld, colorMaskOld]`로 직전 블렌딩 계수와 색상 쓰기 마스크를 돌려줍니다.

## 주의할 점

- 초기 기본값(`GL_ONE`, `GL_ZERO`)은 블렌딩이 꺼져 있어 새 그리기가 기존 픽셀을 완전히 덮어씁니다. `DrawLines`·`DrawDots`의 안티앨리어싱과 `DrawTexture`의 마스크 자극에는 `GL_SRC_ALPHA`, `GL_ONE_MINUS_SRC_ALPHA` 설정이 필수입니다.
- 블렌딩 모드와 색상 쓰기 마스크는 창·텍스처 단위로 독립 유지됩니다.
- 사용 가능한 전체 블렌딩 상수와 수식은 `help PsychAlphaBlending`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-BlendFunction](https://psychtoolbox.org/docs/Screen-BlendFunction) · 확인: 2026-12-22 · 관련: [DrawDots](DrawDots.md), [DrawLines](DrawLines.md), [DrawTexture](DrawTexture.md)</sub>
