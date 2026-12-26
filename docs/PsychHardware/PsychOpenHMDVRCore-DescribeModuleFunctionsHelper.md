# PsychOpenHMDVRCore('DescribeModuleFunctionsHelper') — 하위 명령 목록·도움말 조회 보조

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-DescribeModuleFunctionsHelper
- 확인 날짜: 2026-12-25
- 번역 범위: 전문에 가까운 핵심 발췌 (단독 페이지가 짧아 호출 구문과 설명 전체를 옮김, 한국어 설명·요약 재구성)

`subfunctionNames = Modulename('DescribeModuleFunctionsHelper' [, mode] [, subfunctionName]);`

선택 인자 `subfunctionName`을 생략하면 이 모듈이 지원하는 모든 하위 명령 이름을 문자열 셀 배열로 반환해요. `subfunctionName`이 이 모듈의 유효한 하위 명령 이름 문자열이고 `mode`가 1이면, 그 함수의 자세한 호출 구문·도움말·같이 보기 문자열을 설명하는 3개 원소 셀 배열을 반환해요. 이는 `Modulename('subfunctionName?');`로 얻는 글과 같아요.

원문 호출 구문은 실제 모듈 이름 대신 `Modulename`이라고 적어요.
[역주] 실제 호출에서는 `Modulename` 자리에 PsychOpenHMDVRCore를 넣는 것으로 보여요. `mode`가 1이 아닐 때의 동작은 원문에 없어 미확인이에요.
