# Eyelink('IsConnected') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-IsConnected
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('IsConnected') — Eyelink 연결 상태 확인](../../docs/PsychHardware/Eyelink-IsConnected.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
status = Eyelink('IsConnected')
```

Eyelink가 (여전히) 연결되어 있는지 확인합니다.

- `1`: 연결됨
- `-1`: 더미(dummy) 모드로 연결됨
- `2`: 브로드캐스트(broadcast) 모드로 연결됨
- `0`: 연결되지 않음

### 관련 항목 (See also)

`Initialize`
