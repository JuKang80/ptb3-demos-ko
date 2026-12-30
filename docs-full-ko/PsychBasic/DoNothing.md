# DoNothing — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DoNothing
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DoNothing — MEX 함수 호출 오버헤드 측정용 더미 함수](../../docs/PsychBasic/DoNothing.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
function [empty1,etc]=DoNothing([arg1],[etc])
```

`DoNothing`은 MATLAB에서 MEX 함수를 호출할 때 발생하는 오버헤드(overhead)를 측정하기 위해 사용하는 더미 MEX 루틴입니다. 입력 인자는 모두 무시됩니다. `DoNothing`은 명시적으로 지정된 각 출력 인자마다 빈 행렬을 반환합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/DoNothing.m`
