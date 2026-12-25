# ColorCal2('SetTriggerThreshold') — 트리거 임계값 정하기

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
ColorCal2('SetTriggerThreshold', threshold);
```

트리거 펄스를 만들기 위해 트리거 ADC의 1차 미분이 넘어야 할 임계값을 정해요. 추가 인자는 트리거 임계값 하나이며, 값의 단위와 허용 범위는 원문에 적혀 있지 않아 미확인이에요. 설정은 비휘발성 메모리에 저장돼 전원을 껐다 켜도 유지돼요.

Windows에서는 지원하지 않고 Linux·macOS에서만 되며, macOS에서는 서드파티 libusb-1.0.dylib가 필요해요. 반환값은 원문에 적혀 있지 않아 미확인이에요.
