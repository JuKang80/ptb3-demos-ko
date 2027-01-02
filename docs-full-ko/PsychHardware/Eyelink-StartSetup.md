# Eyelink('StartSetup') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-StartSetup
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('StartSetup') — 트래커 설정 모드 진입](../../docs/PsychHardware/Eyelink-StartSetup.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[result =] Eyelink('StartSetup' [, stype=0])
```

설정 모드(setup mode)에 진입합니다. 기본적으로 `eyelink_start_setup()`이 호출됩니다. 선택 인자 `stype`을 `1`로 설정하면 대신 `do_tracker_setup()` 루틴이 호출됩니다.

### 참고 항목

(없음)
