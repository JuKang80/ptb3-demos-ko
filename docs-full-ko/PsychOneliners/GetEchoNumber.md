# GetEchoNumber — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetEchoNumber
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetEchoNumber — 화면에 표시하며 키보드로 숫자 입력받기](../../docs/PsychOneliners/GetEchoNumber.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
number = GetEchoNumber(window, msg, x, y [, textColor][, bgColor][, deviceIndex][, untilTime=inf][, KbCheck args...])
```

키보드로 입력한 숫자를 받아옵니다. 입력은 `<return>` 또는 `<enter>` 키로 종료됩니다. 입력된 문자는 화면에 표시됩니다. `Screen` 창 안에서 입출력을 수행할 때 유용하며, `number = str2num(GetEchoString(...))`과 동일합니다.

선택적 `untilTime` 마감 시각 내에 유효한 숫자가 입력되지 않으면 빈 행렬을 반환합니다. 공백이나 쉼표로 구분하여 두 개 이상의 숫자를 입력하는 등 여러 숫자가 입력되면 해당 숫자들을 담은 열 벡터를 반환합니다.

입력된 문자는 창에 표시됩니다. Delete 또는 Backspace 키는 올바르게 처리되어 마지막으로 입력한 숫자를 지웁니다.

- `window` = 그리기를 수행할 창
- `msg` = 입력을 안내하기 위해 표시하는 메시지 문자열
- `x`, `y` = 메시지 프롬프트의 시작 위치
- `textColor` = 텍스트를 그릴 때 사용할 색상
- `bgColor` = 텍스트의 배경색. 기본값은 투명 배경입니다. 비어 있지 않은 `bgColor`를 지정하면 해당 색상이 사용됩니다. `bgColor`를 지정한 경우 현재 Alpha 블렌딩 설정이 텍스트 표시 모습에 영향을 줍니다!

`bgColor`를 지정하지 않으면 잘못 입력한 숫자를 Backspace 키로 시각적으로 삭제하거나 되돌릴 수 없다는 점에 유의합니다.

이 함수는 `GetKbChar()`를 사용하며, 이를 통해 `KbCheck()`로 키보드 입력을 받습니다. 선택적 `deviceIndex` 인자로 사용할 키보드의 `deviceIndex`를 지정할 수 있으며, `untilTime`으로 응답 마감 시각을 지정할 수 있습니다. 사용자가 `untilTime`까지 ENTER를 누르지 않으면 함수가 시간 초과(time out)되어 빈 `number`를 결과로 반환합니다. 그 밖의 추가 선택 인자는 `GetKbChar()` 함수로 그대로 전달됩니다.

---

### 관련 항목 (See also)

`GetNumber`, `GetString`, `GetEchoString`, `GetKbChar`

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/GetEchoNumber.m`
