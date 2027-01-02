# Eyelink('SendKeyButton') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-SendKeyButton
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('SendKeyButton') — 키·버튼 상태 변화를 트래커에 전송](../../docs/PsychHardware/Eyelink-SendKeyButton.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result =] Eyelink('SendKeyButton', code, mods, state)
```

키/버튼 상태 변화를 트래커로 전송합니다.

- `code` = `KB_BUTTON`, `mods` = 버튼 번호
- `state`는 `KB_PRESS`, `KB_RELEASE` 또는 `KB_REPEAT`입니다.
- 반환값: `OK_RESULT` 또는 `LINK_TERMINATED_RESULT`

### 참고 항목

(없음)
