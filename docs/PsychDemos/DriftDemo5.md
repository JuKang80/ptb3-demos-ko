# DriftDemo5 — 알파 블렌딩과 색 버퍼 마스킹으로 이중 격자 그리기

- 원문: https://psychtoolbox.org/docs/DriftDemo5
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftDemo5는 `Screen('DrawTexture')` 명령으로 애니메이션 격자를 보여 주는 데모예요. 소속 폴더는 PsychDemos예요. 사용법은 `DriftDemo5(angle, cyclespersecond, f, drawmask)`예요. 각 인자의 기본값은 원문에 적혀 있지 않아 미확인이에요.

원형 조리개를 통해 표류하는 사인파 격자 두 개를 보여 줘요. 첫 번째 표류 격자는 방향이 다른 두 번째 표류 격자를 보여 주는 고리(annulus)에 둘러싸여 있어요. 키를 누르거나 20초가 지나면 데모가 끝나요. 격자를 원형 조리개로 마스킹하는 데 알파 블렌딩과 색 버퍼 마스킹을 써요.

파라미터는 다음과 같아요. `angle`은 수직 방향에 대한 격자의 각도예요. `cyclespersecond`는 초당 사이클 단위의 격자 속도예요. `f`는 픽셀당 사이클 단위의 격자 주파수예요. `drawmask`를 1로 설정하면 격자 위에 가우시안 조리개가 그려져요.

[역주] 원문은 `drawmask` 설명 뒤에 마침표가 없고, 같이 보기의 `MovieDemo`가 어느 데모를 가리키는지는 미확인이에요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftDemo5.m`이에요.
