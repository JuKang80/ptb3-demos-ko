# GetMouse — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetMouse
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetMouse — 마우스 위치와 버튼 상태 조회](../../docs/PsychBasic/GetMouse.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
[x,y,buttons,focus,valuators,valinfo] = GetMouse([windowPtrOrScreenNumber][, mouseDev])
```

커서의 현재 `(x, y)` 위치와 마우스 버튼의 눌림/뗌 상태를 반환합니다. `"buttons"`는 `1 x N` 행렬이며, 여기서 `N`은 마우스 버튼의 개수입니다. 행렬의 각 요소는 마우스 버튼 하나를 나타냅니다. 해당 마우스 버튼이 눌려 있으면 요소는 참(`1`), 그렇지 않으면 거짓(`0`)입니다.

온스크린 창에 대한 선택적 `windowPtr` 인자를 제공하면 `GetMouse`는 선택적 네 번째 반환 인자 `'focus'`로 창의 포커스 상태도 함께 반환합니다. 창이 입력 포커스를 가지고 있으면 `'focus'`는 `1`, 그렇지 않으면 `0`입니다.

선택적 `'mouseDev'` 매개변수를 사용하면 시스템에 포인터 장치가 여러 개 있을 때 조회할 특정 마우스나 포인터 장치를 선택할 수 있습니다. 현재는 Linux 전용이며 다른 운영체제에서는 조용히 무시됩니다.

Linux에서 선택적 `'valuator'`(`valuators`) 반환 인자는 일반 마우스처럼 x축과 y축만 있는 것이 아닌 다축 장치(multi-axis device)의 모든 축에 대한 현재 값을 담습니다. 예를 들어 디지타이저 태블릿("Wacom" 펜 태블릿 등)에는 태블릿 표면 기준 펜 회전(rotation), 펜 기울기(tilt) 및 요(yaw) 각도, 태블릿 표면까지의 거리, 수직 및 접선 방향 펜 압력 등을 보고하는 축("valuators"라고도 함)이 추가로 있을 수 있습니다. 터치패드나 트랙패드는 손가락 접촉 면적이나 압력을 반환할 수 있습니다. 조이스틱은 조이스틱 자체의 기울어짐 외에 추가 슬라이더, 휠 또는 기타 조작부에 관한 정보를 반환할 수 있습니다.

`'valuators'`는 Linux에서 축 하나당 하나의 `double` 값을 담은 벡터입니다. OS X에서는 처음 두 항목이 마지막 조회 이후의 상대 마우스 이동량 `(deltaX, deltaY)`에 관한 정보를 반환하는데, 이는 운영체제가 알 수 없는 신뢰도와 알 수 없는 단위(아마도 픽셀)로 보고하는 값이므로 주의해서 사용해야 합니다! MS-Windows에서는 처음 두 항목이 Win32 API 함수 `GetPhysicalCursorPos()`가 보고하는 "물리적(physical)" 마우스 커서 위치(`PhysicalX`, `PhysicalY`)에 관한 정보를 반환하며, 역시 알 수 없는 신뢰도와 알 수 없는 단위로 보고되므로 주의해서 사용해야 합니다!

선택적 `'valinfo'` 구조체 배열은 각 valuator마다 하나씩의 구조체를 담습니다. 이 구조체에는 최솟값·최댓값, 해상도, 레이블(`label`) 등 해당 valuator에 관한 정보 필드가 포함됩니다. 이는 Linux에서만 완전히 지원됩니다. Windows와 OS X에서는 해당 valuator의 내용에 대한 간단한 정보를 담은 `'label'` 등 제한적으로만 유용한 정보를 보고합니다.

```matlab
% 아무 마우스 버튼이나 눌려 있는지 확인합니다.
if any(buttons)
  fprintf('Someone''s pressing a button.\n');
end

% 첫 번째 마우스 버튼이 눌려 있는지 확인합니다.
if buttons(1)
  fprintf('Someone''s pressing the first button!\n');
end

% 두 번째 마우스 버튼이 눌려 있는지 확인합니다.
if length(buttons)>=2 && buttons(2)
  fprintf('Someone''s pressing the second button!\n');
end
```

`length(buttons)`를 통해 사용 중인 마우스에 버튼이 몇 개 있는지 알 수 있습니다.

창이나 화면을 지정한 경우 커서 위치 `(x, y)`는 "로컬(local)" 좌표, 즉 해당 창 또는 화면의 원점 기준 상대 좌표가 됩니다. 그렇지 않으면 "글로벌(global)" 좌표, 즉 주 화면(메뉴 막대가 있는 화면)의 원점 기준 상대 좌표가 됩니다.

참고(NOTE): 클릭을 기다리기 위해 `GetMouse`를 사용하는 경우, 다음 마우스 누름을 기다리기 전에 사용자가 마우스 버튼에서 손을 떼어 현재 클릭을 마칠 때까지 기다리는 것을 잊지 마세요.

대신 `GetClicks()` 함수를 사용하여 마우스 클릭을 기다리고 첫 번째 클릭의 마우스 위치와 마우스 버튼 클릭 횟수를 반환받을 수도 있습니다.

```matlab
fprintf('Please click the mouse now.\n');
[x,y,buttons] = GetMouse;
while any(buttons) % 이미 눌려 있다면 뗄 때까지 대기
  [x,y,buttons] = GetMouse;
end
while ~any(buttons) % 누를 때까지 대기
  [x,y,buttons] = GetMouse;
end
while any(buttons) % 뗄 때까지 대기
  [x,y,buttons] = GetMouse;
end
fprintf('You clicked! Thanks.\n');
```

참고(NOTE): `GetMouse`는 다음과 같은 구식(obsolete) 사용법을 더 이상 지원하지 않습니다:

```matlab
xy = GetMouse([windowPtrOrScreenNumber])
```

(여기서 `xy`는 `x`, `y` 좌표를 담은 `1 x 2` 벡터였습니다.)

### OS X

마우스에 버튼이 세 개보다 많더라도 `GetMouse`는 마우스에 있는 버튼 개수만큼의 값을 반환합니다. `GetMouse`는 여러 대의 마우스를 구분할 수 없으며 항상 모든 마우스의 통합된 상태를 반환합니다.

### LINUX

`GetMouse`는 여러 개의 마우스 유사 장치를 구분할 수 있으며 추가 축(valuators)에 대한 정보도 반환할 수 있습니다. `GetMouse`는 마우스/트랙패드/트랙볼 장치의 상태 정보뿐만 아니라 펜 디지타이저 태블릿(예: Wacom 태블릿), 터치패드 및 터치스크린, 조이스틱/게임패드 장치에 대한 정보도 반환합니다. 다만 조이스틱/게임패드 조회에는 보통 `GamePad()` 함수를 사용합니다.

### M$-Windows

#### 제한 사항 (Limitations)

`GetMouse`는 항상 3버튼 마우스를 가정하므로 항상 세 개 버튼의 상태를 반환합니다. `GetMouse`는 여러 대의 마우스를 구분할 수 없으며 항상 모든 마우스의 통합된 상태를 반환합니다.

---

### 관련 항목 (See also)

`GetClicks`, `SetMouse`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/GetMouse.m`
