# MeasSpd — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MeasSpd
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MeasSpd — 색 측정기로 분광 전력 분포 측정](../../docs/PsychHardware/MeasSpd.md)

---

##### > Psychtoolbox > PsychHardware

```matlab
[spectrum,qual] = MeasSpd([S],[meterType],[syncMode])
```

이 루틴은 측정기에서 반환된 원시(raw) 값을 파장 샘플링 벡터 `S`(`S = [startWl deltaWl nWlSamples]`)에 맞춰 스플라인 보간(spline)합니다.

스플라인 보간 과정에서는 파장 샘플링 간격 `deltaWl`에 따라 전력 단위 변환을 함께 처리합니다. 즉, 전력은 파장 대역당 전력(power per wlband) 단위로 변환됩니다. PTB에서 널리 사용되는 이 관례 덕분에 파장에 대해 수치 적분을 수행할 때 `deltaWl`을 곱하는 과정을 생략할 수 있지만, 다소 직관적이지 않을 수 있습니다.

나중에 다른 파장 샘플링으로 다시 스플라인 보간하려면 PTB 관례를 유지하기 위해 `SplineSpd`를 사용하십시오. 1 nm 간격으로 스플라인 보간하면 두 관례가 동일해지므로 단위가 nm당 전력(power per nm)이 됩니다.

`S`를 전달하지 않으면 `[380 5 81]`로 설정됩니다.

광량이 낮은 경우에는 결과값으로 0을 반환하여 자연스럽게 처리하도록 시도합니다.

- `meterType == 1`: PR650 (기본값)
- `meterType == 4`: PR655
- `meterType == 5`: PR670
- `meterType == 6`: PR705

- `syncMode = 'on'`: 측정기가 지원하는 경우 적분 시간(integration time)을 디스플레이와 동기화하도록 시도합니다 (기본값).
- `syncMode = 'off'`: 측정기가 지원하더라도 동기화를 시도하지 않습니다.

### 변경 이력

- 9/3/93 dhb: `S`의 기본값 처리 추가.
- 9/14/93 jms: 전역 no hardware 스위치 추가.
- 10/1/93 dhb: 오류 시 출력 제거, `qual`을 상위 호출자에게 전달.
- 10/4/93 dhb: 품질 코드 18을 올바르게 처리.
- 1/16/94 jms: `'exist'` 검사 제거 및 전역 변수 선언.
- 2/20/94 dhb: `CMETER`에 맞게 수정.
- 8/11/94 dhb: 동기화 모드(sync mode) 오류 조건 처리.
- 9/7/94 dhb: 동기화 모드 메시지 제거.
- 11/6/96 dhb: 불필요한 `CMETER('Measure')` 추가 호출 제거.
- 6/17/98 dhb: `meterType` 분기(switch) 추가.
- 7/1/98 dhb,jmk: 분기(switch) 내 버그 수정.
- 10/4/99 dhb,mdr: `-1`(타임아웃) 반환을 무광(no light) 상태로 해석. `gHardware` 및 `gHardwareMsg` 전역 변수 제거.
- 4/4/00 dhb,jdt: PC 버전에 `S` 전달.
- 09/11/00 dhb: colortron 지원 제거. 정상 동작한 적이 없었음.
- 1/10/02 dhb,ly: OS9 버전이 `SERIAL`을 사용하도록 변경.
- 2/15/02 dhb: 호출하는 루틴 이름 변경.
- 5/21/02 dgp: 불필요한 `COMPUTER` 조건문을 제거하여 코드 정리.
- 2/26/03 dhb: PR-650 측정기 유형 정의를 1로 변경.
- 8/26/10 dhb: PR-655 분기가 PR-650 코드를 호출하던 문제를 수정하여 PR-655 코드를 호출하도록 변경.
- 3/8/11 dhb: 동기화가 작동하지 않는 디스플레이에서 속도를 높이기 위해 `syncMode` 옵션 전달.
- 12/06/12 zlb: 측정기 유형 6으로 PR-705 지원 추가.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/MeasSpd.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/MeasSpd.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/MeasSpd.m))
