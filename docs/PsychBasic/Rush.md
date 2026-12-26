# Rush

- **원문 URL**: https://psychtoolbox.org/docs/Rush
- **확인 날짜**: 2026-12-26
- **번역 범위**: 공식 `Rush` 문서 전체 요약·재구성 (비권장/하위 호환 안내, 호출 문법, 인자 설명, 대표 사용 예제 및 관련 함수). 참고: 원문 하단 공식 경로는 `Psychtoolbox/PsychPriority/Rush.m`이며, `priorityLevel` 생략 시 기본값·종료/오류 시 우선순위 복원 방식·셀 배열 처리 규칙 및 최신 OS 동작 변경 여부는 원문 미기재(`미확인`).

## 개요

`Rush`는 다른 시스템 작업의 방해를 최소화하면서 핵심 MATLAB 코드를 실행하기 위해 만들어진 함수입니다. (공식 경로: `Psychtoolbox/PsychPriority/Rush.m`)

```matlab
Rush(rushedCode, priorityLevel)
```

> **중요 (원문 Note)**: 이 함수는 더 이상 필요하지 않습니다. 스크립트를 단순하게 유지하려면 대신 **`Priority()`**를 사용하십시오. `Rush`는 오래된 기존 코드가 계속 동작하도록 **하위 호환성(backward compatibility)** 목적으로만 남겨져 있습니다.

## 인자

| 인자 | 구분 | 기본값 | 설명 |
|---|---|---|---|
| `rushedCode` | 필수 | — | `EVAL`에 전달할 MATLAB 코드 문자열. 문자열 안에 `;` 또는 `,`로 구분해 여러 구문을 넣을 수 있음 |
| `priorityLevel` | 선택 | `미확인` | 인터럽트 작업을 어느 수준까지 차단할지 지정하는 우선순위 단계 (허용 설정은 `help Priority` 참고) |

- 원문은 `SND`나 `SCREEN 'WaitBlanking'`처럼 실행 중 사용할 함수들이 정상 동작하는 최고 우선순위를 구하기 위해 특정 `priorityLevel` 숫자를 하드코딩하지 말고 **`MaxPriority`**를 호출하도록 권장합니다. 이렇게 하면 컴퓨터 환경이 달라져도 최적 우선순위에 맞게 자연스럽게 적응합니다.
- **[역주]** 본문 설명에서는 첫 번째 인자 `rushedCode`를 `EVAL`에 전달되는 문자열(string)로 기술하지만, 바로 아래 원문 사용 예제에서는 여러 줄 문자열을 원소로 담은 셀 배열(`loop = { ... };`)을 `Rush(loop, priorityLevel)`에 전달하고 있습니다.

## 원문 사용 예제 요약

원문은 실행 전 MEX 파일 로드와 변수 사전 할당을 마친 뒤 `MaxPriority`로 우선순위를 조회해 `Rush`를 호출하는 전형적인 패턴을 제시합니다.

```matlab
Screen('Screens'); % 모든 함수(SCREEN.mex)를 메모리에 미리 로드
i = 0;             % 모든 변수를 미리 할당
loop = {
  'for i=1:100;'
    'Screen(window,''WaitBlanking'');'
    'Screen(''CopyWindow'',w(i),window);'
  'end;'
};
priorityLevel = MaxPriority(window, 'WaitBlanking');
Rush(loop, priorityLevel);
```

- **[역주]** 위 원문 예제에 등장하는 `SCREEN.mex`, `Screen(window, 'WaitBlanking')`, `Screen('CopyWindow', ...)`는 구버전 Psychtoolbox(PTB-2 / Mac OS 9) 시절의 API입니다. 현재 PTB-3에서는 `Rush` 대신 `Priority()`로 우선순위를 올린 뒤 일반 MATLAB 루프 안에서 `Screen('DrawTexture', ...)`와 `Screen('Flip', ...)`을 사용해 수직 귀선(vertical retrace)에 맞춰 화면을 갱신합니다. 또한 원문 웹 페이지에서는 코드 속 따옴표가 HTML 스마트 따옴표(`‘`, `’`)로 변환되어 있으므로 실제 MATLAB 코드에서는 ASCII 작은따옴표(`'`)를 사용해야 합니다.

## 원문 미확인 사항

- 선택 인자 `priorityLevel`을 생략했을 때 적용되는 기본값: `미확인`
- `Rush` 실행 완료 후 또는 내부 코드 오류 발생 시 이전 우선순위로 자동 복원되는지 여부: `미확인`
- `rushedCode`로 셀 배열을 전달할 때의 내부 결합 방식 및 `eval` 평가 작업 공간(workspace) 규칙: `미확인`
- 반환값 유무 및 최신 MATLAB/Octave·운영체제에서의 호환성 변경 여부: `미확인`

## 관련 함수

- `Priority` (본문 언급: `MaxPriority`, `Screen`, `SND`)
