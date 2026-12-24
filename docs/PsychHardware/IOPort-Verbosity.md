# IOPort('Verbosity') — 메시지 출력 수준 설정

- 원문: https://psychtoolbox.org/docs/IOPort-Verbosity
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
oldlevel = IOPort('Verbosity' [, level]);
```

오류·경고·상태 메시지의 출력 수준(verbosity)을 설정해요. level은 선택 입력으로 새 수준이고, oldlevel은 이전 수준이에요.

## 수준

- 0: 아무것도 출력하지 않음
- 1: 오류 출력
- 2: 경고도 출력
- 3: 일부 정보도 출력
- 4: 더 유용한 정보 출력 (기본값)
- 5 초과: 매우 자세히 출력 (주로 드라이버 자체 디버깅용)

수준 5 자체의 동작은 원문에 적혀 있지 않아 미확인이에요.

## 같이 보기
원문에 같이 보기 항목이 없어요.
