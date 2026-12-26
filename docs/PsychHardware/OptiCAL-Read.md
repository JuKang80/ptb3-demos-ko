# OptiCAL('Read') — OptiCAL 휘도 읽기

- 원문: https://psychtoolbox.org/docs/OptiCAL
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌 (OptiCAL 메인 페이지 사용법 기준, 한국어 설명·요약 재구성. 단독 페이지 미확인)

`lum = OptiCAL('Read', handle)`

`OptiCAL('Open', port)`로 연 연결의 핸들 `handle`을 넘겨 현재 휘도를 읽어요. 반환값 `lum`의 단위는 cd/m^2예요.

측정 평균 방식이나 응답 시간 같은 세부 동작은 메인 페이지에 없어 미확인이에요.

파일 위치는 `Psychtoolbox/PsychHardware/OptiCAL.m`이에요.
