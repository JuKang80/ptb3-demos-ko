# EyelinkToolbox — SR-Research Eyelink 아이트래커 툴박스 개요

- 원문: https://psychtoolbox.org/docs/EyelinkToolbox
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (인용 안내와 라이선스 문구는 요약)

MATLAB과 Octave 안에서 안구 운동 실험을 만들고 SR-Research Eyelink 시선 추적기를 제어하는 툴박스예요. Psychtoolbox에 통합돼 있고, 그래픽과 소리는 Psychtoolbox 함수를 써요.

핵심은 Eyelink라는 mex/dll 파일이며, SCREEN mex 함수와 같은 방식이에요. C로 제공되는 Eyelink 함수 대부분이 MATLAB에서도 쓸 수 있고, 아이트래킹 프로그램 작성을 단순화하는 래퍼 함수도 들어 있어요. 주요 기능은 데모들에 시연돼 있으니 처음이면 데모부터 보는 게 좋아요. 사용하려면 SR-Research 런타임 라이브러리도 설치해야 해요.

사용 가능한 함수 전체 목록은 명령 창에 `Eyelink`를 입력하면 나오고, 특정 함수 설명은 명령 뒤에 물음표를 붙여요(예: `Eyelink('Initialize?')` 또는 `Eyelink Initialize?`).

폴더 구성:

- Contents.m — 이 개요 파일이에요.
- Changes.m — EyelinkToolbox 변경 사항을 기록해요.
- EyelinkBasic — 핵심 기능을 제공하는 mex 파일과 m 파일 모음이에요.
- EyelinkDemos — EyelinkShortDemos가 시작하기 가장 좋고, SR-Research 데모 폴더는 조금 더 정교한 예제예요. BRMIC 폴더는 원래 논문 예제로 여러 면에서 구식이지만 역사적 이유로 남겨 뒀어요.
- EyelinkOneLiners — 덜 필수적인 기능을 제공하는 편리한 루틴이에요.

인용 안내: 작업에 툴박스를 썼다면 EyelinkToolbox 논문(Cornelissen, Peters & Palmer, 2002, Behavior Research Methods, Instruments & Computers, 34, 613–617)과 Psychtoolbox 논문(Kleiner, Brainard & Pelli, 2007; Brainard, 1997; Pelli, 1997)을 함께 인용해 달라고 안내해요.

저작권은 Enno Peters, Frans Cornelissen, John Palmer에게 있고 MIT 라이선스로 자유롭게 사용·재배포할 수 있어요. 사용에 따른 손해는 책임지지 않으니 자기 책임으로 쓰라는 면책 문구가 있어요.

[역주] 원문의 "ceate"는 create, "avaible"은 available의 오타예요.
