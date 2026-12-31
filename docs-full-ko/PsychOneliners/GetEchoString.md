# GetEchoString — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GetEchoString
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GetEchoString — 화면에 표시하며 키보드로 문자열 입력받기](../../docs/PsychOneliners/GetEchoString.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
[string,terminatorChar] = GetEchoString(window,msg,x,y,[textColor],[bgColor],[useKbCheck=0],[deviceIndex],[untilTime=inf],[KbCheck args...]);
```

키보드로 입력한 문자열을 받아옵니다. 입력은 `<return>` 또는 `<enter>` 키로 종료됩니다.

입력된 문자는 창에 표시됩니다. Delete 또는 Backspace 키는 올바르게 처리되어 마지막으로 입력한 문자를 지웁니다. `Screen` 창 안에서 입출력을 수행할 때 유용합니다.

- `window` = 그리기를 수행할 창
- `msg` = 입력을 안내하기 위해 표시하는 메시지 문자열
- `x`, `y` = 메시지 프롬프트의 시작 위치
- `textColor` = 텍스트를 그릴 때 사용할 색상
- `bgColor` = 텍스트의 배경색. 기본값은 투명 배경입니다. 비어 있지 않은 `bgColor`를 지정하면 해당 색상이 사용됩니다. `bgColor`를 지정한 경우 현재 Alpha 블렌딩 설정이 텍스트 표시 모습에 영향을 줍니다! `bgColor`를 지정하지 않으면 잘못 입력한 텍스트를 Backspace 키로 시각적으로 삭제하거나 되돌릴 수 없다는 점에 유의합니다.

선택적 플래그 `useKbCheck`를 `1`로 설정하면, 필요에 따라 추가적인 `KbCheck args...`와 함께 `KbCheck`를 사용하여 키보드에서 문자열을 받아옵니다. 그렇지 않으면 `GetChar`가 사용됩니다. `useKbCheck == 1` 모드는 표준 영숫자 키(문자, 알파벳 및 소수의 특수 기호)로 제한됩니다. 가능한 모든 문자를 처리할 수 없으며 비-미국(non-US) 키보드 배열에서는 동작하지 않습니다. 장점은 MS-Vista나 Windows-7 등 `GetChar`가 실패할 수 있는 환경에서도 안정적으로 동작한다는 점입니다.

`useKbCheck == 1`인 경우, `deviceIndex`를 통해 사용할 키보드의 `deviceIndex`를 선택적으로 지정할 수 있으며, `untilTime`으로 응답 마감 시각을 지정할 수 있습니다. 사용자가 `untilTime`까지 ENTER를 누르지 않으면 함수가 시간 초과(time out)되어 빈 `string`을 결과로 반환합니다. 그 밖의 추가 선택 인자는 `GetKbChar()` 함수로 그대로 전달됩니다.

---

### 관련 항목 (See also)

`GetNumber`, `GetString`, `GetEchoNumber`, `GetKbChar`

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/GetEchoString.m`
