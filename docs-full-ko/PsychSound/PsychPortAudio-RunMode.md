# PsychPortAudio('RunMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-RunMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('RunMode') — 장치 실행 모드 설정·조회](../../docs/PsychSound/PsychPortAudio-RunMode.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
oldRunMode = PsychPortAudio('RunMode', pahandle [,runMode]);
```

장치 `'pahandle'`의 일반 실행 모드(run mode)를 `'runMode'`로 설정하거나 기존 `runMode` 값을 반환합니다.

이 설정이 적용되려면 장치가 열려 있어야 하며, 설정을 변경하려면 재생이 중지된 상태여야 합니다. 재생이 중지되어 있지 않으면 강제로 중지됩니다. 슬레이브 장치에서는 `runMode` 변경이 지원되지 않습니다. 현재/기존 `runMode`는 선택적 반환값 `'oldRunMode'`로 반환됩니다.

`'runMode'`는 선택적 새 실행 모드입니다. 장치를 열 때 `runMode`의 기본값은 `1`입니다:

- 모드 `0`: 오디오 재생이 끝나면 오디오 하드웨어와 모든 내부 처리가 완전히 정지됩니다. 이는 시스템 리소스 사용량(하드웨어 및 연산 시간 모두)을 줄여 주지만, 다른 사운드(예: 연속된 사운드 시퀀스)를 재생하기 위해 장치를 다시 `'Start'`할 때 지연 시간이 다소 길어질 수 있습니다.
- `'runMode'` `1`: 오디오 재생이 끝나도 오디오 하드웨어와 처리 과정이 종료되지 않습니다. 대신 모든 것이 "핫 스탠바이(hot standby)" 상태로 활성 유지됩니다. 덕분에 `'RescheduleStart'` 함수를 통해 매우 빠르게(낮은 지연 시간으로) 사운드 재생을 재시작할 수 있습니다. 단점은 사운드가 재생되지 않을 때에도 시스템 리소스를 계속 사용한다는 점입니다. 향후 `runMode` 설정에서 더 흥미로운 옵션이 추가될 수 있으니 기대해 주십시오.

### 관련 항목 (See also)

[Start](PsychPortAudio-Start.md), [Stop](PsychPortAudio-Stop.md), [RescheduleStart](PsychPortAudio-RescheduleStart.md)
