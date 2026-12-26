# OldNewRecogExp — 구/신 재인 실험 예제

- 원문: https://psychtoolbox.org/docs/OldNewRecogExp
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `OldNewRecogExp(subNo,hand);`이에요. 단순한 구/신 재인 실험의 예제이고 학습 단계와 검사 단계로 나뉘어요.

학습 단계에서는 참가자에게 무작위 순서로 사물 이미지 3개를 제시하고 익히게 해요. 각 이미지는 2초 동안 제시된 뒤 사라지고, 참가자는 키보드의 n 키를 눌러 다음 제시로 넘어가요. 학습 사물 목록은 studylist.txt 파일에서 읽어요.

검사 단계에서는 testlist.txt 파일에 정의된 검사 이미지를 다시 무작위 순서로 제시해요. 검사 이미지는 0.5초 동안, 또는 참가자가 키를 눌러 응답할 때까지 제시돼요. 참가자는 검사 이미지가 학습 단계에서 본 구 이미지인지, 보지 못한 신 이미지인지 두 키 중 하나를 눌러 알려요. 쓰는 키는 c와 m이고, 키와 응답(구 또는 신)의 대응은 입력 인자 hand로 골라 참가자의 손잡이와 응답 편향을 균형 맞출 수 있어요.

세션이 끝나면, 즉 testlist.txt의 모든 이미지가 제시되고 검사되면, 참가자 응답과 반응 시간 결과를 OldNewRecogExp_xx.dat 파일에 저장해요. 여기서 xx는 입력 인자 subNo로 준 참가자 번호예요.

입력 인자는 이래요. subNo는 참가자 번호이고, subNo>99를 쓰면 기존 파일 검사를 건너뛰어요. hand는 검사 단계의 응답 대응이에요. 예시는 `OldNewRecogExp(99,1);`이에요. hand 값 1이 어느 키 대응인지는 원문에 없어 미확인이에요.

예시 설계는 학습 단계에서 사물 3개를 익히고, 검사 단계에서 사물 6개를 보여 구인지 신인지 판단하게 하는 거예요. 이 스크립트는 파일에서 시행마다 조건을 읽는 법, 학습·검사 단계 조건을 무작위화하는 법, 이미지를 보여 주고 반응 시간·정확도를 수집하는 법, OldNewRecogExp_<subNo>.dat 파일에 자료를 쓰는 법을 보여 줘요.

Psychtoolbox-3의 새 기능은 포함된 다른 데모를 보라고 안내해요. Screen 함수 호출 방식의 몇 가지 변경과 try/catch 문을 빼면, 이 코드는 전형적인 OS9 실험을 재현한다고 적혀 있어요. 이전 MacOS-9 사용자에게는 OSX가 대소문자를 구분한다는 주의가 있어요.

University of NewCastle의 Quoc Vuong 박사가 2005-05-24에 Psychtoolbox-3 버전 1.0.6 사용 예제로 작성해 기여했고, Mario Kleiner가 2008-03-01에 Psychtoolbox 3.0.8의 새 기능을 쓰도록 수정했어요.

파일 위치는 `Psychtoolbox/PsychDemos/PsychExampleExperiments/OldNewRecognition/OldNewRecogExp.m`이에요.

[역주] 원문의 NewCastle 표기는 Newcastle의 대소문자와 달라요. 또 파일 이름 표기가 OldNewRecogExp_xx.dat와 OldNewRecogExp_<subNo>.dat로 두 형태로 적혀 있어요.
