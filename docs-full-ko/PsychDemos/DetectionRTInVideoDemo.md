# DetectionRTInVideoDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/DetectionRTInVideoDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [DetectionRTInVideoDemo — 동영상 사건 탐지 반응 시간 데모](../../docs/PsychDemos/DetectionRTInVideoDemo.md)

---

##### > Psychtoolbox > PsychDemos > MovieDemos

```matlab
DetectionRTInVideoDemo(moviename, timeOfEvent, trials)
```

동영상 파일에서 시간 고정된 특정 사건(time-locked event)의 탐지에 대한 반응 시간(reaction time)을 수집하는 방법의 데모 구현입니다.

### 매개변수 (Parameters)

- `moviename`: 사용할 동영상 파일 이름입니다. 제공하지 않으면 PTB에 포함된 단순한 `DualDiscs` 충돌 동영상이 사용됩니다.
- `timeOfEvent`: 피험자가 탐지해야 하는 시간 고정 사건이 발생하는 시각(초 단위)입니다. 기본값은 `DualDiscs` 충돌 접촉 시각입니다.
- `trials`: 실행할 시행(trial) 횟수입니다. 기본값은 `10`회 또는 `ESC` 키를 누를 때까지입니다.

데모의 작동 방식은 소스 코드를 읽어 보십시오(주석이 잘 작성되어 있습니다).
이 데모는 (영상과 동기화하여 재생해야 하는) 소리가 포함된 동영상이나, 메모리에 다 들어가지 않거나 메모리에 모두 불러오고 싶지 않은 긴 동영상을 다룰 때 최적의 방식을 시연합니다.

이 데모는 자동 동기화된 오디오-비디오 재생을 사용합니다. 중앙 `while` 루프가 표시할 새 프레임의 도착 여부를 확인하고, 표시할 시각이 되면 프레임을 화면에 표시합니다. 또한 피험자의 키 입력 반응을 기록하고 모든 장부 관리(bookkeeping)와 정상 여부 검사(sanity checking)를 수행합니다.

대안적인 접근 방식은 동영상 전체를 텍스처로 미리 불러오는(preload) 것입니다. 시행 시작 전에 동영상 전체를 PTB 텍스처로 읽어 들인 뒤, `MovieDemo`처럼 텍스처를 빠르게 연속 표시합니다. 이 방식의 장점은 표시 타이밍과 표시 순서에 대한 정확한 제어입니다. 원하는 어떤 순서로든, (하드웨어가 감당하는 범위에서) 원하는 어떤 속도로든 프레임을 표시할 수 있습니다. 단점은 동영상 전체를 불러오는 데 드는 더 긴 시행 준비 시간, 더 높은 메모리 소비(현재 프레임 하나만 유지하는 대신 전체 n개 프레임을 메모리에 유지), 그리고 영상과 동기화하여 소리를 재생할 수 없다는 점입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/MovieDemos/DetectionRTInVideoDemo.m`
