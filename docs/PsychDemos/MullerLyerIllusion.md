# MullerLyerIllusion — 뮐러-라이어 착시 완전 실험 예제

> 📘 원문 번역본: [MullerLyerIllusion — 원문 충실 번역](../../docs-full-ko/PsychDemos/MullerLyerIllusion.md)

안쪽 또는 바깥쪽 화살촉이 달린 두 선(`l1`, `l2`)의 상대 길이를 판단하는 뮐러-라이어(Müller-Lyer) 착시 완전 실험 스크립트입니다. 무작위 훈련 시행 3회와 역균형 `2x2x2x2` 검사 시행 16회를 진행하며, PTB 타이밍(`rt PTB`)과 MATLAB `tic`/`toc`(`rt ML`) 반응시간을 함께 기록해 `results` 행렬로 반환합니다.

## 자주 쓰는 예시

```matlab
results = MullerLyerIllusion;      % 기본 참가자 ID(66)로 실험 실행
results = MullerLyerIllusion(12);  % 참가자 ID 12로 실행 후 시행별 결과 행렬 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subID` | 참가자 ID(스칼라). 출력 행렬 `results`의 첫 번째 열에 기록 | `66` |

## 주의할 점

- 출력 `results`는 시행당 1행인 수치 행렬이며 11개 열(`subID`, `trial no`, `trial ID`, `length l1`, `headdir l1`, `length l2`, `headdir l2`, `length ratio`, `correct`, `rt PTB`, `rt ML`)로 구성됩니다.
- 참가자는 두 기준 선의 길이가 같으면 `s`, 다르면 `d` 키로 응답하며, 정밀한 반응시간 측정에는 MATLAB `tic`/`toc`(`rt ML`)보다 PTB 타이밍 명령에 기반한 `rt PTB`가 권장됩니다.
- 실험 조건은 `condtable`에 정의되며(`hll` 길이 차이 10%, 화살촉 방향 `-1` 바깥쪽 / `1` 안쪽 / `0` 없음은 현재 설계에서 미사용), 파일 위치는 `Psychtoolbox/PsychDemos/PsychExampleExperiments/MullerLyerIllusion.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MullerLyerIllusion](https://psychtoolbox.org/docs/MullerLyerIllusion) · 확인: 2026-12-26 · 관련: [DrawLine](../Screen/DrawLine.md), [KbCheck](../PsychBasic/KbCheck.md)</sub>
