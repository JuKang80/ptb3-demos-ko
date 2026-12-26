# LinuxX11ExampleXorgConfs — Linux X11 설정 예시 폴더

- 원문: https://psychtoolbox.org/docs/SyncTrouble (SyncTrouble의 언급 기준, 폴더 단독 페이지 미확인)
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (언급 부분 재구성)

PsychHardware 아래 LinuxX11ExampleXorgConfs 하위 폴더에는 그래픽 드라이버를 최적 타이밍, 특수한 다중 디스플레이 구성, 높은 색 깊이 디스플레이에 맞게 설정하는 방법을 보여 주는 xorg.conf 샘플 파일 모음이 들어 있다고 해요. 가장 단순한 경우 그래픽 카드에 맞는 파일을 골라 /etc/X11/xorg.conf.d/ 폴더에 xorg.conf라는 이름으로 복사한 뒤 로그아웃·로그인하면 변경이 적용돼요. 복잡한 구성에서는 여러 샘플 파일의 조각을 하나의 xorg.conf로 합쳐야 할 수도 있어요.

[역주] 원문은 "ie., ie rename"처럼 ie.를 두 번 적어요. 폴더 안 파일 전체 목록은 원문에 없어 미확인이에요.
