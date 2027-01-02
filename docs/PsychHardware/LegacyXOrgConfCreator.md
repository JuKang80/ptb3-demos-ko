# LegacyXOrgConfCreator — 구형 X 서버용 X11 설정 파일 자동 생성

> 📘 원문 번역본: [LegacyXOrgConfCreator — 원문 충실 번역](../../docs-full-ko/PsychHardware/LegacyXOrgConfCreator.md)

X-Server 1.20 이하, Mesa 21.x 이하, Linux 5.14 이하 구형 환경에서 그래픽 카드와 디스플레이 구성을 분석해 `xorg.conf` 파일을 대화형으로 생성하는 도구입니다.

## 자주 쓰는 예시

```matlab
LegacyXOrgConfCreator     % 구형 Linux X11 환경에서 대화형 설정 시작
XOrgConfSelector          % 생성된 X11 설정 파일 선택·적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(대화형 스크립트)* | 인자 없이 실행하며, 프롬프트 질문에 답해 `xorg.conf`를 생성(`PsychHardware/LegacyXOrgConfCreator.m`) | — |

## 주의할 점

- 최신 Linux 환경에서는 `XOrgConfCreator`를 직접 실행하며, 구형 X 서버·Mesa·커널이 감지되면 `XOrgConfCreator`가 내부적으로 이 레거시 버전을 호출합니다.
- 활성 그래픽 카드가 1개인 일반 시스템이나 하이브리드 그래픽 노트북만 지원하며, 실행 전에 사용할 모든 디스플레이를 연결·활성화해 두어야 합니다.
- 생성된 파일은 `XOrgConfSelector`로 적용한 뒤 로그아웃·재로그인 또는 재부팅해야 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/LegacyXOrgConfCreator](https://psychtoolbox.org/docs/LegacyXOrgConfCreator) · 확인: 2026-12-26 · 관련: [XOrgConfCreator](XOrgConfCreator.md), [XOrgConfSelector](XOrgConfSelector.md), [LinuxX11ExampleXorgConfs](LinuxX11ExampleXorgConfs.md)</sub>
