# Datapixx('SetVideoHorizontalSplit') — 이중 비디오 출력 구동 방식 설정

> 📘 원문 번역본: [Datapixx('SetVideoHorizontalSplit') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoHorizontalSplit.md)

Datapixx의 독립 아날로그 출력 두 개(VGA1·VGA2)에 동일 이미지를 복제(MIRROR)할지, 좌·우 절반을 분할(SPLIT)할지 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoHorizontalSplit', 1);   % 0=MIRROR, 1=SPLIT, 2=AUTO
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 이중 출력 모드(`0`=MIRROR: VGA1·VGA2 동일 이미지, `1`=SPLIT: VGA1 왼쪽/VGA2 오른쪽 절반, `2`=AUTO: 가로 해상도가 세로의 2배 이상이면 자동 SPLIT) | 필수(장치 기본 `2`) |

## 주의할 점

- MIRROR 모드는 실험자용 콘솔 모니터 복제에, SPLIT 모드는 하플로스코프(haploscope) 등 완벽히 동기화된 이중 디스플레이 구성에 적합합니다.
- 현재 수평 분할 상태는 `GetVideoStatus`로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoHorizontalSplit](https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalSplit) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
