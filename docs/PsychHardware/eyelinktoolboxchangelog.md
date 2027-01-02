# eyelinktoolboxchangelog — EyelinkToolbox 변경 이력

> 📘 원문 번역본: [eyelinktoolboxchangelog — 원문 충실 번역](../../docs-full-ko/PsychHardware/eyelinktoolboxchangelog.md)

- 원문: https://psychtoolbox.org/docs/eyelinktoolboxchangelog
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (시기별 주요 변경 요약)

EyelinkToolbox의 역사와 변경 목록이에요.

## 주요 변경

- 2024년 2월: 곳곳의 개선과 수정, EyelinkBasic 업데이트. 파일에서 읽는 정적 보정 타깃 이미지, 미디어 파일의 애니메이션 보정 타깃, Screen()이 지원하는 스테레오 모드를 지원해요. EyelinkDemos/SR-ResearchDemos에서는 옛 예제를 폐기하고 GazeContingent/FixWindowBufferedSamples, GazeContingent/FixWindowFastSamples, GazeContingent/GCBufferedEvents, GazeContingent/GCFastSamples, MRI_BlockRecord, PursuitTarget, SimplePicture, SimpleVideo 같은 개선된 예제를 추가했어요.
- 2010년 7월: 콜백 사용을 기본으로 켜고, 데모를 새 콜백 버전에 맞게 다시 만들었으며, 전반적으로 정리했어요. 원문은 이 대목을 "Revampled"라고 적어요.
[역주] Revamped의 오타예요.
- 2009년 3월: 원시 샘플 구조체 접근을 완성하고, LOST_DATA_EVENT 지원을 추가하고, GetQueuedData를 추가하고, 실험적인 카메라 이미지 캡처를 추가했어요.
- 2006년 6월·10월: OpenGL Toolbox용 베타 버전(버전 2)이 나왔어요.
- 2003년 버전 1.4.5: geteyelinktime에서 usemaxwait 설정의 작은 오류를 고쳤어요. 날짜는 원문에 xx-xx-2003으로 적혀 있어 미확인이에요.
- 2002년 11월 27일 버전 1.4.4: eyelink.dll의 더미 모드 버그를 고쳤어요. 원문은 원인을 "incompatability"라고 적어요.
[역주] incompatibility의 오타예요.
- 2002년 11월 26일 버전 1.4.3: eyelink.dll PC 베타를 포함하고 PC 지원을 추가했어요. 알려진 버그로 PC에서는 이미지 모드 표시 중 오퍼레이터 PC와 피험자 PC 사이 통신이 없고, 내장 드리프트 보정·트래커 설정 함수가 없으며, 수정된 getchar.dll이 필요하다고 적어요.
- 2002년 11월 10일 버전 1.4.2, 2002년 11월 18일 버전 1.4.1: 로컬 릴리스만 있었어요. 1.4.1에서는 폴더 이름 체계를 EyelinkTests, EyelinkSounds, EyelinkBasic, EyelinkDemos, EyelinkOneLiners로 바꿨고, Eyelink('requesttime'), Eyelink('readtime'), Eyelink('buttonstates'), Eyelink('flushkeybuttons') 같은 새 함수를 넣었어요.
- 2002년 7월 25일 버전 1.3.0: 제한 릴리스예요.
- 2002년 6월 28일 버전 1.2.0: 첫 릴리스예요. 개발 환경은 Mac OS 9.1, CodeWarrior 6.1, Matlab 5.2.1, EyeLink 2.04, PsychToolbox 2.44로 적혀 있어요.
