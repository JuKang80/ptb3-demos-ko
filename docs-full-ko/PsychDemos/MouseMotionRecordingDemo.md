# MouseMotionRecordingDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MouseMotionRecordingDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MouseMotionRecordingDemo — KbQueue 기반 마우스 원시 움직임 기록 데모](../../docs/PsychDemos/MouseMotionRecordingDemo.md)

---

##### > Psychtoolbox > PsychDemos

`MouseMotionRecordingDemo` — `KbQueues`를 통해 마우스 움직임을 기록합니다.

이 데모는 Linux와 Windows에서 마우스/터치패드의 움직임 데이터를 기록하는 매우 기본적인 방법을 보여 줍니다.

키보드의 아무 키나 누르면 데모가 종료됩니다.

이 데모는 원시 움직임(raw motion), 즉 반드시 화면 픽셀 단위가 아닌 장치 및 운영체제 고유 거리 단위의 장치 자체 움직임 기록을 요청합니다. 움직임에는 포인터 가속(pointer acceleration)이나 탄도 보정(ballistics)이 적용되지 않아야 합니다. 비교를 위해 커서 위치, 적분된 원시 위치(integrated raw position), 그리고 보고된 원시 이동 변화량(raw movement deltas)을 함께 출력합니다. 일부 운영체제 및 장치 조합에서는 마우스 휠(mouse wheel) 움직임도 출력합니다.

특정 마우스 장치에 대해서는 보고되는 위치를 직접 보정/매핑해야 할 수 있다는 점에 유의하십시오(예: 400 DPI 마우스는 1000 DPI 마우스와 다른 단위로 보고할 수 있습니다).

이 기능은 Apple macOS에서는 지원되지 않습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MouseMotionRecordingDemo.m`
