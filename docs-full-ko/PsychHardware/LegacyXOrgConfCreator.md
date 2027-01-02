# LegacyXOrgConfCreator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/LegacyXOrgConfCreator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [LegacyXOrgConfCreator — 구형 X 서버용 X11 설정 파일 자동 생성](../../docs/PsychHardware/LegacyXOrgConfCreator.md)

---

##### > Psychtoolbox > PsychHardware

`LegacyXOrgConfCreator` — 구형 X 서버(X-Server)용 X11 설정 파일을 자동으로 생성합니다.

이 파일은 Linux 5.14 이하에서 실행되는 X-Server 1.20 이하 및 Mesa 21.x 이하 환경을 위한 구형(legacy) 버전입니다. 이러한 구형 환경에서는 `XOrgConfCreator`가 이 함수를 호출합니다. 향후 이 파일은 더 이상 수정하지 않을 예정입니다.

이 친절한 소형 설정 도우미는 시스템의 그래픽 카드와 디스플레이 구성을 분석한 뒤, 디스플레이 설정을 어떻게 구성하고 싶은지 사용자에게 질문합니다. 그다음, 다음 로그아웃 -> 로그인 주기 또는 다음 시스템 재부팅 이후에 원하는 방식으로 디스플레이가 설정되도록 설정 파일을 생성합니다.

생성된 파일은 기본적으로 `XOrgConfSelector` 보조 스크립트가 찾아서 적용할 수 있는 설정 디렉터리에 저장됩니다.

이 도우미는 아직 여러 개의 활성 그래픽 카드가 있는 시스템을 올바르게 처리할 수 없다는 점에 유의하십시오. 일반적인 단일 그래픽 카드 구성이나, 하나의 활성 그래픽 카드를 사용하는 하이브리드 그래픽 노트북 전용입니다.

도우미가 사용 가능한 모든 디스플레이를 감지하고 처리할 수 있도록, 도우미를 실행할 때 모든 디스플레이가 연결되어 활성화되어 있어야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/LegacyXOrgConfCreator.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/LegacyXOrgConfCreator.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/LegacyXOrgConfCreator.m))
