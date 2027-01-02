# OldNewRecogExp — 구/신 재인 실험 완전 예제

> 📘 원문 번역본: [OldNewRecogExp — 원문 충실 번역](../../docs-full-ko/PsychDemos/OldNewRecogExp.md)

학습 단계(study phase)와 검사 단계(test phase)로 구성된 단순한 구/신(old/new) 재인 실험 예제입니다. 텍스트 목록(`studylist.txt`, `testlist.txt`)에서 시행 조건을 읽어 무작위 순서로 이미지를 제시하고, 참가자 응답(`c`/`m` 키)과 반응시간을 `OldNewRecogExp_<subNo>.dat` 파일로 저장합니다.

## 자주 쓰는 예시

```matlab
OldNewRecogExp(1, 1);   % 참가자 1번, hand=1 응답 키 매핑으로 실험 실행
OldNewRecogExp(99, 1);  % 참가자 99번으로 테스트 실행 (100 이상은 기존 파일 검사 생략)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subNo` | 참가자 번호. 출력 파일명(`OldNewRecogExp_<subNo>.dat`)에 쓰이며 `subNo > 99`이면 기존 파일 존재 검사를 생략 | 필수 |
| `hand` | 검사 단계의 `c`/`m` 키와 구(old)·신(new) 응답 매핑 선택(손잡이 및 응답 편향 역균형용) | 필수 |

## 주의할 점

- 학습 단계에서는 `studylist.txt`의 사물 이미지 3개를 각 2초씩 제시한 뒤 `n` 키로 진행하며, 검사 단계에서는 `testlist.txt`의 이미지 6개를 0.5초 또는 키 응답 시까지 제시해 `c`/`m` 키로 구/신을 판단합니다.
- macOS(OSX)와 Linux 환경에서는 파일 이름의 대소문자를 구분할 수 있으므로 목록 파일(`studylist.txt`, `testlist.txt`)과 이미지 경로의 대소문자를 정확히 맞춥니다.
- 파일에서 시행 조건을 읽고 무작위화해 정확도·반응시간을 기록하는 기본 실험 골격을 보여 주는 고전 예제이며, 최신 PTB-3 기능은 다른 데모를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/PsychExampleExperiments/OldNewRecognition/OldNewRecogExp.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/OldNewRecogExp](https://psychtoolbox.org/docs/OldNewRecogExp) · 확인: 2026-12-26 · 관련: [PsychExampleExperiments](PsychExampleExperiments.md), [KbCheck](../PsychBasic/KbCheck.md), [KbWait](../PsychBasic/KbWait.md)</sub>
