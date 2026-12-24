# PsychGPURasterizerOffsets — GPU 공간 배치 오류 검사

- 원문: https://psychtoolbox.org/docs/PsychGPURasterizerOffsets
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

GPU가 내용을 지시한 위치에 정확히 놓는지 검사하는 함수예요. 그렇지 않으면 경고하고, 문제를 보상할 교정 오프셋을 돌려줘요. 위치 지정 방식마다 따로 검사하므로 방식별로 다른 오프셋이 보고될 수 있어요.

- 입력: `win`은 열린 온스크린 창의 핸들, `drivername`은 출력 메시지 앞에 붙일 드라이버 이름 문자열이에요.
- 출력: 드라이버 부정확성으로 생긴 (x, y) 오프셋이에요. 교정하려면 이 값의 부호를 뒤집어 적용해야 해요.
  - `(rpfx, rpfy)`: glRasterPos2f()용 교정 오프셋
  - `(rpix, rpiy)`: glRasterPos2i()용 교정 오프셋
  - `(vix, viy)`: glVertex2i()용 교정 오프셋
  - `(vfx, vfy)`: glVertex2f()용 교정 오프셋

[역주] 원문의 "postioning"은 positioning의 오타예요.
