# Datapixx('SetVideoPixelSyncLine') — 픽셀 동기 래스터 라인 설정

> 📘 원문 번역본: [Datapixx('SetVideoPixelSyncLine') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetVideoPixelSyncLine.md)

픽셀 동기(Pixel Sync) 트리거 픽셀 시퀀스를 특정 래스터 라인에서만 인식할지, 해당 라인을 검게 가릴지 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetVideoPixelSyncLine', 0, 1, 1);   % 0번 라인에서만 인식하고 검게 숨김
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `rasterLine` | 픽셀 시퀀스를 감지할 대상 래스터 라인 번호 | 필수 |
| `singleLine` | `1`이면 `rasterLine`에서만 인식, `0`이면 모든 래스터 라인에서 인식 | `1` |
| `blankLine` | `1`이면 `rasterLine`을 항상 검게 표시해 시퀀스를 숨김, `0`이면 일반 비디오 표시 | `1` |

## 주의할 점

- 픽셀 동기를 이용하면 지정 픽셀 시퀀스가 나타날 때까지 레지스터 캐시 쓰기를 지연시켜 입출력을 마이크로초 정밀도로 비디오에 동기화할 수 있습니다.
- Datapixx 리셋 직후 기본 동작은 비디오 프레임 어디에서나 픽셀 시퀀스를 인식하는 것입니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetVideoPixelSyncLine](https://psychtoolbox.org/docs/Datapixx-SetVideoPixelSyncLine) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
