# DriftWaitDemo — waitframes로 애니메이션 타이밍 맞추기

- 원문: https://psychtoolbox.org/docs/DriftWaitDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 핵심 발췌

DriftWaitDemo는 새 `Screen('DrawTexture')` 명령으로 움직이는 격자를 표시해요. 소속 폴더는 PsychDemos예요. Psychtoolbox-3에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대체해요.

이 데모는 옛 `Screen('WaitBlanking', ...)` 동작을 흉내 내는 방법을 보여 줘요. `waitframes`를 1보다 크게 두면 화면은 모니터 새로고침 간격 `waitframes`번마다 한 번씩만 갱신돼요.

사용법은 `DriftWaitDemo([movieDurationSecs=10][, waitframes=1])`예요. 선택 인자 `movieDurationSecs`는 요청하는 동영상 전체 길이(초)이고, `waitframes`는 각 프레임을 그리기 전에 기다릴 모니터 새로고침 간격 수예요.

원문은 CopyWindow와 DrawTexture를 비교해요. OS 9 Psychtoolbox에서는 `Screen('CopyWindow')`를 시간에 민감한 모든 이미지 표시에 썼고, 특히 움직이는 자극의 동영상 프레임 표시에 썼어요. 반면 `Screen('DrawTexture')`는 모든 그래픽 요소 표시에 쓰지 말고 MATLAB 행렬 표시에만 써야 해요. 선, 직사각형, 타원 같은 다른 그래픽 요소는 애니메이션 전에 오프스크린 창에 렌더링하지 말고, 애니메이션 동안 디스플레이 창에 직접 그리는 쪽을 권해요.

> [역주] 원문은 CopyWindow 비교 문장에서 `Screen ('CopyWindow")`처럼 여는 따옴표와 닫는 따옴표가 어긋나게 적혀 있어요.

같이 보기로 PsychDemos, MovieDemo, DriftDemo를 안내해요.

파일 위치는 `Psychtoolbox/PsychDemos/DriftWaitDemo.m`이에요.
