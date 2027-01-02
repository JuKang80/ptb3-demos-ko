# MakeTextureTimingTest — Texture 생성·업로드·그리기 소요 시간 테스트

> 📘 원문 번역본: [MakeTextureTimingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/MakeTextureTimingTest.md)

지정한 크기·채널 수·정밀도의 Texture를 생성(`MakeTexture`), GPU 업로드(`PreloadTextures`), 그리기(`DrawTexture`)하는 데 걸리는 평균 소요 시간을 측정하는 벤치마크 함수입니다.

## 자주 쓰는 예시

```matlab
MakeTextureTimingTest;                                            % 기본 1024x1024 RGBA Texture 생성·업로드 측정
screenNumber = max(Screen('Screens'));
MakeTextureTimingTest(screenNumber, 1024, 1024, 3, 100, 2, 4, 0); % 평면 저장(specialFlags=4)으로 그리기까지 측정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenid` | 테스트를 실행할 화면 번호 | 가장 큰 번호의 화면 |
| `width` | Texture 가로 크기(픽셀) | `1024` |
| `height` | Texture 세로 크기(픽셀) | `1024` |
| `channels` | 색 채널 수 (`1`: 휘도, `2`: 휘도+Alpha, `3`: RGB, `4`: RGBA) | `4` |
| `nSamples` | 평균 소요 시간 계산에 사용할 반복 샘플 수 | `100` |
| `preload` | 측정 범위 (`0`: 생성만, `1`: GPU 업로드까지, `2`: 업로드 및 그리기까지) | `1` |
| `specialFlags` | `MakeTexture` 특수 플래그 (`4`: 평면 Texture 저장, 조건에 따라 속도 향상) | `0` |
| `precision` | 정밀도 (`0`: `uint8` 기반 8비트 정수, `-1`: `double` 기반 8비트 정수, `1`: 16 bpc 부동소수점/부호 있는 정수, `2`: 32 bpc 부동소수점) | `0` |

## 주의할 점

- 매 반복마다 `Screen('MakeTexture')`로 새 Texture를 만들고 GPU에 업로드한 뒤 삭제하므로, 비슷한 크기 Texture를 재사용하는 실제 실험보다 보수적인 최악(상한) 소요 시간을 보여 줍니다.
- `specialFlags = 4`(평면 Texture 저장)나 `uint8` 입력(`precision = 0`)과 `double` 입력(`precision = -1`)의 처리 속도 차이를 비교할 때 유용합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/MakeTextureTimingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MakeTextureTimingTest](https://psychtoolbox.org/docs/MakeTextureTimingTest) · 확인: 2026-12-25 · 관련: [MakeTexture](../Screen/MakeTexture.md), [PreloadTextures](../Screen/PreloadTextures.md), [DrawTexture](../Screen/DrawTexture.md), [DrawingIntoTexturesTest](DrawingIntoTexturesTest.md), [TextureChannelsTest](TextureChannelsTest.md)</sub>
