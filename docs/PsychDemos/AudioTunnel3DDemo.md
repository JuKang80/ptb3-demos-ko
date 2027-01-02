# AudioTunnel3DDemo — OpenAL 3D 공간 음향 터널 데모

> 📘 원문 번역본: [AudioTunnel3DDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/AudioTunnel3DDemo.md)

OpenAL(MOAL)을 사용해 여러 음원이 배치된 터널 속을 걸어가는 듯한 3D 공간 음향 착각을 시연하는 데모입니다.

## 자주 쓰는 예시

```matlab
AudioTunnel3DDemo; % 인자 없이 실행 (Space로 이동 모드 전환, ESC로 종료)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 이 데모는 입력 인자를 받지 않습니다. | - |

## 주의할 점

- 3D 공간 음향을 제대로 체감하려면 올바르게 구성된 다중 스피커 시스템이나 고품질 사운드카드에 연결한 헤드폰이 필요합니다.
- MATLAB용 OpenAL은 일부 플랫폼에서만 지원되므로, 지원되지 않는 환경에서는 오류와 함께 즉시 중단될 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/AudioTunnel3DDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AudioTunnel3DDemo](https://psychtoolbox.org/docs/AudioTunnel3DDemo) · 확인: 2026-12-26 · 관련: [AudioTunnel3DDemo2](AudioTunnel3DDemo2.md), [InitializeMatlabOpenAL](../PsychSound/InitializeMatlabOpenAL.md), [MOAL](../PsychSound/MOAL.md)</sub>
