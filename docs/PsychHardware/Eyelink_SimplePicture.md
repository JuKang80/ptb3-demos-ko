# Eyelink_SimplePicture — 정지 이미지 제시 기본 EyeLink 데모

화면에 정지 이미지를 제시하며 눈 움직임을 기록하고, 사용자 지정 IP·이미지 타깃·비프음 제어·EDF 파일명 변경을 보여 주는 SR-Research 기본 데모입니다.

## 자주 쓰는 예시

```matlab
% SR-ResearchDemos/SimplePicture 경로의 데모 실행
% 스페이스바 또는 버튼 입력으로 각 시행 종료
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(데모 스크립트)* | 정지 이미지 자극 제시, Host PC 비기본 IP 설정, 커스텀 이미지 캘리브레이션 타깃, EDF 전송 시 이름 변경 시연 | — |

## 주의할 점

- 기본 불스아이(bull's eye) 캘리브레이션·검증·드리프트 보정 타깃을 이미지(Thaler et al., 2013 권장 타깃)로 교체하는 방법과 비프음 온/오프 설정을 포함합니다.

---
<sub>출처: [psychtoolbox.org/docs/SR-ResearchDemos](https://psychtoolbox.org/docs/SR-ResearchDemos) · 확인: 2026-12-24 · 관련: [SR-ResearchDemos](SR-ResearchDemos.md), [Eyelink('SetAddress')](Eyelink-SetAddress.md), [Eyelink('ReceiveFile')](Eyelink-ReceiveFile.md)</sub>
