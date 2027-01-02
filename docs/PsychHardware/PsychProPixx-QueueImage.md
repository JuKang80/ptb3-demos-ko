# PsychProPixx('QueueImage') — 제시할 서브프레임 이미지 큐에 넣기

오프스크린 창 또는 Texture 이미지를 ProPixx 고속 표시 대기열에 추가하고, 한 합성 프레임 분량이 채워지면 화면에 제시(또는 수동 Flip 신호 반환)하는 명령입니다.

## 자주 쓰는 예시

```matlab
image = PsychProPixx('GetImageBuffer');
% image에 자극을 그린 뒤 대기열에 추가
presenting = PsychProPixx('QueueImage', image);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `image` | 온스크린 창 너비·높이 절반 크기의 Texture 또는 `GetImageBuffer` 오프스크린 창 | 필수 |
| `tWhen` | 제시 목표 시각(`Screen('Flip')` 전달). `-1`이면 자동 Flip을 실행하지 않고 수동 Flip 필요 시 `1` 반환 | 다음 비디오 새로고침 |

## 주의할 점

- 반환값 `presenting`은 대기열에만 들어간 경우 `0`, 실제 제시가 일어나면 `flipmethod=2`에서 `1`, 그 외 모드에서는 합성 이미지의 Flip 타임스탬프입니다.
- `tWhen=-1`을 쓰고 `presenting==1`일 때 `PsychProPixx('Flip', tWhen)`을 호출하면 CPU 계산과 GPU 렌더링을 겹칠 수 있습니다(`flipmethod=0`·`1`에서 유용).

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('GetImageBuffer')](PsychProPixx-GetImageBuffer.md), [PsychProPixx('Flip')](PsychProPixx-Flip.md)</sub>
