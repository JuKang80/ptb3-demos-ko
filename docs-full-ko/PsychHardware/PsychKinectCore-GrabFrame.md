# PsychKinectCore('GrabFrame') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychKinectCore-GrabFrame
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychKinectCore('GrabFrame') — 새 캡처 프레임 폴링·대기](../../docs/PsychHardware/PsychKinectCore-GrabFrame.md)

---

##### Psychtoolbox > PsychKinectCore.{mex*} 하위 함수

```matlab
[result, cts, age] = PsychKinect('GrabFrame', kinectPtr [, waitMode=1][, mostrecent=0]);
```

새로 캡처된 프레임이 도착했는지 폴링(poll)하거나 대기하며, 오래된 프레임을 해제합니다.

이 함수는 장치 `kinectPtr`에 사용 가능한 프레임이 있는지 확인합니다. `waitMode`가 `1`이면 호출 시점에 새 프레임이 없을 경우 데이터가 들어올 때까지 대기(블로킹)합니다. 그렇지 않으면 비블로킹(non-blocking) 방식으로 폴링만 수행합니다.
`mostrecent`가 `1`이면 가장 최신 프레임을 반환하고 오래된 프레임은 폐기합니다. 이는 저지연 실시간 캡처를 위한 기능입니다.

- `result`는 상태를 반환합니다: `0` = 반환된 프레임 없음, `1` = 프레임 반환됨, `2` = 오류.
- `cts`는 프레임이 캡처된 시점의 캡처 타임스탬프(capture time stamp)를 반환합니다.
- `age`는 프레임의 경과 수(age), 즉 버퍼 큐에 대기 중인 프레임 수를 반환합니다.

### 참고 (See also)
