# Datapixx('GetVideoLine') — 최상단 비디오 래스터 라인 픽셀 읽기

> 📘 원문 번역본: [Datapixx('GetVideoLine') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetVideoLine.md)

가장 최근 비디오 프레임의 맨 위 래스터 라인 픽셀 값을 Datapixx 내부 라인 버퍼에서 로컬 호스트로 읽어오는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
topLineRgb = Datapixx('GetVideoLine', 8);  % 최상단 왼쪽 8픽셀의 RGB(3×8) 읽기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `nPixels` | 읽어올 픽셀 수(최대 `2048`) | 디스플레이 수평 해상도 |
| `pixels` *(반환)* | `3 × nPixels` 2차원 배열(행=R/G/B 8비트 부호 없는 값, 열=픽셀) | — |

## 주의할 점

- 디스플레이 감마 테이블로 인해 프레임 버퍼 값과 실제 전송 픽셀 값이 다를 수 있으므로 `RegWrPixelSync`·`RegWrRdPixelSync`용 `pixelSequence`를 확인할 때 이 함수를 사용합니다.
- `nPixels`가 수평 해상도보다 크면 수평 블랭킹 구간 데이터나 다음 래스터 라인 픽셀까지 포함됩니다.
- 내부 라인 버퍼 쓰기와 비동기로 동작하므로 프레임 경계에서 최상단 줄이 바뀌는 도중 호출하면 이전·새 프레임 데이터가 섞일 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetVideoLine](https://psychtoolbox.org/docs/Datapixx-GetVideoLine) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md), [Datapixx('RegWrRdPixelSync')](Datapixx-RegWrRdPixelSync.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
