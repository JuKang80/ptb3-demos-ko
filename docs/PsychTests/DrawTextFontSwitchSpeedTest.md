# DrawTextFontSwitchSpeedTest — 텍스트 폰트 설정 전환 속도 벤치마크

> 📘 원문 번역본: [DrawTextFontSwitchSpeedTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DrawTextFontSwitchSpeedTest.md)

`Screen('DrawText')` 호출 사이에 텍스트 크기·스타일·폰트 패밀리를 번갈아 전환할 때의 그리기 속도를 기준선(설정 고정)과 비교 측정하는 벤치마크 함수입니다.

## 자주 쓰는 예시

```matlab
DrawTextFontSwitchSpeedTest;  % 각 조건을 1,000회 반복 측정 후 속도 요약 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 조건별 1,000회 반복 벤치마크를 실행하고 결과 요약 출력 | — |

## 주의할 점

- 텍스트 설정이 바뀌면 `Screen`은 새 폰트 파일을 읽고 글리프를 래스터화해 OpenGL Texture로 업로드해야 하므로, 캐시되지 않거나 처음 사용하는 설정에서는 그리기 속도가 약 10~15배 느려집니다.
- Linux 텍스트 렌더러는 최대 약 40개의 텍스트 설정 조합을 캐시해 반복 사용 시 추가 비용 없이 빠르게 그리며, 한도를 넘으면 가장 덜 쓴 설정부터 교체합니다.
- 다른 운영체제에서는 폰트 설정 캐시가 동작하지 않아 설정이 고정되어 있어도 전반적인 텍스트 그리기 속도가 더 느립니다. 파일 위치는 `Psychtoolbox/PsychTests/DrawTextFontSwitchSpeedTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawTextFontSwitchSpeedTest](https://psychtoolbox.org/docs/DrawTextFontSwitchSpeedTest) · 확인: 2026-12-25 · 관련: [DrawText](../Screen/DrawText.md), [TextFont](../Screen/TextFont.md), [TextSize](../Screen/TextSize.md), [TextStyle](../Screen/TextStyle.md)</sub>
