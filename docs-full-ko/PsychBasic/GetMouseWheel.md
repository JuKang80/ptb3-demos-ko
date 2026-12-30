# GetMouseWheel — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetMouseWheel
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetMouseWheel — 마우스 휠 이동량 조회](../../docs/PsychBasic/GetMouseWheel.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
wheelDelta = GetMouseWheel([mouseIndex])
```

마지막 조회 이후 휠 마우스의 마우스 휠 위치 변화량을 "휠 클릭(wheel clicks)" 단위로 반환합니다. `'mouseIndex'`는 조회할 휠 마우스의 장치 인덱스입니다. 이 인자는 선택 사항이며, 생략하면 가장 먼저 감지된 실제 휠 마우스를 조회합니다.

### OS X

마우스 휠이 있는 마우스에 저수준으로 접근하기 위해 `PsychHID`를 사용합니다. 휠 상태를 충분히 자주 조회하지 않으면 내부 큐가 넘쳐(overflow) 일부 마우스 휠 움직임이 유실될 수 있으며, 그 결과 실제 이동량보다 더 작은 `'wheelDelta'`가 보고될 수 있습니다. OS X 10.4.11에서는 운영체제가 움직임 이벤트를 버리기 전까지 최대 10개의 개별 휠 움직임만 저장할 수 있습니다. 저수준 코드를 사용하므로 모든 휠 마우스에서 동작하지는 않을 수 있습니다.

### Linux

`GetMouse()`의 추가 valuator들을 사용하여 그중 하나가 마우스 휠을 나타내는지 확인한 뒤, 이전 값을 추적하여 해당 valuator의 절대 휠 위치를 휠 변화량(`wheelDelta`)으로 변환합니다.

### MS-Windows

이 함수는 지원되지 않으며 오류와 함께 실패합니다.

---

### 관련 항목 (See also)

`GetClicks`, `GetMouseIndices`, `GetMouse`, `SetMouse`, `ShowCursor`, `HideCursor`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetMouseWheel.m`
