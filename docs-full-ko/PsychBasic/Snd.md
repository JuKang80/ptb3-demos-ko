# Snd — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Snd
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Snd — 간단한 소리 재생 (구 사운드 드라이버, 비권장)](../../docs/PsychBasic/Snd.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
err = Snd(command,[signal],[rate],[sampleSize])
```

Psychtoolbox의 구 사운드 드라이버입니다. 가장 단순한 용도를 제외한 모든 목적에서 이 드라이버의 사용은 권장되지 않습니다(DEPRECATED). 간단한 피드백 톤을 재생하거나 Eyelink의 캘리브레이션 루틴에서 간접적으로 사용하는 용도로만 유용합니다. `PsychPortAudio()`와 동시에 사용할 때는 기본적으로 잘 섞여 동작하지 않습니다. `PsychPortAudio()`와 함께 동작하도록 만드는 방법은 아래를 참고합니다.

대부분의 용도에 권장되는 새로운 사운드 드라이버를 소개받으려면 `PsychPortAudio` 도움말(`"help PsychPortAudio"` 및 `"help InitializePsychSound"`)을 참고합니다.

기본적으로 `Snd()`는 소리 재생을 위해 MATLAB 또는 Octave의 `audioplayer()` 함수를 사용합니다. 이 방식은 `Screen()`의 GStreamer 기반 동영상 재생 기능이나 실행 중인 다른 오디오 클라이언트 애플리케이션과 원활하게 상호 운용됩니다. 이는 Windows 10, macOS 13, Ubuntu 20.04-LTS 이상 환경의 Octave 5+ 및 MATLAB R2022b, R2023b에서 테스트되었습니다. 단점은 `audioplayer()`가 높은 오디오 지연 시간(latency), 낮은 오디오 타이밍 정밀도, 신뢰할 수 없고 부정확한 오디오 타임스탬프로 동작하며, 오디오 제어 기능도 매우 제한적이라는 점입니다. 간단한 스테레오 소리 재생(예: 몇 가지 청각 피드백 톤) 정도에만 대체로 충분하며, 그 이상의 용도에는 적합하지 않습니다.

`Snd()`는 `PsychPortAudio`와 함께 사용할 수도 있지만, `PsychPortAudio()` 드라이버를 감싼 매우 단순하고 원시적인 래퍼(wrapper)로만 동작합니다. "어느 정도 괜찮은" 소리 재생을 위해 `PsychPortAudio`의 가장 기본적인 기능만 사용합니다. 이때 드라이버는 고지연(high latency), 저정밀 타이밍 모드로 사용되므로 `Snd()`의 오디오 재생 타이밍은 매우 불안정할 가능성이 높습니다.

또는 `PsychtoolboxConfigDir()` 폴더 안에 `'Snd_use_oldstyle.txt'`라는 이름의 빈 파일(즉, `[PsychtoolboxConfigDir 'Snd_use_oldstyle.txt']`)을 생성하면 `audioplayer()`를 사용하는 구버전(old-style) 구현의 `Snd()`를 강제로 사용할 수 있습니다. `Snd('Oldstyle')` 명령 역시 이 구버전 `audioplayer()` 경로의 사용을 요청합니다.

위와 동일한 방식으로 `'Snd_use_newstyle.txt'`라는 이름의 파일을 생성하면 `PsychPortAudio()` 사용을 강제합니다.

### PsychPortAudio와의 상호 운용을 위한 오디오 장치 공유 (Audio device sharing for interop with PsychPortAudio)

`PsychPortAudio`와 `Snd()`를 동시에 사용하거나, `Snd()`를 간접적으로 사용하는 함수(예: 간단한 비프음을 내는 `Beeper()`, 또는 내부적으로 `Beeper()`를 통해 `Snd()`를 사용하는 Eyelink의 추적기 설정 및 재캘리브레이션 청각 피드백)를 함께 사용하려면 다음 절차를 시도합니다.

1. 적절한 `PsychPortAudio` 오디오 장치(경우에 따라 슬레이브 오디오 장치 포함)를 열고 해당 핸들 `pahandle`을 얻습니다. 예를 들어 `pahandle = PsychPortAudio('Open', ...);` 또는 슬레이브 장치의 경우 `PsychPortAudio('OpenSlave', ...)`를 호출합니다.
2. 이제 `Snd()`를 열면서 이 장치 핸들을 `Snd()` 출력 장치로 전달합니다.

   ```matlab
   Snd('Open', pahandle);
   ```

   `Beeper()`를 반복적으로 호출하거나, 내부적으로 `Beeper()`를 반복 호출하는 Eyelink의 청각 피드백을 사용하려는 경우에는 `Snd('Open', pahandle, 1);`으로 공유 `pahandle`을 열어야 합니다. 이렇게 하면 `Snd('Close')`가 아무런 효과를 내지 않게 되어 `Beeper()`가 비프음 한 번 후에 `Snd()` 드라이버를 닫아 버리지 않으며, Eyelink도 단 한 번이 아니라 여러 번의 청각 피드백 톤을 출력할 수 있습니다.
3. 평소와 같이 `Snd('Play', ...)` 또는 `Beeper(...)` 등을 진행합니다. `Snd()`는 재생을 위해 `pahandle` 오디오 장치를 사용하며, `pahandle`은 정밀하게 제어되는 소리를 위해 `PsychPortAudio` 호출에서도 직접 사용할 수 있습니다.
4. 세션이 끝나면 `Snd('Close', 1)`을 호출하여 `Snd()`를 `pahandle`에서 강제로 분리할 수 있습니다.

### 지원하는 하위 함수 (Supported subfunctions)

`Snd('Play', signal [, rate][, sampleSize])`는 소리를 재생합니다.

`rate = Snd('DefaultRate')`는 기본 샘플링 레이트(Hz)를 반환합니다. 현재 구버전 사운드 구현에서는 모든 플랫폼에서 `44100` Hz이며, `PsychPortAudio`를 사용하는 경우에는 기본 장치의 샘플링 레이트를 반환합니다. 이 기본값은 향후 변경될 수 있으므로, 직접 `rate`를 지정하거나 이 함수를 사용해 기본 샘플링 레이트를 가져오는 것이 좋습니다.

`Snd('Play')`와 함께 사용하는 선택적 `'sampleSize'` 인자는 하위 호환성을 위해서만 유지되며, `audioplayer()` 구현을 선택해 사용하지 않는 한 아무런 의미가 없습니다. 그 외의 경우에는 값의 유효성만 검사된 뒤 무시됩니다. 허용되는 값은 `8` 또는 `16`입니다.

`oldverbosity = Snd('Verbosity' [, verbosity]);`
- 현재 상세 출력(verbosity) 수준을 조회하고, 선택적으로 새 `'verbosity'` 수준을 설정합니다.

`Snd('Open')`은 채널을 열며, `Snd('Close')`를 호출할 때까지 열린 상태를 유지합니다. `Snd('Play', ...)`는 채널이 아직 열려 있지 않으면 자동으로 채널을 엽니다. 최적의 상호 운용을 위해 `Snd('Open', pahandle);`를 사용하여 기존 `PsychPortAudio` 장치 핸들 `'pahandle'`을 `Snd()`와 공유할 수 있습니다. 이렇게 공유된 `'pahandle'`에 대해 `Snd('Close')`를 호출해도 핸들 자체는 닫히지 않지만, `Snd()`에서 해당 핸들을 추가로 사용하는 것은 종료됩니다. `Snd('Open', pahandle, 1);`을 호출한 경우에는 `Snd('Close')`가 아무런 효과도 내지 않으므로, `pahandle`이 계속 열려 있을 뿐만 아니라 `Snd()`에서도 계속 공유되어 열린 상태로 유지됩니다.

`Snd('Close')`는 이전에 `Snd('Open', pahandle, 1);`을 통해 `PsychPortAudio`와 공유된 `pahandle`을 지정한 경우가 아니라면 모든 소리를 즉시 중지하고 채널을 닫습니다. `Snd('Close', 1)`을 호출하면 항상 실제로 채널을 닫습니다.

`Snd('Wait')`는 소리 재생이 끝날 때까지 대기합니다.

`isPlaying = Snd('IsPlaying')`은 현재 재생 중인 소리가 있으면 참(true), 그렇지 않으면 거짓(`0`)을 반환합니다.

`Snd('Quiet')`는 현재 재생 중인 소리를 중지하지만 채널은 열린 상태로 유지합니다.

`"signal"`은 샘플들로 이루어진 수치형 배열이어야 합니다.

`"signal"` 데이터는 `-1`과 `1` 사이의 값이어야 합니다(절댓값이 작을수록 더 작은 소리로 재생됩니다). `"signal"` 배열이 1행이면 양쪽 스피커를 통해 모노(monaural)로 재생됩니다. 2행이면 스테레오(stereo)로 재생됩니다.

`"rate"`는 `"signal"`의 샘플들을 재생할 속도(Hz 단위)입니다. 항상 `"rate"` 매개변수를 지정하는 것을 권장합니다. 지정하지 않으면 샘플 `"rate"`는 모든 플랫폼에서 가장 일반적인 하드웨어 샘플 레이트인 `44100` Hz를 기본값으로 사용합니다. 이 값은 `Snd('DefaultRate')`로 반환됩니다. 다른 값도 지정할 수 있습니다.

`"samplesize"`: `Snd`는 `sampleSize` 인자를 받아 `audioplayer()` 명령에 전달합니다. `audioplayer`(따라서 `Snd`도 마찬가지)는 지정된 `sampleSize` 값(`8` 또는 `16`)이 컴퓨터 하드웨어에서 지원되는 경우에만 이를 따를 수 있습니다.

```matlab
Snd('Play',sin(0:10000)); % play 22 KHz/(2*pi)=3.5 kHz tone
Snd('Play',[sin(1:20000) zeros(1,10000);zeros(1,10000) sin(1:20000)]); % stereo
Snd('Wait');              % wait until end of all sounds currently in channel
Snd('Quiet');             % stop the sound and flush the queue
```

대부분의 명령에서 성공 시 반환값은 `0`이며, `Snd`가 실패하면 `0`이 아닌 오류 번호를 반환합니다.

참고(NOTE): 항상 `"rate"` 매개변수를 지정하는 것을 권장합니다. 지정하지 않으면 샘플 레이트는 모든 플랫폼에서 가장 일반적인 하드웨어 샘플 레이트인 `44100` Hz를 기본값으로 사용합니다. 이 값은 `Snd('DefaultRate')`로 반환됩니다.

---

### 관련 항목 (See also)

`PsychPortAudio`, `Beeper`, `audioplayer`, `PLAY`, `MakeBeep`, `READSND`, `WRITESND`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/Snd.m`
