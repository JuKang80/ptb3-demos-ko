# PsychOculusVRCore('Verbosity') — 드라이버 디버그 출력 수준 조회·설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-Verbosity
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldVerbosity = PsychOculusVRCore('Verbosity' [, verbosity]);`

드라이버 디버그 출력의 상세 수준(verbosity)을 반환하고, 선택적으로 설정해요.

- `verbosity` — 새 상세 수준이에요. 0 = 조용함(Silent), 1 = 오류만(Errors only), 2 = 경고(Warnings), 3 = 정보(Info), 4 = 디버그(Debug)예요.
