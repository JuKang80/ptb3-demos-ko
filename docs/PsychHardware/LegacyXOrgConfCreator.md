# LegacyXOrgConfCreator — 구형 X 서버용 X11 설정 파일 자동 생성

- 원문: https://psychtoolbox.org/docs/LegacyXOrgConfCreator
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

구형 X 서버용으로 X11 설정 파일을 자동으로 만들어 주는 PsychHardware 소속 도구예요. X-Server 1.20 이하, Mesa 21.x 이하, Linux 5.14 이하 환경용 레거시 버전이며, 그런 구형 환경에서는 `XOrgConfCreator`가 이 파일을 호출해요. 앞으로 이 파일은 더 손대지 않을 계획이라고 원문은 밝혀요.

실행하면 시스템의 그래픽 카드와 디스플레이 구성을 분석하고, 디스플레이를 어떻게 구성할지 질문한 뒤 설정 파일을 만들어요. 설정은 다음 로그아웃→로그인 주기나 재부팅 뒤에 적용돼요. 파일은 기본적으로 `XOrgConfSelector` 도우미 스크립트가 찾아 적용할 수 있는 설정 디렉터리에 저장돼요.

활성 그래픽 카드가 여러 개인 시스템은 아직 제대로 처리하지 못해요. 일반 단일 그래픽 카드 구성이거나 활성 그래픽 카드가 하나인 하이브리드 그래픽 노트북만 대상이에요. 쓸 만한 디스플레이를 모두 감지하려면 실행 시점에 전부 연결하고 활성화해 둬야 해요.

호출 구문은 원문에 없어 미확인이에요. 파일 위치는 `Psychtoolbox/PsychHardware/LegacyXOrgConfCreator.m`이에요.

[역주] 원문 첫 문장의 "This it the legacy version"은 "This is the legacy version"의 오타로 보여요. "your systems graphics card"도 소유격 표기가 빠져 있어요.
