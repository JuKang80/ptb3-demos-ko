# SoundTrigger — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SoundTrigger
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SoundTrigger — 구형 PsychSound 비동기 녹음·캡처 데모](../../docs/PsychDemos/SoundTrigger.md)

---

##### > Psychtoolbox > PsychObsolete

새로운 `PsychSound()` 함수의 소리 녹음/캡처 기능에 대한 기본 테스트 및 데모입니다.

매개변수: `duration` = 소리 캡처 버퍼(sound capture buffer)의 녹음 용량(초 단위). 소리 녹음이 시작되면 `PsychSound`는 녹음이 다시 중단될 때까지 `'duration'`초의 저장 용량을 가진 내부 링 버퍼(ring-buffer)에 연속적으로 녹음을 수행합니다. 소리 녹음은 MATLAB/Psychtoolbox의 실행과 독립된 자동 백그라운드 프로세스로 비동기(asynchronously) 실행됩니다. 따라서 `PsychSound`가 백그라운드에서 녹음하는 동안에도 MATLAB 스크립트의 실행(소리 출력, 응답 수집, 시각 출력 등)을 계속 이어갈 수 있습니다. 녹음 도중이거나 녹음이 끝난 뒤 언제든지 버퍼에 새로 녹음된 사운드 데이터 양을 조회하고, 이 데이터를 버퍼에서 MATLAB 행렬로 가져올 수 있습니다. 다만 버퍼 용량이 가득 차면 새 데이터를 저장하기 위해 오래된 사운드 데이터를 폐기하므로, 가장 최근에 녹음된 마지막 `'duration'`초 분량만 유지된다는 점에 유의하십시오.

### 이에 따라 두 가지 선택지가 있습니다:

a) 캡처 시작(Start)부터 종료(Stop)까지 전체 녹음 기간을 저장할 수 있을 만큼 충분히 큰 버퍼를 요청하고, 녹음이 끝난 뒤 녹음된 데이터를 MATLAB 행렬로 읽어 들입니다. 이 방식은 구현이 가장 쉽지만(`Start -> Stop -> Fetch`의 깔끔한 선형 제어 흐름), 최대 녹음 시간을 미리 알고 있어야 하며 상당한 양의 메모리를 사용할 수 있습니다.

b) 시행 루프(trial loop) 1회 반복 기간 이상의 사운드 데이터를 담을 수 있는 크기의 버퍼를 요청합니다. 각 반복마다 폴링(poll)하여 녹음 데이터의 일부를 MATLAB 행렬로 가져옵니다. 프로그래밍은 다소 복잡하지만 메모리 소비가 적습니다.

b) 방식을 사용하면 `while(1) Waitabit; Poll&Fetch bit of sound data from PsychSound into Matrix; Append content of matrix to a file; end;` 형태로 파일에 무한히 캡처하는 오디오 레코더도 손쉽게 구현할 수 있습니다.

또한 음성 트리거(voice triggers), 녹음된 소리를 사운드 출력으로 되돌리는 피드백 등 실시간 소리 캡처·조작·분석 작업도 수행할 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychObsolete/SoundTrigger.m`
