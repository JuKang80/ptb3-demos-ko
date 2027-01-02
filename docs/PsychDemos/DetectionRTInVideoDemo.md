# DetectionRTInVideoDemo — 동영상 사건 탐지 반응 시간 데모

> 📘 원문 번역본: [DetectionRTInVideoDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DetectionRTInVideoDemo.md)

동영상에서 특정 시각에 발생하는 사건을 참가자가 탐지할 때의 반응 시간(`reactionTime`)을 측정하는 데모입니다. 자동 동기화 오디오·영상 스트리밍 재생을 사용해 긴 동영상이나 소리가 포함된 동영상에서 프레임 표시와 키 입력 반응을 함께 기록합니다.

## 자주 쓰는 예시

```matlab
DetectionRTInVideoDemo;                             % 기본 내장 DualDiscs 충돌 동영상으로 10회 시행
DetectionRTInVideoDemo('stimulus.mov', 2.5, 20);    % 사용자 동영상, 2.5초 사건, 20회 시행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 재생할 동영상 파일 경로 | 기본 내장 DualDiscs 충돌 동영상 |
| `timeOfEvent` | 참가자가 탐지해야 할 사건 발생 시각 (초) | `1.16` (DualDiscs 접촉 시각) |
| `trials` | 실행할 총 시행 수 (`ESC` 키로 조기 종료 가능) | `10` |

## 주의할 점

- 전체 프레임을 미리 `Texture`로 메모리에 올리는 방식은 프레임 순서·타이밍 제어에 유리하지만, 준비 시간이 길고 메모리 사용량이 크며 소리를 영상과 동기화해 재생할 수 없습니다.
- 이 데모는 스트리밍 방식으로 긴 영상이나 오디오 동기화가 필요한 실험에 적합하며, 실행 중 `ESC` 키를 누르면 종료됩니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/DetectionRTInVideoDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DetectionRTInVideoDemo](https://psychtoolbox.org/docs/DetectionRTInVideoDemo) · 확인: 2026-12-26 · 관련: [SimpleMovieDemo](SimpleMovieDemo.md), [PlayMoviesDemo](PlayMoviesDemo.md)</sub>
