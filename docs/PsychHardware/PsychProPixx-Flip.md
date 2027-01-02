# PsychProPixx('Flip') — 대기 중인 이미지 수동 Flip

`PsychProPixx('QueueImage', image, -1)`로 자동 Flip을 보류했을 때, 대기열에 모인 합성 이미지의 실제 화면 Flip을 수동으로 실행하는 명령입니다.

## 자주 쓰는 예시

```matlab
presenting = PsychProPixx('QueueImage', image, -1);
if presenting == 1
    presenting = PsychProPixx('Flip', tWhen);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `tWhen` | 합성 이미지를 제시할 목표 시각(`Screen('Flip')`의 `when`과 동일) | 다음 비디오 새로고침 |

## 주의할 점

- 반환값 `presenting`은 오프라인 타임스탬프 모드(`flipmethod=2`)에서 `1`, 일반 모드에서는 합성 이미지 시작 시점의 Flip 타임스탬프, 대기열에만 추가된 경우 `0`입니다.
- `QueueImage`와 실제 `Flip` 사이에 CPU 연산을 배치해 CPU 계산과 GPU 렌더링을 겹칠 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychProPixx](https://psychtoolbox.org/docs/PsychProPixx) · 확인: 2026-12-25 · 관련: [PsychProPixx](PsychProPixx.md), [PsychProPixx('QueueImage')](PsychProPixx-QueueImage.md), [Flip](../Screen/Flip.md)</sub>
