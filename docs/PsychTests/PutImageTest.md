# PutImageTest — NormalizedHighresColorRange 환경 PutImage 테스트

> 📘 원문 번역본: [PutImageTest — 원문 충실 번역](../../docs-full-ko/PsychTests/PutImageTest.md)

`PsychImaging`의 `'NormalizedHighresColorRange'` 모드에서 `Screen('PutImage')`가 정규화 부동소수점(`0~1`)과 `uint8`(`0~255`) 이미지를 올바르게 표시하는지 확인하는 회귀 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
PutImageTest;  % 0~1 부동소수점 그라데이션과 0~255 uint8 그라데이션을 순서대로 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 화면 0에서 전체 화면 테스트 실행 | — |

## 주의할 점

- 화면에 첫 번째 그라데이션(`0~1` 부동소수점)이 나타나면 마우스를 클릭해 두 번째 그라데이션(`uint8` `0~255`)으로 넘어가고, 다시 클릭하면 창을 닫고 종료합니다.
- 2017년 6월 이전 PTB 버전의 `Screen('PutImage')` 정규화 색상 범위 버그 수정을 검증하기 위해 Denis Pelli의 `PutImageBug.m`에서 파생된 테스트입니다.
- 파일 위치는 `Psychtoolbox/PsychTests/PutImageTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PutImageTest](https://psychtoolbox.org/docs/PutImageTest) · 확인: 2026-12-26 · 관련: [PutImage](../Screen/PutImage.md), [PsychImaging](../PsychImaging.md), [MakeTexture](../Screen/MakeTexture.md)</sub>
