# Eyelink('ImageModeDisplay') — 트래커 카메라 이미지 표시 처리

> 📘 원문 번역본: [Eyelink('ImageModeDisplay') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ImageModeDisplay.md)

EyeLink가 이미징 모드인 동안 트래커 카메라 영상과 카메라 이름·임계값(threshold) 설정을 화면에 실시간 표시하고 키 입력을 트래커로 전달합니다.

## 자주 쓰는 예시

```matlab
result = Eyelink('ImageModeDisplay');   % 이미징 모드 종료 또는 연결 해제까지 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 종료 상태 코드(`0`=정상 종료, `-1`=연결 끊김, `32767`=`0x7FFF` 키 입력 종료, 선택 반환값) | — |

## 주의할 점

- 피험자 PC 키보드 입력을 트래커로 그대로 전송하므로, 실험자가 셋업 화면에서 카메라 초점·임계값을 조정할 때 사용합니다.
- 트래커가 이미징 모드를 벗어나거나 연결이 끊어지면 자동으로 반환됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ImageModeDisplay](https://psychtoolbox.org/docs/Eyelink-ImageModeDisplay) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('StartSetup')](Eyelink-StartSetup.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md)</sub>
