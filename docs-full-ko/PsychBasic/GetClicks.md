# GetClicks — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetClicks
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetClicks — 마우스 클릭 대기 및 횟수 세기](../../docs/PsychBasic/GetClicks.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[clicks,x,y,whichButton,clickSecs] = GetClicks([windowPtrOrScreenNumber][, interclickSecs][, mouseDev][, untilTime=inf])
```

사용자가 마우스를 클릭할 때까지 기다린 다음, 클릭 간 허용 시간(inter-click interval) 이내에 연속으로 발생한 클릭 횟수를 셉니다. 클릭 횟수 `'clicks'`, 마우스 위치 `'x'`, `'y'`, 눌린 버튼의 인덱스를 담은 벡터 `'whichButton'`, 그리고 각 클릭이 감지된 시각의 타임스탬프를 담은 벡터 `'clickSecs'`를 반환합니다.

`x`, `y` 위치는 첫 번째 마우스 클릭을 누르는 순간(downstroke)의 위치입니다. 창이나 화면 번호를 전달한 경우 마우스 위치 `(x, y)`는 "로컬(local)" 좌표, 즉 해당 창 또는 화면의 원점 기준 상대 좌표가 됩니다. 그렇지 않으면 "글로벌(global)" 좌표, 즉 데스크톱 원점 기준 상대 좌표가 됩니다.

허용되는 클릭 간 간격은 MATLAB 전역 변수 `"ptb_mouseclick_timeout"`에 초 단위 값을 설정하여 조정할 수 있습니다. 예를 들어 `global ptb_mouseclick_timeout; ptb_mouseclick_timeout = 1;`과 같이 설정하면 클릭 간 간격이 1초가 됩니다. 기본 간격은 500밀리초(msecs)입니다.

특정 `GetClicks` 호출에 대해서만 선택적 인자 `'interClickSecs'`로 클릭 간 간격을 덮어써 지정할 수도 있습니다. 이 값을 `0`으로 설정하면 다중 클릭 감지가 비활성화되어 첫 번째 마우스 클릭 또는 버튼 눌림만 기다린 뒤 즉시 반환합니다.

선택적 매개변수 `'untilTime'`을 제공하면 `GetClicks`는 해당 시각까지만 첫 번째 클릭을 기다리고, 첫 번째 클릭이 발생했는지 여부와 관계없이 반환합니다. 이렇게 타임아웃이 발생하면 모든 반환 인자는 `0`이 됩니다. 예를 들어:

```matlab
[clicks,x,y,whichButton,clickSecs] = GetClicks(window, 0.2, [], GetSecs + 5);
```

위 호출은 첫 번째 클릭이 발생하기를 최대 5초 동안 기다린 뒤, 두 번째 클릭을 위해 추가로 0.2초를 기다리고, 이어서 세 번째 클릭을 위해 다시 0.2초를 기다립니다.

선택적 `'mouseDev'` 매개변수를 사용하면 시스템에 포인터 장치가 여러 개 있을 때 조회할 특정 마우스나 포인터 장치를 선택할 수 있습니다. 현재는 Linux 전용이며 다른 운영체제에서는 조용히 무시됩니다.

---

### 관련 항목 (See also)

`GetMouse`, `SetMouse`, `GetMouseIndices`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetClicks.m`
