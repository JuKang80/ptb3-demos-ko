# XOrgConfSelector — 적용할 X11 설정 파일 선택 (Linux)

> 📘 원문 번역본: [XOrgConfSelector — 원문 충실 번역](../../docs-full-ko/PsychHardware/XOrgConfSelector.md)

- 원문: https://psychtoolbox.org/docs/XOrgConfSelector
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

`XOrgConfSelector([sdir])` — 적용할 X11 설정 파일을 선택해요. 기본적으로 설정 파일은 PsychtoolboxConfigDir의 하위 폴더에서 고르는데, XOrgConfCreator가 기본적으로 그곳에 파일을 만들어 저장해요. 선택 인자 sdir에 다른 폴더 경로를 주면 설정 파일 디렉터리를 바꿀 수 있어요.

선택한 설정 파일은 시스템의 /etc/X11/xorg.conf.d/ 폴더로 복사돼서, X 서버가 다음 로그아웃→로그인 사이클이나 재시작 때 이를 읽어 적용해요.

[역주] PsychHardware 개요 페이지의 한 줄 설명 "A assistant for easy selection..."은 "An assistant"의 오타예요.
