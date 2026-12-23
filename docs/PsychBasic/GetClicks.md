# GetClicks — 마우스 클릭 기다리고 횟수 세기

- 원문: https://psychtoolbox.org/docs/GetClicks
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
[clicks,x,y,whichButton,clickSecs] = GetClicks([windowPtrOrScreenNumber][, interclickSecs][, mouseDev][, untilTime=inf])
```

사용자가 마우스를 클릭할 때까지 기다린 뒤, 클릭 간 간격 안에 이어지는 클릭 횟수를 세요. 클릭 수 `clicks`, 마우스 위치 `x`·`y`, 눌린 버튼 인덱스 벡터 `whichButton`, 각 클릭이 감지된 타임스탬프 벡터 `clickSecs`를 반환해요.

- (x,y)는 첫 마우스 클릭을 누르는 순간의 위치예요. 창이나 화면을 주면 그 원점 기준 로컬 좌표, 안 주면 데스크톱 원점 기준 전역 좌표예요.

## 클릭 간 간격
- MATLAB 전역 변수 `ptb_mouseclick_timeout`를 초 단위 값으로 설정해 허용 간격을 바꿀 수 있어요. 예를 들어 1로 두면 간격이 1초예요. 기본값은 500ms예요.
- 선택 인자 `interClickSecs`로 이번 호출만 간격을 덮어쓸 수 있어요. 0으로 두면 다중 클릭 감지를 끄고 첫 클릭이나 누름만 기다린 뒤 즉시 반환해요.

[역주] 원문 시그니처는 `interclickSecs`, 본문은 `interClickSecs`로 표기가 갈려요.

## untilTime과 mouseDev
- `untilTime`을 주면 첫 클릭을 그 시각까지만 기다리고, 첫 클릭이 있었든 없든 반환해요. 이렇게 타임아웃되면 모든 반환 인자가 0이에요. 예를 들어 `GetClicks(window, 0.2, [], GetSecs + 5)`는 첫 클릭을 최대 5초 기다리고, 그 뒤 두 번째 클릭을 0.2초, 세 번째 클릭을 또 0.2초 기다려요.
- `mouseDev`로 특정 마우스·포인터 장치를 고를 수 있지만 현재는 Linux에서만 되고, 다른 운영체제에서는 조용히 무시돼요.

## 같이 보기
GetMouse, SetMouse, GetMouseIndices
