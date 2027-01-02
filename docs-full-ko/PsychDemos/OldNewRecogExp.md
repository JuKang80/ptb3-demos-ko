# OldNewRecogExp — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/OldNewRecogExp
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [OldNewRecogExp — 구/신 재인 실험 완전 예제](../../docs/PsychDemos/OldNewRecogExp.md)

---

##### > Psychtoolbox > PsychDemos > PsychExampleExperiments > OldNewRecognition

```matlab
OldNewRecogExp(subNo,hand);
```

구/신 재인 실험(old/new recognition experiment)의 예제입니다.

간단한 구/신 재인 실험 예제로, 학습 단계(study phase)와 검사 단계(test phase) 두 단계로 나뉩니다.

### 학습 단계 (Study phase)

학습 단계에서는 피험자에게 사물 이미지 3장이 무작위 제시 순서로 제시되며, 피험자는 이를 학습하고 기억해야 합니다. 각 이미지는 2초의 `'duration'` 동안 제시된 뒤 사라지며, 피험자는 키보드의 `'n'` 키를 눌러 다음 제시로 넘어가야 합니다. `'study'` 사물 목록은 `'studylist.txt'` 파일에서 읽어 들입니다.

### 검사 단계 (Test phase)

검사 단계에서는 `'testlist.txt'` 파일에 정의된 검사 이미지들이 다시 무작위 순서로 피험자에게 제시됩니다. 검사 이미지는 0.5초의 `'duration'` 동안 또는 피험자가 키를 눌러 응답할 때까지 제시됩니다. 피험자는 두 개의 키 중 하나를 눌러 해당 검사 이미지가 학습 단계에서 이전에 제시된 "구(old)" 이미지인지, 학습 단계에서 보지 못한 "신(new)" 이미지인지 답해야 합니다. 사용되는 키는 `'c'`와 `'m'`이며, 키와 응답("old" 또는 "new")의 매핑은 입력 인자 `"hand"`로 선택하여 피험자의 주 손(handedness)이나 응답 편향(response bias)을 균형화할 수 있습니다.

세션이 끝나면(`'testlist.txt'`의 모든 이미지가 제시 및 검사 완료되면) 피험자의 응답과 반응 시간(reaction time) 결과가 모두 `'OldNewRecogExp_xx.dat'` 파일에 저장됩니다. 여기서 `'xx'`는 스크립트에 입력 인자 `"subNo"`로 전달한 피험자 번호입니다.

### 입력 매개변수 (Input parameters)

- `subNo`: 피험자 번호입니다. 기존 파일 존재 여부 확인을 건너뛰려면 `subNo > 99`를 사용하십시오.
- `hand`: 검사 단계의 응답 매핑입니다.
- 예: `OldNewRecogExp(99,1);`

### 설계 예시 (Example DESIGN)

- 학습 단계(STUDY PHASE): 사물 3개 학습
- 검사 단계(TEST PHASE): 사물 6개 제시, 해당 사물이 구(old)인지 신(new)인지 판단

### 이 스크립트가 시연하는 내용 (This script demonstrates)

- 각 시행의 조건을 얻기 위해 파일에서 읽기
- 조건 무작위화(학습 단계 및 검사 단계)
- 이미지 표시 및 응답 수집(반응 시간, 정확도)
- `"OldNewRecogExp_<subNo>.dat"` 파일에 데이터 기록

구 Psychtoolbox-2 대비 Psychtoolbox-3의 새로운 기능은 함께 포함된 다른 데모들을 참고하십시오.

`Screen` 함수 호출 방식의 몇 가지 변경 사항과 `try ... catch` 구문을 제외하면, 이 코드는 전형적인 OS9 실험을 그대로 재현합니다.

이전 MacOS-9 사용자에게 참고 사항(NOTE): OSX는 대소문자를 구분합니다(case sensitive)!!!

### 변경 이력 (History)

- `05/24/05`: University of NewCastle의 Quoc Vuong, PhD가 Psychtoolbox-3 Version 1.0.6 사용 예제로 작성하여 기여함.
- `03/01/08`: Mario Kleiner가 Psychtoolbox 3.0.8에 추가된 새 기능을 활용하도록 코드를 수정함.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychExampleExperiments/OldNewRecognition/OldNewRecogExp.m`
