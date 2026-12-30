# DoNothing — MEX 함수 호출 오버헤드 측정용 더미 함수

> 📘 원문 번역본: [DoNothing — 원문 충실 번역](../../docs-full-ko/PsychBasic/DoNothing.md)

MATLAB에서 MEX 함수를 호출할 때 발생하는 최소 오버헤드를 측정하기 위한 더미 MEX 루틴입니다. 전달한 입력 인자는 모두 무시하고 요청한 출력 인자마다 빈 행렬을 반환합니다.

## 자주 쓰는 예시

```matlab
startTime = GetSecs;
emptyResult = DoNothing(1, 2);                  % 입력을 무시하고 빈 행렬 반환
callOverhead = GetSecs - startTime;
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `arg1, ...` | 호출 오버헤드 테스트용 임의 입력 인자 (내부에서 모두 무시) | 입력 없이 호출 가능 |

출력 인자 `[empty1, ...]`를 지정하면 명시한 각 출력 변수마다 빈 행렬을 반환합니다.

## 주의할 점

- 실제 계산이나 하드웨어 제어 없이 MEX 호출 자체의 지연 시간만 벤치마크하는 용도입니다.
- 처음 호출할 때는 MEX 파일 로드 시간이 포함되므로, 순수 호출 오버헤드를 측정하려면 측정 루프 전에 한 번 미리 호출해 메모리에 올려 둡니다.

---
<sub>출처: [psychtoolbox.org/docs/DoNothing](https://psychtoolbox.org/docs/DoNothing) · 확인: 2026-12-26 · 관련: [GetSecs](GetSecs.md), [WaitSecs](WaitSecs.md)</sub>
