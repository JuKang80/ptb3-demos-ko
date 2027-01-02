# Datapixx('SetVideoStereoEye') — VESA 스테레오 커넥터 눈 신호 수동 설정

> 📘 원문 번역본: [Datapixx('SetVideoStereoEye') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoStereoEye.md)

VESA 스테레오 커넥터가 왼쪽 눈 신호를 낼지 오른쪽 눈 신호를 낼지 수동으로 지정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoStereoEye', 1);   % 1=왼쪽 눈, 0=오른쪽 눈
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `eye` | 출력할 스테레오 눈 신호(`1`=왼쪽 눈, `0`=오른쪽 눈) | 필수 |

## 주의할 점

- 이 명령은 수동 제어가 반드시 필요한 경우에만 사용합니다.
- 스테레오 고글을 안정적으로 구동하려면 Datapixx가 VESA 신호를 자동 제어하는 `SetVideoVerticalStereo` 사용이 권장됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoStereoEye](https://psychtoolbox.org/docs/Datapixx-SetVideoStereoEye) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetVideoVerticalStereo')](Datapixx-SetVideoVerticalStereo.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
