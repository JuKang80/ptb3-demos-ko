# HIDIntervalTest — USB-HID 입력 샘플링 간격 측정 테스트

> 📘 원문 번역본: [HIDIntervalTest — 원문 충실 번역](../../docs-full-ko/PsychTests/HIDIntervalTest.md)

키보드와 마우스(USB-HID 장치)에서 버튼 상태 변화의 타임스탬프를 수집해 연속 입력 간격 분포를 히스토그램으로 보여 주는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
HIDIntervalTest;  % 키보드 10초, 이어서 마우스 10초 동안 상태 변화 간격 측정 및 히스토그램 출력
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 키보드 10초, 마우스 10초 순서로 상태 변화 타임스탬프를 수집 | — |

## 주의할 점

- 일반 USB 키보드·마우스는 OS가 약 100~125 Hz로 상태를 갱신하므로 히스토그램에서 샘플이 8~10 ms 배수 간격으로 몰리는 양자화 특성을 확인할 수 있습니다.
- 키보드 내부 회로 스캔 등 추가 상호작용 때문에 실제 지연과 시간 불확실성은 USB-HID 8 ms 단위보다 더 커질 수 있으므로, 정밀한 반응 시간 실험에서는 일반 키보드 사용에 주의하고 전용 반응 박스 사용을 권장합니다.
- 파일 위치는 `Psychtoolbox/PsychTests/HIDIntervalTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/HIDIntervalTest](https://psychtoolbox.org/docs/HIDIntervalTest) · 확인: 2026-12-25 · 관련: [KeyboardLatencyTest](KeyboardLatencyTest.md), [PsychHID](../PsychHardware/PsychHID.md), [KbCheck](../PsychBasic/KbCheck.md), [GetMouse](../PsychBasic/GetMouse.md)</sub>
