# Datapixx('SetGrayLEDCurrents') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetGrayLEDCurrents
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetGrayLEDCurrents') — PROPixx 그레이스케일 교정 전류 불러오기](../../docs/PsychHardware/Datapixx-SetGrayLEDCurrents.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetGrayLEDCurrents' [, index=0]);
```

PROPixx를 그레이스케일(Grayscale) 모드에서 교정(calibrate)한 경우, 이 함수를 사용하여 교정된 전류 값을 불러올 수 있습니다.

이 함수는 `TScope` 모드와 다음 시퀀서(sequencer)에서 동작합니다: `RB3D`, `QUAD12X`, `GREY720`, `GREY3X`.

`index`는 불러올 교정 항목에 따라 `0` 또는 `1`이 될 수 있습니다.

### 관련 항목 (See also)

`SetPropixxDlpSequenceProgram`
