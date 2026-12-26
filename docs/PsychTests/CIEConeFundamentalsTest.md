# CIEConeFundamentalsTest — CIE 원뿔 기본함수 루틴 테스트·사용 예시

- 원문: https://psychtoolbox.org/docs/CIEConeFundamentalsTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

호출 구문은 원문에 따로 적혀 있지 않아 미확인이에요. PsychTests 목록 설명은 CIE 170-1:2006에 따라 원뿔 기본함수(cone fundamentals)를 만드는 루틴을 테스트·시연한다고 적어요.

이 프로그램은 CIE 원뿔 기본함수 루틴을 테스트하고 그 사용법을 보여 줘요. 목표는 기본함수를 이루는 하위 요소들로부터 한 벌의 원뿔 기본함수를 재현하는 파라미터를 찾는 것이에요. 그러면 하위 요소의 파라미터를 바꿔 이론적으로 지정한 다른 원뿔 기본함수를 얻을 수 있어요.

표로 정리된 LMS 흡광도에서 출발하면, 이 표준이 Stockman/Sharpe 2도·10도 기본함수를 아주 잘 재구성함을 보여 줘요. 노모그램과 권장 lambda-max 값으로 흡광도를 만들면 일치는 그만큼 완벽하지 않아요. 이 점에 대한 코멘트는 StockmanSharpeNomogram.m을 보라고 원문이 적어요.

여기 코드는 광수용체 파라미터를 설정하고 양자 감도를 계산하는 더 일반적인 코드와 밀접히 관련돼 있고 그 코드를 써요. 관련 항목으로 DefaultPhotoreceptors, FillInPhotoreceptors, PrintPhotoreceptors, IsomerizationsInDishDemo, IsomerizationsInEyeDemo, ComputeCIEConeFundamentals, ComputeRawConeFundamentals, CIEConeFundamentalsFieldSizeTest를 들어요.

원본 파일은 `Psychtoolbox/PsychTests/CIEConeFundamentalsTest.m`이에요.

[역주] 원문은 "specfied"로 적어요. specified의 오타로 보여요. adjIndDiffParams 출력 인자 설명이 추가됐다는 변경 기록이 있지만, 그 인자의 세부 설명은 이 페이지 본문에 없어 미확인이에요.
