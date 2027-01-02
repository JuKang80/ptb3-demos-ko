# Datapixx('SetPropixxTScopeSchedule') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeSchedule
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixxTScopeSchedule') — T-Scope 재생 스케줄 설정](../../docs/PsychHardware/Datapixx-SetPropixxTScopeSchedule.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixxTScopeSchedule', scheduleOnset, scheduleRate, maxScheduleFrames [, startPage=1] [, nPages=maxScheduleFrames]);
```

PROPixx에서 T-Scope 이미지 시퀀스 재생을 위한 스케줄을 설정합니다.

- `scheduleOnset`: 스케줄 시작과 T-Scope의 두 번째 페이지가 커버 페이지(cover page)를 대체하는 시점 사이의 원하는 지연 시간(배정밀도 초 단위)입니다.
- `scheduleRate`: 연속적인 T-Scope 페이지가 제시되는 속도입니다. `scheduleRate`에는 두 가지 형식이 있으며, 단일 숫자 또는 2요소 배열로 지정할 수 있습니다. 단일 숫자인 경우 초당 정수 페이지 수(pages/second)를 지정합니다. 2요소 배열인 경우 첫 번째 요소는 속도를 지정하고, 두 번째 요소는 속도의 단위를 지정합니다.
  - `units = 1`: 속도를 초당 정수 페이지 수(pages/second)로 해석합니다.
  - `units = 2`: 속도를 DVI 입력으로 수신되는 비디오 프레임당 정수 페이지 수(pages/video frame)로 해석합니다.
  - `units = 3`: 속도를 페이지당 배정밀도 초(seconds/page, 프레임 주기)로 해석합니다.
  선택한 실제 형식과 관계없이 결과 프레임 속도는 10 kHz를 초과할 수 없습니다.
- `maxScheduleFrames`: T-Scope 애니메이션 지속 시간이 사전에 알려져 있는지에 따라 두 가지 모드로 동작합니다. 지속 시간이 알려져 있는 경우(예: 1000프레임) `maxScheduleFrames`에 `1000`을 그대로 전달합니다. 이 모드에서는 `StartPropixxTScopeSchedule`로 T-Scope 스케줄을 시작한 뒤 `maxScheduleFrames`에 도달하면 스케줄이 자동으로 종료됩니다. 지속 시간을 사전에 알 수 없는 경우 `maxScheduleFrames`에 `0`을 전달합니다. 이 모드에서는 `StopPropixxTScopeSchedule`을 사용하여 스케줄을 수동으로 중지할 때까지 재생이 계속됩니다.
- `startPage`: 이미지 데이터를 보관하는 PROPixx RAM 버퍼의 시작 위치를 지정합니다. 이 첫 번째 페이지는 "커버 페이지(cover page)"라고 하며, `EnablePropixxTScopePrepRequest`를 호출할 때 처음 표시됩니다. `StartPropixxTScopeSchedule`을 호출하기 전에 `WritePropixxTScopePages`를 사용하여 이미지를 이 주소로 다운로드하십시오.
- `nPages`: 이 시퀀스에서 사용할 PROPixx RAM 내 이미지 프레임 수를 지정합니다. 스케줄이 `nPages`보다 많은 페이지를 요청하면 커버 페이지 다음 페이지로 자동으로 되돌아가 반복(wrap back)됩니다. 이로 인해 주기적 자극(periodic stimulus)이 생성됩니다. 많은 응용 분야에서는 고정된 페이지 블록을 한 번만 통과하는 것으로 전체 자극을 표현합니다. 이러한 경우 `nPages`는 기본값인 `maxScheduleFrames`로 둘 수 있습니다.

`StartPropixxTScopeSchedule`을 호출할 때마다 그 전에 반드시 `SetPropixxTScopeSchedule`을 호출해야 합니다(즉, `StartPropixxTScopeSchedule`을 여러 번 호출하려면 각 호출마다 별도의 `SetPropixxTScopeSchedule` 호출이 필요합니다).

스케줄 타이밍은 하드웨어에서 마이크로초 정밀도로 구현됩니다.

예시는 `Propixx10kHzTScopeDemo.m`을 참고하십시오.

### 관련 항목 (See also)

`EnablePropixxTScope`, `EnablePropixxTScopePrepRequest`, `WritePropixxTScopePages`, `StartPropixxTScopeSchedule`
