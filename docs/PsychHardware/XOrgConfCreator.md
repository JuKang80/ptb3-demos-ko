# XOrgConfCreator — Linux X11 디스플레이 설정 파일 자동 생성 도우미

> 📘 원문 번역본: [XOrgConfCreator — 원문 충실 번역](../../docs-full-ko/PsychHardware/XOrgConfCreator.md)

Linux 시스템의 그래픽 카드와 연결된 디스플레이 구성을 대화식으로 분석해, 멀티 X-Screen·동기화 설정 등이 반영된 `xorg.conf` 파일을 자동 생성하는 설정 도우미입니다.

## 자주 쓰는 예시

```matlab
XOrgConfCreator;      % 일반 대화식 X11 설정 파일 생성
XOrgConfCreator(1);   % 개발자 디버깅용 고급 옵션 포함 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `expertmode` | `1`이면 개발자 디버깅용 추가 옵션 활성화 | `0` (일반 모드) |

## 주의할 점

- 사용할 모든 디스플레이를 연결하고 활성화한 상태에서 실행해야 정상 감지되며, 활성 GPU가 여러 개인 다중 카드 구성은 지원하지 않습니다.
- 생성된 설정 파일은 `PsychtoolboxConfigDir` 하위에 저장되며, 실제 적용은 `XOrgConfSelector`로 선택한 뒤 로그아웃·재로그인 또는 재부팅해야 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/XOrgConfCreator](https://psychtoolbox.org/docs/XOrgConfCreator) · 확인: 2026-12-23 · 관련: [XOrgConfSelector](XOrgConfSelector.md), [SyncTrouble](../SyncTrouble.md)</sub>
