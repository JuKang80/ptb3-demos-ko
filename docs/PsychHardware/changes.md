# changes — EyelinkToolbox 변경 이력 (구본)

> 📘 원문 번역본: [changes — 원문 충실 번역](../../docs-full-ko/PsychHardware/changes.md)

- 원문: https://psychtoolbox.org/docs/changes
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (버전별 항목 요약)

EyelinkToolbox의 변경 이력과 목록이에요. 이미 번역한 `eyelinktoolboxchangelog`와 겹치는 구본으로 보이며, 이 페이지는 2010년 7월 항목이 가장 최근이에요.

- 2010년 7월: 콜백 사용을 기본으로 켰고, 데모를 새 콜백 버전에 맞게 다시 만들었으며, 전반을 정리했어요.
- 2009년 3월: 원본 샘플 구조체 접근을 완성하고, LOST_DATA_EVENT 지원과 GetQueuedData, 실험적인 카메라 이미지 캡처를 추가했어요.
- 버전 2 (2006년 6월·10월): OpenGL Toolbox용 베타예요.
- 버전 1.4.5 (2003년, 날짜는 `xx-xx-2003` 표기): geteyelinktime의 usemaxwait 설정 오류를 고쳤어요.
- 버전 1.4.4 (2002-11-27): eyelink.dll 더미 모드 버그를 고쳤고, eyelinkeventexample이 Mac과 PC 모두에서 동작하게 됐으며, EyelinkOneLiners에 dummymodedlg가 추가됐어요.
- 버전 1.4.3 (2002-11-26): eyelink.dll PC 베타를 포함하고, 드리프트 보정 루프를 구현한 dodriftcorrection 등을 추가했어요. 당시 알려진 버그로 PC에서는 이미지 모드 표시 중 오퍼레이터 PC와 피험자 PC 사이 통신이 없고, 내장 드리프트 보정·트래커 설정 함수가 구현되지 않았다고 적혀 있어요.
- 버전 1.4.1~1.4.2 (2002-10-18~2002-11-10, 로컬 릴리스만): dotrackersetup이 특정 트래커 모드로 바로 들어갈 수 있게 됐고(충분히 테스트되지 않았다고 적혀 있어요), 폴더·하위 폴더 이름 체계가 EyelinkTests·EyelinkSounds·EyelinkBasic·EyelinkDemos·EyelinkOneLiners로 바뀌었으며, requesttime·readtime·buttonstates·flushkeybuttons 같은 새 함수가 추가됐어요.
- 버전 1.3.0 (2002-07-25, 제한 릴리스)과 1.2.0 (2002-06-28)은 사용 소프트웨어 목록 위주예요.

[역주] 원문의 `Revampled`, `incompatability`, `builtin`, `Sounds are not original eyelink sounds.....` 표기는 각각 Revamped, incompatibility, built-in, 마침표 과다로 보여요. `eyelinktoolboxchangelog`와의 정확한 관계(복제·구본 여부)는 미확인이에요.

경로: `Psychtoolbox/PsychHardware/EyelinkToolbox/changes.m`
