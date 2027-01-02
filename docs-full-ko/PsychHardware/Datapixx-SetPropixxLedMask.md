# Datapixx('SetPropixxLedMask') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxLedMask
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixxLedMask') — PROPixx LED 마스크 설정](../../docs/PsychHardware/Datapixx-SetPropixxLedMask.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixxLedMask' [, mask=0]);
```

`mask` 인자에 따라 PROPixx LED를 끕니다. `mask`는 어느 색상의 LED를 끌지 결정하며, 다음 값 중 하나를 가질 수 있습니다.

- `0`: 모든 LED가 켜집니다.
- `1`: `RED`가 꺼집니다.
- `2`: `GREEN`이 꺼집니다.
- `3`: `RED`와 `GREEN`이 꺼집니다.
- `4`: `BLUE`가 꺼집니다.
- `5`: `RED`와 `BLUE`가 꺼집니다.
- `6`: `BLUE`와 `GREEN`이 꺼집니다.
- `7`: 모든 LED가 꺼집니다.

### 관련 항목 (See also)

`GetVideoStatus`
