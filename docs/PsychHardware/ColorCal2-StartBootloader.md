# ColorCal2('StartBootloader') — 부트로더 시작

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
ColorCal2('StartBootloader');
```

펌웨어 업그레이드를 준비하려고 ColorCal2의 내부 부트로더를 시작해요. Windows에서는 지원하지 않고 Linux·macOS에서만 되며, macOS에서는 서드파티 libusb-1.0.dylib가 필요해요. 반환값과 업그레이드 절차는 원문에 적혀 있지 않아 미확인이에요.
