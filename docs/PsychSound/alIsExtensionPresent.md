# alIsExtensionPresent — OpenAL alIsExtensionPresent 인터페이스

- 원문: https://psychtoolbox.org/docs/alIsExtensionPresent
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

MOAL wrap 폴더의 함수로, OpenAL 함수 alIsExtensionPresent에 대한 인터페이스예요.

사용법: `r = alIsExtensionPresent( extname )`

C 함수는 `ALboolean alIsExtensionPresent(const ALchar* extname)`예요. 확장 이름 문자열 extname으로 지정한 OpenAL 확장이 있는지를 돌려주는 함수로 보이지만, 원문은 그 이상의 설명을 적지 않아 반환값의 정확한 형태는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychSound/MOAL/wrap/alIsExtensionPresent.m`예요.
