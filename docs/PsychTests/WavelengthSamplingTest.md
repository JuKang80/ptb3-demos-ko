# WavelengthSamplingTest — 파장 표본 정보 표현 변환 테스트

- 원문: https://psychtoolbox.org/docs/WavelengthSamplingTest
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. PsychTests 목록 설명으로는 파장 표본 정보의 표현 사이 변환을 테스트해요. 단독 페이지 본문은 Psychtoolbox에서 파장 표본을 나타내는 형식이 세 가지라고 설명해요. S-format은 [start step numberSamples]인 3 by 1 row vector이고, wls-format은 균일 간격 파장 목록이며, struct-format은 start, step, numberSamples 필드를 가진 구조체예요.

[역주] 원문은 S-format을 "a 3 by 1 row vector"로 적어 행(row) 표기와 3 by 1 차원 표기가 함께 있어요. 실제 차원 방향은 원문만으로 미확인이에요.

원문은 S-format이 MATLAB에 구조체가 생기기 전부터 있었지만 기존 코드에 널리 쓰인다고 설명해요. 저수준 변환 루틴이 이 표현들 사이를 바꾸고, 특히 MakeItS, MakeItWls, MakeItStruct 루틴은 세 형식 중 어느 것이든 받아 하나를 반환해요. 파장 형식 정보를 쓰기 전에 이 중 하나를 호출하면 세 형식 모두와 호환되는 코드를 쓸 수 있어요.

원문 이력에는 7/11/03에 dhb가 이 테스트 프로그램을 작성했다고 적혀 있어요.

원본 파일은 `Psychtoolbox/PsychTests/WavelengthSamplingTest.m`이에요.
