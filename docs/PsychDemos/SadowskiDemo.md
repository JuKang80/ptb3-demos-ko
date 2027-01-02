# SadowskiDemo — 사도프스키 색 잔상 착시 데모

> 📘 원문 번역본: [SadowskiDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SadowskiDemo.md)

지정한 이미지로 사도프스키(Sadowski) 색 잔상 착시를 시연하는 데모입니다. 색 순응 이미지의 중앙 응시 십자가를 바라본 뒤 키를 누르면 그레이스케일 검사 이미지가 나타나며, 아무 키나 눌러 순응을 반복하거나 `Esc` 키로 종료합니다.

## 자주 쓰는 예시

```matlab
SadowskiDemo;                % 기본 번들 이미지로 색 잔상 착시 데모 실행
SadowskiDemo('sample.jpg');  % 지정한 이미지 파일로 색 잔상 착시 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imgName` | 색 잔상 착시에 사용할 이미지 파일 경로 | 기본 이미지(`konijntjes1024x768.jpg`) |

## 주의할 점

- 순응 단계에서 화면 중앙의 응시 십자가를 충분히 응시한 뒤 키를 눌러야 그레이스케일 검사 이미지에서 색 잔상 착시가 또렷하게 나타납니다.
- 왼쪽 방향키를 누르면 휘도 검사 이미지 대신 흰색 검사 패치를 표시하며, `Esc` 키를 누르면 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/SadowskiDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SadowskiDemo](https://psychtoolbox.org/docs/SadowskiDemo) · 확인: 2026-12-26 · 관련: [OpenWindow](../Screen/OpenWindow.md), [MakeTexture](../Screen/MakeTexture.md), [DrawTexture](../Screen/DrawTexture.md)</sub>
