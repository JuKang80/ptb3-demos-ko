# alcGetEnumValue — OpenAL alcGetEnumValue 인터페이스

- 원문: https://psychtoolbox.org/docs/alcGetEnumValue
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

MOAL wrap 폴더의 함수로, OpenAL 함수 alcGetEnumValue에 대한 인터페이스예요.

사용법: `r = alcGetEnumValue( ename )`

C 함수는 `ALenum alcGetEnumValue(ALDevice`로 적혀 있어요.
[역주] C 함수 시그니처가 `ALDevice`에서 잘려 있어 전체 형태는 미확인이에요. 열거 이름 문자열 ename에 대응하는 enum 값을 돌려주는 함수로 보이지만, 원문은 그 이상의 설명을 적지 않아요.

파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alcGetEnumValue.m`예요.
