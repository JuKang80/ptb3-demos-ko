# LinuxX11ExampleXorgConfs — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/LinuxX11ExampleXorgConfs
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [LinuxX11ExampleXorgConfs — Linux X11 설정 예시 폴더](../../docs/PsychHardware/LinuxX11ExampleXorgConfs.md)

---

##### > Psychtoolbox > PsychHardware > LinuxX11ExampleXorgConfs

`Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs`

이 폴더에는 Linux의 X11 "X-Display" 그래픽 시스템에서 사용할 수 있는 다양한 `xorg.conf` 예시 파일이 들어 있습니다.

이 설정 파일들은 다중 디스플레이 자극 제시를 위해 하나 이상의 그래픽 카드를 하나 이상의 x-screen(즉, Psychtoolbox Screen)으로 묶거나, 데스크톱 GUI와 Octave 또는 MATLAB을 표시하는 별도의 "조작자 디스플레이(operator display)"와 Psychtoolbox 및 하나 이상의 온스크린 윈도우(onscreen window)로 시각 자극을 제시하는 별도의 "자극 디스플레이(stimulation display)"를 분리해 구성하는 등 다양한 multi-GPU 또는 multi-screen 구성을 설정합니다.

이 예시 파일들은 모두 단일 디스플레이, 듀얼 디스플레이, 트리플 디스플레이, 쿼드 디스플레이 환경의 다양한 NVidia 및 AMD 단일/듀얼 그래픽 카드 구성에서 성공적으로 테스트되었으므로 모두 정상 동작하는 것으로 확인되었습니다.

다만 사용 중인 특정 디스플레이 환경에 맞게 일부 예시를 수정해야 하므로, 이 파일들은 참고용으로만 제공됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/Contents.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/Contents.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs/Contents.m))
