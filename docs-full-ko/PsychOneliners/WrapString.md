# WrapString — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/WrapString
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [WrapString — 지정 글자 수에 맞춰 문자열 자동 줄바꿈](../../docs/PsychOneliners/WrapString.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
wrappedString = WrapString(string,[maxLineLength])
```

공백을 줄바꿈 문자(`'\n'`)로 바꾸어 텍스트를 줄바꿈하며, `maxLineLength`(기본값 74자)를 넘지 않는 범위에서 각 줄을 가능한 한 길게 만듭니다. `WrapString`은 단어가 `maxLineLength`보다 길더라도 단어를 중간에서 끊지 않습니다. 반환되는 `wrappedString`은 일부 공백이 줄바꿈으로 변환된 점을 제외하면 전달한 `string`과 동일합니다. 텍스트를 보기 좋게 정리해 줄 뿐만 아니라, 출력 폭을 충분히 좁게 만들어 이메일로 보냈을 때 모든 줄이 무작위로 끊겨 읽기 어려워지지 않고 보낸 그대로 수신되도록 합니다.

이 방식은 픽셀이 아니라 글자 수를 세는 방식에 기반하므로, 가변폭(proportionally spaced) 글꼴이 아니라 고정폭(monospaced) 글꼴에서만 비교적 고른 오른쪽 여백을 얻을 수 있다는 점에 유의합니다. 보다 일반적인 해결책은 `Screen` `'TextWidth'` 또는 `TextBounds`를 사용하여 글자 수가 아니라 픽셀 수를 세는 방식에 기반하는 것입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/WrapString.m`
