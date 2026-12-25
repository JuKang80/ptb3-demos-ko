# ColorCal2('DeviceInfo') — 장치 정보 조회

- 원문: https://psychtoolbox.org/docs/ColorCal2
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 하위 명령 설명, 단독 페이지 미확인)

```matlab
devInfo = ColorCal2('DeviceInfo');
```

장치 정보를 구조체로 가져와요. 펌웨어 버전 번호, 8자리 시리얼 번호, 펌웨어 빌드 번호가 들어 있고, 구조체 필드는 romVersion, serialNumber, buildNumber예요. 모든 운영체제에서 쓸 수 있는 공통 명령이에요.
