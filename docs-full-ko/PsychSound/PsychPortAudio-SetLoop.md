# PsychPortAudio('SetLoop') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-SetLoop
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('SetLoop') — 버퍼 재생 구간 제한](../../docs/PsychSound/PsychPortAudio-SetLoop.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
PsychPortAudio('SetLoop', pahandle[, startSample=0][, endSample=max][, UnitIsSeconds=0]);
```

오디오 장치 `'pahandle'`의 현재 오디오 재생 버퍼 내에서 오디오 재생을 특정 사운드 샘플 부분 구간(subrange)으로 제한합니다. 이 설정이 적용되려면 장치가 열려 있고 `'FillBuffer'`를 통해 사운드 버퍼가 생성되어 있어야 합니다. 이 설정은 스트리밍이 아닌 `'FillBuffer'`를 호출할 때마다 초기화됩니다.

- `'startSample'`: 재생할 첫 번째 샘플을 정의합니다. 기본값은 `0`(즉, 버퍼의 맨 첫 번째 샘플)입니다.
- `'endSample'`: 재생할 마지막 샘플을 정의합니다. 기본값은 버퍼의 끝입니다.

따라서 `'pahandle'` 외의 매개변수를 지정하지 않고 이 함수를 호출하면 재생 루프가 전체 버퍼 크기로 재설정됩니다. 사운드 재생이 활성화된 동안 루프 범위를 변경하는 것도 가능하지만, 재생 중에 가청 글리치나 아티팩트가 발생할 수 있으므로 권장하지 않습니다.

기본적으로 `'startSample'`과 `'endSample'`은 샘플 단위로 지정되지만, 선택적 플래그 `'UnitIsSeconds'`를 `0`이 아닌 값으로 설정하면 지정된 범위가 초 단위로 해석됩니다.

### 관련 항목 (See also)

[FillBuffer](PsychPortAudio-FillBuffer.md), [Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)
