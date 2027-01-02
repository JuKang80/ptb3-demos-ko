# Datapixx('SetVideoHorizontalOverlayAlpha') — 수평 오버레이 알파 함수 설정

> 📘 원문 번역본: [Datapixx('SetVideoHorizontalOverlayAlpha') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoHorizontalOverlayAlpha.md)

수평 오버레이 모드에서 비디오 프레임 좌·우 절반 이미지를 블렌딩할 분리 가능 2차원 알파 테이블을 설정합니다.

## 자주 쓰는 예시

```matlab
alphaTable = ones(1, 1024);   % 앞 512개 XALPHA + 뒤 512개 YALPHA
Datapixx('SetVideoHorizontalOverlayAlpha', alphaTable);
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `alphaTable` | 512개 XALPHA 항목 뒤에 512개 YALPHA 항목이 이어지는 1024원소 배열(값 범위 `0`~`1`) | 필수 |

## 주의할 점

- `boundsRect` 내부 각 픽셀은 왼쪽 경계 거리로 XALPHA, 위쪽 경계 거리로 YALPHA를 인덱싱해 곱한 값을 최종 알파로 쓰므로 직사각형·가우시안 같은 분리 가능한 2차원 블렌딩을 구성할 수 있습니다.
- 알파가 `0`이면 왼쪽 절반 이미지, `1`이면 오른쪽 절반 이미지가 표시되며, 전원 인가 시 기본값은 모두 `1`(오른쪽 절반 단색 오버레이)입니다.
- `SetVideoHorizontalOverlayBounds`는 한 비디오 프레임 안에서도 여러 번 갱신할 수 있어 OpenGL 페이지 Flip 없이 초저지연 시선 연동(gaze-contingent) 디스플레이를 구현할 수 있습니다. 예시는 `DatapixxGazeContingentDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha](https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalOverlayAlpha) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableVideoHorizontalOverlay')](Datapixx-EnableVideoHorizontalOverlay.md), [Datapixx('SetVideoHorizontalOverlayBounds')](Datapixx-SetVideoHorizontalOverlayBounds.md)</sub>
