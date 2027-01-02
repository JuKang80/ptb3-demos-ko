# PsychPortAudio('SetOpMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-SetOpMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('SetOpMode') — 장치 동작 모드 재정의·조회](../../docs/PsychSound/PsychPortAudio-SetOpMode.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
oldOpMode = PsychPortAudio('SetOpMode', pahandle [, opModeOverride]);
```

열려 있는 오디오 장치 `'pahandle'`의 기본 동작 모드(mode of operation)를 재정의(override)하거나 기존/현재 모드를 반환합니다.

이 설정이 적용되려면 장치가 열려 있어야 하며 동작이 중지된 상태여야 합니다. 장치가 중지되어 있지 않으면 강제로 중지됩니다. 현재/기존 `opMode`는 선택적 반환값 `'oldOpMode'`로 반환됩니다.

`'opModeOverride'`는 선택적 새 `opMode`입니다. 장치를 열 때 초기 `opMode`는 `PsychPortAudio('Open', ...);`의 `'mode'` 매개변수를 통해 할당되며, 생략 시 오디오 재생이 기본값입니다.

모드는 일정한 제약 조건 내에서만 변경할 수 있습니다. 장치를 연 이후에는 재생 모드에서 캡처 모드로 전환하거나 단방향(simplex) 모드에서 전이중(full-duplex) 모드로 전환할 수 없습니다. 하지만 다른 특수 `opMode` 플래그는 변경할 수 있습니다. 예를 들어 `opMode` 값에 `'4'`를 더하거나 빼서 전이중 장치의 실시간(소프트웨어 기반) 저지연 모니터링 모드를 활성화하거나 비활성화할 수 있습니다.

장치가 열려 있는 동안 변경할 수 없는 설정은 이 함수가 무시합니다.

### 관련 항목 (See also)

[Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md), [Open](PsychPortAudio-Open.md), [Close](PsychPortAudio-Close.md)
