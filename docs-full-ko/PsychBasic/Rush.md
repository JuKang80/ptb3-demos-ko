# Rush — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Rush
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Rush — 지정 우선순위로 MATLAB 코드 실행 (구버전 호환용)](../../docs/PsychBasic/Rush.md)

---

##### > Psychtoolbox > PsychPriority

```matlab
Rush(rushedCode, priorityLevel)
```

참고(Note): 이 함수는 더 이상 필요하지 않습니다. 번거로움을 줄이려면 대신 `Priority()`를 사용합니다. 이 함수는 오래된 코드가 계속 실행되도록 하위 호환성을 유지하기 위해서만 남겨 두었습니다.

`Rush`는 다른 작업의 방해를 최소화하면서 MATLAB 코드의 핵심 부분을 실행합니다. 첫 번째 인자는 `EVAL`에 전달될 MATLAB 코드가 담긴 문자열입니다. 문자열 안에는 `";"` 또는 `","`로 구분된 여러 문장을 넣을 수 있습니다.

선택적 `"priorityLevel"` 인자는 인터럽트 작업을 어느 정도까지 차단할지 지정합니다. `SND`나 `SCREEN 'WaitBlanking'` 등 사용하는 함수들의 정상적인 동작을 허용하는 가장 높은 우선순위를 확인하려면 `MaxPriority`를 사용합니다. 특정 `priorityLevel` 값을 하드코딩하지 말고 항상 `MaxPriority`를 호출하여 프로그램이 어떤 컴퓨터에서든 자연스럽게 최적의 상태로 적응해 실행되도록 하는 것을 권장합니다. 전형적인 사용 예시는 다음과 같습니다.

```matlab
Screen('Screens'); % Make sure all functions (SCREEN.mex) are in memory.
i=0; % Allocate all variables.
loop={
  'for i=1:100;'
    'Screen(window,''WaitBlanking'');'
    'Screen(''CopyWindow'',w(i),window);'
  'end;'
};
priorityLevel=MaxPriority(window,'WaitBlanking');
Rush(loop,priorityLevel);
```

허용되는 `'priorityLevel'` 설정은 `"help Priority"`에 설명되어 있습니다.

---

### 관련 항목 (See also)

`Priority`

- 원문 파일 경로: `Psychtoolbox/PsychPriority/Rush.m`
