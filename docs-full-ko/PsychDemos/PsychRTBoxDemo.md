# PsychRTBoxDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychRTBoxDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychRTBoxDemo — RTBox 반응시간 버튼 상자 기본 데모](../../docs/PsychDemos/PsychRTBoxDemo.md)

---

##### > Psychtoolbox > PsychDemos

RTBox 반응 시간 상자(reaction time box)의 기본 사용법과 기능을 시연합니다.

### 사용법 (Usage)

```matlab
PsychRTBoxDemo
```

이 데모는 피험자로부터 높은 시간 정밀도로 응답을 수집하기 위한 응답 버튼 상자인 `"USTC - RTBox"` 반응 시간 상자를 제어하고 사용하는 데 `PsychRTBox` 함수를 활용하는 기본 방법을 보여 줍니다.

호환되는 상자가 컴퓨터의 USB 포트 중 하나에 연결되어 있어야 하며, FTDI Serial-Over-USB 드라이버가 시스템에 올바르게 설치되고 구성되어 있어야 합니다. 그렇지 않으면 데모가 시작되지 않고 실패합니다.

시작을 돕기 위해 가장 기본적인 매개변수 설정으로 상자의 가장 기초적인 동작만 시연합니다. 더 고급 기능에 대한 상세한 소개는 다른 데모에서 제공합니다.

먼저 데모는 기본적인 실시간 버튼 조회(live button queries)를 테스트하고 보여 줍니다.

그다음 4회 시행으로 구성된 모의 반응 시간 실험(fake reaction time experiment)을 실행합니다. 비프음(beep sound)에 반응해 가능한 한 빠르게 상자의 버튼을 눌러야 하며 반응 시간이 측정됩니다. 버튼 이벤트의 타임스탬프를 가져오는 사후(post-hoc) 방식이 시연됩니다. 이 방식은 빠르고 정확하지만 세션이 끝난 뒤에야 결과를 제공하므로 일부 사용자에게는 프로그래밍이 다소 어색하게 느껴질 수 있습니다.

이어서 동일한 반응 시간 실험을 다시 실행하며, 이번에는 실험 세션 도중 각 시행 안에서 버튼 타임스탬프를 실시간("live")으로 가져오는 다른 방식을 구현합니다. 이 방식 역시 정확하지만 각 시행마다 약 0.5초가 걸리는 보정 절차(calibration procedure)를 포함하므로 각 시행의 진행이 약간 느려집니다.

모든 명령과 추가 명령에 대한 자세한 설명은 `PsychRTBox` 드라이버의 온라인 도움말(`help PsychRTBox`)을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/PsychRTBoxDemo.m`
