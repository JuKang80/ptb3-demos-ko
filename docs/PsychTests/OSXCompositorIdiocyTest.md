# OSXCompositorIdiocyTest — macOS 컴포지터 Flip 간섭 테스트

> 📘 원문 번역본: [OSXCompositorIdiocyTest — 원문 충실 번역](../../docs-full-ko/PsychTests/OSXCompositorIdiocyTest.md)

macOS(OS X) 데스크톱 컴포지터가 전체 화면 창의 `Screen('Flip')` 페이지 플리핑을 방해하는지, 특히 이중 디스플레이·이중 창 구성에서 타이밍 결함이 발생하는지 점검하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
OSXCompositorIdiocyTest;          % 최대 번호 화면에서 단일 창 Flip 간섭 여부 확인
OSXCompositorIdiocyTest(1, 0);    % 화면 1을 테스트하고 화면 0에 방해 전체 화면 창 추가
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `testScreen` | 흑백 Flip 300회를 수행하며 깜빡임을 확인할 주 디스플레이 화면 번호 | 가장 큰 번호의 화면 |
| `distractorScreen` | 2단계(`PASS II`)에서 추가 전체 화면 창을 열어 둘 보조 디스플레이 화면 번호 | 보조 창 테스트 생략 |

## 주의할 점

- `PASS I`(단일 창)과 `PASS II`(방해 창 포함) 모두에서 흑백 깜빡임이 보여야 합니다. `PASS I`에서 깜빡이지 않으면 시스템 Flip 구현이 손상된 것이고, `PASS II`에서만 멈추면 단일 디스플레이는 정상이어도 이중 디스플레이(`stereoMode 10` 등)의 제시 타이밍과 타임스탬프가 손상된 상태입니다.
- 깜빡임이 안 보이면 데스크톱 컴포지터나 복사 스왑(copy swap)이 개입해 타이밍을 신뢰할 수 없습니다. 반대로 컴포지터가 삼중 버퍼로 동작할 때도 깜빡임이 보일 수 있으므로, 깜빡임만으로 타이밍이 100% 보장되지는 않습니다.
- 구형 macOS(AMD 기반 OS X 10.8.5 이중 창, NVIDIA 기반 OS X 10.9~10.10)에서 알려진 결함이 보고되었으며, AMD 이중 창 문제는 `Screen('Preference', 'ConserveVRAM', x)`(`16384` 또는 `8192`)가 우회책이 될 수 있습니다. 파일 위치는 `Psychtoolbox/PsychTests/OSXCompositorIdiocyTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OSXCompositorIdiocyTest](https://psychtoolbox.org/docs/OSXCompositorIdiocyTest) · 확인: 2026-12-25 · 관련: [Flip](../Screen/Flip.md), [Preference](../Screen/Preference.md), [PerceptualVBLSyncTest](PerceptualVBLSyncTest.md), [VBLSyncTest](VBLSyncTest.md)</sub>
