# PsychKinectCore('DescribeModuleFunctionsHelper') — 모듈 하위 함수 목록·설명 반환

- 원문: https://psychtoolbox.org/docs/PsychKinectCore-DescribeModuleFunctionsHelper
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

호출 구문은 `subfunctionNames = Modulename('DescribeModuleFunctionsHelper' [, mode] [, subfunctionName]);`예요.

선택 인자 `subfunctionName`을 생략하면 이 모듈이 지원하는 모든 하위 함수의 이름을 담은 문자열 셀 배열을 반환해요. `subfunctionName`이 모듈의 유효한 하위 함수 이름을 담은 문자열이고 `mode`가 1이면, 그 함수의 자세한 구문·도움말·같이 보기 문자열을 설명하는 3개 원소 문자열 셀 배열을 반환해요. 이는 `Modulename('subfunctionName?');`로 얻을 수 있는 텍스트예요.

[역주] 호출 구문의 Modulename은 실제 모듈 이름으로 바꿔 쓰는 자리표시자 표기로 보여요. 이 페이지에서 PsychKinectCore로 바꿔 호출하는지는 원문에 없어 미확인이에요.
