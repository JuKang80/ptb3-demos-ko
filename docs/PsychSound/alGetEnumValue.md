# alGetEnumValue — OpenAL alGetEnumValue 인터페이스

- 원문: https://psychtoolbox.org/docs/alGetEnumValue
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

MOAL wrap 폴더의 함수로, OpenAL 함수 alGetEnumValue에 대한 인터페이스예요.

사용법: `r = alGetEnumValue( ename )`

C 함수는 `ALenum alGetEnumValue(const ALchar* ename)`예요. 열거형 이름 문자열 ename에 대응하는 열거형 값을 돌려주는 함수로 보이지만, 원문은 그 이상의 설명을 적지 않아 세부 동작은 미확인이에요.

파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alGetEnumValue.m`예요.
