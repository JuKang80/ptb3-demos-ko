# Datapixx('SetVideoClut') — 색상 룩업 테이블(CLUT) 전송

> 📘 원문 번역본: [Datapixx('SetVideoClut') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoClut.md)

256행 × 3열 색상 룩업 테이블(CLUT)을 Datapixx로 전송해 하드웨어 비디오 DAC 출력 색상을 정의합니다.

## 자주 쓰는 예시

```matlab
clut = repmat(linspace(0, 1, 256)', 1, 3);   % 256x3 선형 그레이스케일 CLUT
Datapixx('SetVideoClut', clut);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `clut` | `256 × 3` 행렬(각 열은 R·G·B 성분, 값 범위 `0`~`1`이 16비트 비디오 DAC `0`~`65535`에 대응) | 필수 |

## 주의할 점

- CLUT는 `LUT_48`(`L48`) 비디오 모드와 `M16` 비디오 모드의 오버레이에 사용됩니다.
- USB로 전송된 CLUT는 다음 수직 귀선 구간(vertical blanking interval)에 하드웨어 CLUT로 복사됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoClut](https://psychtoolbox.org/docs/Datapixx-SetVideoClut) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoMode')](Datapixx-SetVideoMode.md), [Datapixx('RegWrRdVideoSync')](Datapixx-RegWrRdVideoSync.md)</sub>
