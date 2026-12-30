# KbKeysAction — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/KbKeysAction
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [KbKeysAction — 눌린 키에 따라 값 올리고 내리기](../../docs/PsychBasic/KbKeysAction.md)

---

##### > Psychtoolbox > PsychBasic

이제 `mapKeys`의 도움을 받아 다음과 같이 사용합니다(세 번째 예시는 개선할 여지가 있습니다):

```matlab
lum = KbKeysAction(keyCodes, 'a', 's', lum, -50, 50);
depth = KbKeysAction(keyCodes, 'z', 'x', depth, -50, 50);
quitTime = KbKeysAction(keyCodes, '', 'q', 0, 0, 1);
end
```

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/KbKeysAction.m`
