# MullerLyerIllusion — 뮐러-라이어 착시 완전 실험

- 원문: https://psychtoolbox.org/docs/MullerLyerIllusion
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

호출 구문은 `results = MullerLyerIllusion(subID)`이에요. Psychtoolbox로 뮐러-라이어 착시를 제시하는 완전한 실험이에요.

입력 subID는 참가자 ID(스칼라)이고 기본값은 66이에요. 출력 results는 시행마다 한 행인 수치 행렬이고 열은 subID, trial no, trial ID, length l1, headdir l1, length l2, headdir l2, length ratio, correct, rt PTB, rt ML이에요.

실험에서는 두 선 l1과 l2를 제시하고, 각 선 끝에는 안쪽이나 바깥쪽을 가리키는 화살촉이 있을 수 있어요. 참가자는 기본 선들의 상대 길이를 판단해 같으면 s, 다르면 d를 눌러 응답해요. 정답 여부와 반응 시간을 기록하는데, 반응 시간은 정밀도를 비교하려고 두 방법으로 재요. rt PTB는 더 정밀하다고 여겨지는 PTB 명령에 기대고, rt ML은 Matlab 기본 tic/toc 스톱워치를 써요.

설계는 선 길이(l1, l2)와 화살촉 방향(l1, l2)을 요인으로 하는 역균형 2x2x2x2 설계예요. 검사 시행 16개는 무작위 순서로 제시되고, 그 앞에 무작위로 뽑은 훈련 시행 3개가 있어요. 정확한 설계는 condtable에 정의돼 있고, 각 행이 한 시행, 열이 네 요인이에요. 선 길이는 1이나 2일 수 있고, 이 값은 1x2 벡터 hll(반쪽 선 길이, 차이 10%)의 색인으로 쓰여요. 색인을 쓰면 시행마다 자극을 무작위 배율로 키우거나 줄일 수 있어요. 화살촉 방향은 -1(바깥쪽), 0(화살촉 없음), 1(안쪽)일 수 있는데, 0은 현재 설계에서 쓰지 않아요.

N. Ruh가 2008-02-15에 작성했어요. 예시 참고 문헌으로 Restle과 Decker(1977)의 뮐러-라이어 착시 크기에 관한 논문이 적혀 있어요. 2008-03-03에 Psychtoolbox에 포함됐어요(MK).

파일 위치는 `Psychtoolbox/PsychDemos/PsychExampleExperiments/MullerLyerIllusion.m`이에요.

[역주] 원문 제목과 함수명은 MullerLyer로 적히고 참고 문헌 설명에서는 Mueller-Lyer로 적혀 표기가 달라요. 또 Matlab's 표기는 소유격 형태가 어색해요.
