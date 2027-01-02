# MullerLyerIllusion — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MullerLyerIllusion
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MullerLyerIllusion — 뮐러-라이어 착시 완전 실험 예제](../../docs/PsychDemos/MullerLyerIllusion.md)

---

##### > Psychtoolbox > PsychDemos > PsychExampleExperiments

```matlab
results = MullerLyerIllusion(subID)
```

Psychtoolbox로 뮐러-라이어 착시(Muller-Lyer Illusion)를 제시하는 완전한 실험 예제입니다.

### 입력 (Input)

- `subID`: 피험자 ID(스칼라), 기본값은 `66`입니다.

### 출력 (Output)

- `results`: 시행당 한 행으로 구성된 수치 행렬이며, 열 헤더는 다음과 같습니다.

```matlab
colHeaders = {'subID', 'trial no', 'trial ID', 'length l1', 'headdir l1', ...
  'length l2', 'headdir l2', 'length ratio', 'correct', 'rt PTB', 'rt ML'}
```

이 실험에서는 두 개의 선(`l1`과 `l2`)이 제시되며, 각 선의 양 끝에는 안쪽 또는 바깥쪽을 향하는 화살촉(arrow heads)이 붙을 수 있습니다. 피험자는 두 기본 선분의 상대 길이를 판단하여 같으면 `'s'`, 다르면 `'d'` 키를 눌러 응답합니다. 정오 여부(correctness)와 반응 시간(reaction times)이 기록되며, 정밀도를 비교하기 위해 반응 시간은 두 가지 다른 방법으로 측정합니다.
- `rt PTB`: 더 정밀하다고 여겨지는 PTB 명령을 사용합니다.
- `rt ML`: MATLAB 기본 내장 `tic`/`toc` 스톱워치를 사용합니다.

이 실험은 선 길이(`l1`, `l2`)와 화살촉 방향(`l1`, `l2`) 요인으로 구성된 균형 잡힌 `2x2x2x2` 설계입니다.
- 무작위로 추출된 3회의 연습 시행(training trials) 뒤에 16회의 본 시행(test trials)이 무작위 순서로 제시됩니다.
- 정확한 실험 설계는 `condtable`(코드 하단 참고)에 정의되어 있으며, 각 행은 하나의 시행을, 열은 네 가지 요인을 나타냅니다.
- 선 길이는 `1` 또는 `2`가 될 수 있으며, 이 값은 `1 x 2` 벡터 `hll`(반선 길이, half line length, 10% 차이)의 인덱스로 사용됩니다.
- 인덱스를 사용함으로써 매 시행마다 자극을 무작위 배율(random factor)로 크기 조절할 수 있습니다.
- 화살촉 방향은 `-1`(바깥쪽 방향), `0`(화살촉 없음), `1`(안쪽 방향)이 될 수 있으며, 현재 설계에서는 `0`을 사용하지 않습니다.

작성자: N. Ruh, `15/02/2008`.

### 참고 문헌 예시 (Exemplary reference)

Restle F & Decker J (1977) Size of the Mueller-Lyer illusion as a function of its dimensions: Theory and data. *Perception & Psychophysics* 21:489-503

### 변경 이력 (History)

- `3/3/2008`: Psychtoolbox에 포함됨 (MK).

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychExampleExperiments/MullerLyerIllusion.m`
