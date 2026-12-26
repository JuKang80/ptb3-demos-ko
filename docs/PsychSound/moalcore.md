# moalcore — MOAL 래퍼가 호출하는 MEX 파일(언급 기준)

- 원문: https://psychtoolbox.org/docs/PsychSound (PsychSound 개요 언급 기준, 단독 페이지는 검색에서 확인되지 않음)
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (개요 설명 재구성)

MOAL은 OpenAL 함수마다 Matlab 래퍼 M파일을 하나씩 제공하고, 그 래퍼가 C 언어 인터페이스를 구현한 특수 MEX 파일 moalcore를 호출해요. 이식 가능한 OpenAL MEX 파일을 직접 쓰려는 경우를 위해 Psychtoolbox/PsychSound/MOAL/source 폴더에 moalcore의 소스 코드와 Makefile이 있다고 안내해요. moalcore 자체의 호출 구문은 개요에 없어 미확인이에요.

[역주] 개요 원문은 immediatels, Lot's 같은 오타를 포함해요.
