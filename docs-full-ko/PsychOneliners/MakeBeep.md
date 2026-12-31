# MakeBeep — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MakeBeep
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MakeBeep — 지정 주파수·길이의 순음(비프음) 파형 생성](../../docs/PsychOneliners/MakeBeep.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
[beep,samplingRate] = MakeBeep(freq,duration,[samplingRate])
```

지정한 `freq`(Hz)와 `duration`(초)의 순음(pure tone)을 생성하기 위해 `Snd`에서 사용할 수 있는 배열을 계산합니다. `samplingRate`의 기본값은 `Snd('DefaultRate')`입니다.

```matlab
beep = MakeBeep(freq,duration);
Snd('Open');
.... do some stuff ....
Snd('Play',beep);
```

---

### 관련 항목 (See also)

`Snd`

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/MakeBeep.m`
