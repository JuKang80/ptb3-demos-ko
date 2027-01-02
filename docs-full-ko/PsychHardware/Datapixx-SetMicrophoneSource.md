# Datapixx('SetMicrophoneSource') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetMicrophoneSource
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetMicrophoneSource') — 오디오 입력 소스 설정](../../docs/PsychHardware/Datapixx-SetMicrophoneSource.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetMicrophoneSource', source [, gain]);
```

Datapixx 오디오 입력 소스를 설정합니다.

- `source`: 다음 두 정수 값 중 하나를 가질 수 있습니다.
  - `1`: 마이크(Microphone)
  - `2`: 오디오 입력(Audio In)
  오디오 입력 데이터는 Datapixx의 두 입력 커넥터에서 수집할 수 있습니다. "MIC IN" 잭은 2V 바이어스(bias)가 있는 고임피던스(high-impedance) 마이크 입력입니다. 이는 저렴한 헤드셋에 달린 것과 같은 무전원(unpowered) 마이크용입니다. "Audio IN" 잭은 전원 공급식(powered) 마이크나 표준 라인 출력(1V RMS) 오디오 장비에 연결하기 위한 라인 레벨(1V RMS) 오디오 입력입니다.
- `gain`: 입력 신호에 적용되는 증폭률(`1`–`1000`)을 지정합니다. 선택 인자인 `gain`을 지정하지 않으면 마이크 입력의 경우 `100`, 라인 레벨 오디오 입력의 경우 `1`이 기본값으로 적용됩니다.

예시는 `DatapixxMicrophone*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`InitAudio`, `SetMicrophoneSchedule`
