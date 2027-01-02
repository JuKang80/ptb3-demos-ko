# AudioTunnel3DDemo2 — OpenAL 3D 공간 음향 터널 데모 2

> 📘 원문 번역본: [AudioTunnel3DDemo2 — 원문 충실 번역](../../docs-full-ko/PsychDemos/AudioTunnel3DDemo2.md)

OpenAL(MOAL)을 사용해 청취자 주변을 통과하는 음원으로 터널 속을 걷는 듯한 3D 공간 음향 효과를 시연하는 데모입니다.

## 자주 쓰는 예시

```matlab
AudioTunnel3DDemo2;        % 기본 음원(idx = 1)과 정방향(fdir = 1)으로 실행
AudioTunnel3DDemo2(2, -1); % 다른 예제 WAV 음원을 반대 방향 이동으로 재생
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `idx` | `PsychDemos/SoundFiles/` 폴더에서 선택할 `.wav` 음원 인덱스 오프셋 | `1` |
| `fdir` | 음원의 Z축 이동 방향 부호(`1`: 정방향, `-1`: 역방향) | `1` |

## 주의할 점

- 청취자를 원점에 고정하고 단일 음원이 Z축을 따라 이동하도록 구성되어 있으며, `Space` 키로 자동 이동과 마우스 제어를 전환하고 `ESC` 키로 종료합니다.
- 다중 스피커 시스템이나 고품질 헤드폰 환경이 필요하며, MATLAB용 OpenAL이 지원되지 않는 플랫폼에서는 오류와 함께 즉시 중단될 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/AudioTunnel3DDemo2.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/AudioTunnel3DDemo2](https://psychtoolbox.org/docs/AudioTunnel3DDemo2) · 확인: 2026-12-26 · 관련: [AudioTunnel3DDemo](AudioTunnel3DDemo.md), [InitializeMatlabOpenAL](../PsychSound/InitializeMatlabOpenAL.md), [MOAL](../PsychSound/MOAL.md)</sub>
