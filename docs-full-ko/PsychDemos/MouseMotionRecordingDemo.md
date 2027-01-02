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

이 데모는 Linux와 Windows 환경에서 마우스/터치패드 움직임 데이터를 아주 기본적인 방식으로 기록하는 방법을 보여 줍니다.

키보드의 아무 키나 누르면 데모가 종료됩니다.

이 데모는 화면 픽셀 단위가 아니라 장치 자체의 원시 움직임(raw motion), 즉 장치와 운영체제 고유의 거리 단위로 기록을 요청합니다. 이 움직임에는 포인터 가속(pointer acceleration / ballistics)이 적용되지 않아야 합니다. 비교를 위해 커서 위치(cursor position), 적분된 원시 위치(integrated raw position), 보고된 원시 이동 변위(raw movement deltas)를 출력합니다. 일부 OS+장치 조합에서는 마우스 휠 움직임도 함께 출력합니다.

특정 마우스 장치마다 보고되는 위치를 직접 보정(calibrate)하거나 매핑해야 할 수 있습니다. 예를 들어 400 DPI 마우스는 1000 DPI 마우스와 다른 단위로 보고할 수 있습니다.

이 기능은 Apple macOS에서는 지원되지 않습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MouseMotionRecordingDemo.m`
