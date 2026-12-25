# ColorCal2('GetRawData') — 원시 데이터 조회

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
data = ColorCal2('GetRawData');
```

세 빛 채널의 원시 데이터, 세 채널의 영점 보정 배열 내용, 트리거 ADC의 현재값을 반환해요. Xdata, Xzero, Ydata, Yzero, Zdata, Zzero, Trigger 필드를 담은 구조체 하나를 반환하고, 모든 값은 형식이 가공되지 않은 상태예요. Windows에서는 지원하지 않고 Linux·macOS에서만 되며, macOS에서는 서드파티 libusb-1.0.dylib가 필요해요.
