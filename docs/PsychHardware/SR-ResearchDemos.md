# SR-ResearchDemos — EyeLink 통합 데모 폴더 안내

> 📘 원문 번역본: [SR-ResearchDemos — 원문 충실 번역](../../docs-full-ko/PsychHardware/SR-ResearchDemos.md)

- 원문: https://psychtoolbox.org/docs/SR-ResearchDemos
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (데모별 설명은 요약)

EyeLink 시스템은 Display PC(Psychtoolbox 실행 컴퓨터)와 EyeLink Host PC를 이더넷으로 연결해 EyeLink API로 통합해요. API는 EyeLink Developers Kit를 설치해 얻고, Display PC 네트워크 설정도 따로 구성해야 해요. Psychtoolbox는 PsychHardware 폴더의 Eyelink Toolbox로 EyeLink API와 연결돼요.

통합 코드로 할 수 있는 일은 연결 초기화, Host PC에 edf 데이터 파일 열기·이름 지정, 파라미터·기본 옵션 설정, Camera Setup 모드에서의 눈 이미지 전송과 캘리브레이션/검증 타깃 제시, 시행 시작 시 텍스트·이미지 전송, 드리프트 체크/보정, 시행 단위 기록 시작·종료, edf에 이벤트 메시지 기록, 세션 끝 파일 닫기와 Display PC로 복사, 연결 종료예요. 시선 연동(gaze-contingent) 과제를 위한 온라인 데이터 접근도 가능해요.

전형적인 과제는 시행마다 Host PC에 기록하고 시행 사이에 드리프트 체크/보정과 이미지 전송을 해요. 고정 ITI가 필요한 패러다임에서는 블록이나 세션 내내 연속 기록할 수도 있어요.

온라인 접근은 두 방식이에요. (1) GetNextDataType/GetFloatData 쌍으로 버퍼의 EVENT와 SAMPLE을 모두 가져오는 방식은 연속 샘플을 놓치지 않거나 이벤트가 필요할 때 쓰고, 시작할 때 약 100ms 정도 루프를 돌려 오래된 데이터를 비우는 게 좋다고 해요. (2) NewFloatSampleAvailable/NewestFloatSample 쌍으로 최신 SAMPLE만 빠르게 가져오는 방식은 시선 위치를 가장 빠르게 얻을 때 쓰며, 모든 샘플을 보장하지 않고 이벤트 확인은 안 돼요.

데모 목록에는 SimplePicture, GazeContingent 계열(BufferedEndSacEvents, BufferedFixUpdateEvents, FixWindowBufferedSamples, GCfastSamples, FixWindowFastSamples), SimpleVideo, StereoPicture, MRI_BlockRecord, PursuitTarget가 있어요. FIXUPDATE 이벤트 기본 간격은 50ms, FixWindowBufferedSamples는 시선이 중앙 사각형 안에 500ms 연속 머무르면 시행이 끝나는 식의 구체 수치가 적혀 있어요.

[역주] 데모 파일 전체 목록과 각 데모의 세부 동작은 원문에서 확인한 범위까지만 요약했고, 나머지는 미확인이에요.
