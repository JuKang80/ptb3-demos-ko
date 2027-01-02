# PsychProPixx('GetImageBuffer') — 자극을 그릴 오프스크린 창 가져오기

ProPixx 고속 표시 모드에서 `QueueImage`에 전달할 수 있는 알맞은 크기(온스크린 창 너비·높이의 절반)의 오프스크린 창 핸들을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
image = PsychProPixx('GetImageBuffer');
Screen('FillOval', image, [255 255 255], [100 100 200 200]);
presenting = PsychProPixx('QueueImage', image);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 고속 표시용 서브프레임 크기에 맞춘 오프스크린 창 핸들 반환 | — |

## 주의할 점

- 먼저 `PsychProPixx('SetupFastDisplayMode', ...)`로 고속 표시 모드를 초기화한 뒤 호출해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('SetupFastDisplayMode')](PsychProPixx-SetupFastDisplayMode.md), [PsychProPixx('QueueImage')](PsychProPixx-QueueImage.md)</sub>
