# MouseMotionRecordingDemo — KbQueue 기반 마우스 원시 움직임 기록 데모

> 📘 원문 번역본: [MouseMotionRecordingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MouseMotionRecordingDemo.md)

`KbQueue`를 사용해 Linux와 Windows에서 마우스·터치패드의 원시(raw) 움직임 데이터를 기록하는 기본 데모입니다. 포인터 가속(ballistics)이 적용되지 않은 원시 변화량·적분 위치와 커서 위치를 나란히 출력해 비교하며, 일부 OS·장치 조합에서는 마우스 휠 움직임도 함께 표시합니다.

## 자주 쓰는 예시

```matlab
help MouseMotionRecordingDemo;  % 로컬 소스 헤더에서 세부 동작 확인
MouseMotionRecordingDemo;       % KbQueue 마우스 원시 움직임 기록 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(원문 미기재)` | 공식 문서에 호출 인자 설명이 없어 인자 없이 실행하거나 로컬 소스 확인 필요 | — |

## 주의할 점

- Apple macOS에서는 지원되지 않으며 Linux와 Windows 환경에서만 동작합니다.
- 원시 움직임 단위는 장치와 운영체제에 따라 다르며 화면 픽셀과 일치하지 않습니다(예: 400 DPI 마우스와 1000 DPI 마우스의 보고 단위가 다름). 실험에 활용하려면 사용 마우스마다 보고 위치를 직접 보정·매핑해야 합니다.
- 키보드의 아무 키나 누르면 데모를 종료합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MouseMotionRecordingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MouseMotionRecordingDemo](https://psychtoolbox.org/docs/MouseMotionRecordingDemo) · 확인: 2026-12-26 · 관련: [KbQueueDemo](KbQueueDemo.md), [KbQueue](../PsychBasic/KbQueue.md), [GetMouse](../PsychBasic/GetMouse.md), [MouseTraceDemo](MouseTraceDemo.md)</sub>
