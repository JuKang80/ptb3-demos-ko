# Snd

- **원문 URL**: https://psychtoolbox.org/docs/Snd
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `Snd` 문서 전체 요약·재구성 (구 사운드 드라이버 사용 중단 권고, `audioplayer()` vs `PsychPortAudio` 백엔드 전환, `PsychPortAudio`와 `pahandle` 공유 절차, 지원 하위 명령 목록, `signal`·`rate`·`sampleSize`·반환값 `err` 규격 및 사용 예시). 단, `Verbosity` 기본값과 레벨 정의, `Snd('Oldstyle')` 반환값·해제 명령, `signal` 3행 이상 또는 `[-1, 1]` 범위 초과 시 처리, 오류 코드 목록은 원문 미기재(`미확인`).

## 개요 및 사용 중단 권고

`Snd`는 Psychtoolbox의 구 사운드 드라이버입니다. **가장 단순한 용도를 제외하면 사용이 권장되지 않습니다(DEPRECATED).** (공식 경로: `Psychtoolbox/PsychBasic/Snd.m`)

```matlab
err = Snd(command, [signal], [rate], [sampleSize])
```

- 간단한 청각 피드백 톤이나 내부적으로 `Beeper()`를 거쳐 `Snd()`를 사용하는 Eyelink 캘리브레이션 루틴 정도에만 적합합니다.
- 대부분의 오디오 자극 제시 용도에서는 새 사운드 드라이버인 **`PsychPortAudio`**(`help PsychPortAudio`, `help InitializePsychSound`)를 사용해야 합니다.

## 백엔드 동작 방식 및 전환 방법

### 1. 기본 백엔드: `audioplayer()` (구방식)
- 기본적으로 MATLAB 또는 Octave의 `audioplayer()` 함수를 사용해 소리를 재생합니다.
- **장점**: `Screen()`의 GStreamer 기반 동영상 재생 기능 및 다른 실행 중인 오디오 클라이언트 애플리케이션과 원활하게 공존합니다.
- **테스트 환경**: Windows-10, macOS 13, Ubuntu 20.04-LTS 이상에서 Octave 5+, MATLAB R2022b·R2023b 환경으로 검증되었습니다.
- **단점**: 오디오 지연(latency)이 크고, 타이밍 정밀도와 타임스탬프 신뢰도가 낮으며, 제어 기능이 매우 제한적입니다. 단순 스테레오 피드백 톤 정도에만 적합합니다.
- **[역주]** 원문에 다음 표기·렌더링 오류가 있습니다: (1) `"Matlabs or Octaves"`에 소유격 아포스트로피가 빠져 있습니다(`Matlab's or Octave's`). (2) GStreamer 링크 구문이 깨져 `"[GStreamer](GStreamer)"` 형태로 그대로 노출되어 있습니다.

### 2. `PsychPortAudio` 래퍼 모드 (신방식)
- `Snd()`는 `PsychPortAudio()`를 감싸는 단순 래퍼로도 사용할 수 있습니다. 다만 고지연·저정밀도 모드로 가장 기본적인 기능만 쓰므로, 이 모드에서도 오디오 재생 타이밍 신뢰도는 매우 낮습니다.

### 3. 백엔드 강제 지정
- **구방식(`audioplayer()`) 강제**: `PsychtoolboxConfigDir()` 폴더에 빈 파일 `Snd_use_oldstyle.txt`를 생성하거나(`[PsychtoolboxConfigDir 'Snd_use_oldstyle.txt']`), `Snd('Oldstyle')` 명령을 호출합니다.
- **신방식(`PsychPortAudio()`) 강제**: `PsychtoolboxConfigDir()` 폴더에 빈 파일 `Snd_use_newstyle.txt`를 생성합니다.
- **[역주]** 원문에 표준 약어 `i.e.,` 대신 `"ie.,"` 및 `"ie."` 표기가 사용되었으며, 파일명 `Snd_use_oldstyle.txt`·`Snd_use_newstyle.txt`에서 `Snd` 부분만 자동 하이퍼링크로 분리되어 렌더링됩니다.

## `PsychPortAudio`와 오디오 장치 공유하기

`PsychPortAudio`를 사용하는 동시에 `Snd()`, `Beeper()`, 또는 Eyelink 캘리브레이션 청각 피드백(내부적으로 `Beeper()` → `Snd()` 호출)을 함께 사용하려면 다음 순서로 `pahandle`을 공유합니다.

1. `PsychPortAudio('Open', ...)` 또는 슬레이브 장치용 `PsychPortAudio('OpenSlave', ...)`로 적합한 오디오 장치를 열고 `pahandle`을 얻습니다.
2. 얻은 핸들을 `Snd('Open', pahandle);`으로 전달해 `Snd()`의 출력 장치로 연결합니다.
   - **`Beeper()` 반복 호출 및 Eyelink 피드백 시 필수**: `Snd('Open', pahandle, 1);`을 사용하세요. 세 번째 인자 `1`을 지정하면 일반 `Snd('Close')` 호출이 무효화되므로, `Beeper()`가 비프음 1회 재생 후 `Snd()`를 닫지 않아 Eyelink 등이 여러 번의 피드백 톤을 계속 낼 수 있습니다.
3. 평소처럼 `Snd('Play', ...)`, `Beeper(...)`와 정밀 오디오용 `PsychPortAudio` 호출을 함께 사용합니다.
4. 세션 종료 시 `Snd('Close', 1)`을 호출해 `Snd()`를 `pahandle`에서 강제로 분리합니다.

## 지원 하위 명령

| 하위 명령 | 설명 |
|---|---|
| `Snd('Play', signal [, rate][, sampleSize])` | 사운드 재생. 채널이 닫혀 있으면 자동으로 염 |
| `rate = Snd('DefaultRate')` | 기본 샘플레이트(Hz) 반환. 현재 구방식은 모든 플랫폼 `44100 Hz`, `PsychPortAudio` 모드에서는 기본 장치 샘플레이트. 향후 바뀔 수 있으므로 명시적 지정 또는 이 함수로 조회 권장 |
| `oldverbosity = Snd('Verbosity' [, verbosity])` | 현재 상세 출력 수준(verbosity) 조회 및 선택적으로 새 값 설정 |
| `Snd('Open')` / `Snd('Open', pahandle [, 1])` | 사운드 채널 열기(`Snd('Close')` 전까지 유지). `pahandle` 공유 시 일반 `Snd('Close')`는 `pahandle` 자체를 닫지는 않으나 `Snd()`의 사용을 해제함. 세 번째 인자 `1`을 주면 일반 `Snd('Close')`를 무시하고 공유 유지 |
| `Snd('Close')` / `Snd('Close', 1)` | 재생 중인 모든 소리를 즉시 중지하고 채널 닫기(`Snd('Open', pahandle, 1)` 상태에서는 무시). `Snd('Close', 1)`은 항상 실제로 채널을 닫음 |
| `Snd('Wait')` | 현재 재생 중인 소리가 끝날 때까지 대기 |
| `isPlaying = Snd('IsPlaying')` | 소리가 재생 중이면 `true`, 아니면 `false (0)` 반환 |
| `Snd('Quiet')` | 현재 재생 중인 소리를 중지하고 대기열을 비우되 채널은 열린 상태로 유지 |
| `Snd('Oldstyle')` | 구방식 `audioplayer()` 경로 사용 요청 |

- **[역주]** 원문 HTML에서 `Audio device sharing for interop with PsychPortAudio`와 `Supported subfunctions` 두 섹션이 문서 제목(`<h2>Snd</h2>`)보다 상위 태그인 `<h1>`으로 렌더링되어 있습니다.

## 입력 인자·반환값 및 예시

- **`signal`**: 샘플 숫자로 이루어진 배열. 값은 `-1`에서 `1` 사이를 권장합니다(절댓값이 작을수록 작은 소리로 재생). **1행**이면 모노(양쪽 스피커 동일 출력), **2행**이면 스테레오로 재생됩니다.
- **`rate`**: 샘플 재생 속도(Hz). 항상 명시할 것을 권장하며, 생략 시 모든 플랫폼에서 가장 흔한 하드웨어 샘플레이트인 **`44100 Hz`**(`Snd('DefaultRate')` 반환값)가 기본값입니다.
  - **[역주]** 원문 상단의 `Snd('DefaultRate')` 설명에서는 `PsychPortAudio` 사용 시 기본 장치 샘플레이트를 반환한다고 서술했으나, 아래 `rate` 설명 두 곳에서는 모든 플랫폼의 기본값이 `44100 Hz`이며 `Snd('DefaultRate')`가 그 값을 반환한다고 단정적으로 중복 서술해 두 설명이 일부 상충합니다.
- **`sampleSize` (선택)**: 하위 호환성용 인자로 허용값은 `8` 또는 `16`입니다. `audioplayer()` 구현을 선택한 경우에만 전달되며 하드웨어가 지원할 때 적용될 수 있습니다. 그 외에는 유효성만 검사한 뒤 무시됩니다.
  - **[역주]** 원문 하단 단락 제목은 소문자 `"samplesize"`로 표기되어 시그니처의 카멜케이스 `"sampleSize"`와 불일치합니다.
- **반환값 `err`**: 대부분 명령에서 성공 시 `0`, 실패 시 `0`이 아닌 오류 번호를 반환합니다.

```matlab
Snd('Play', sin(0:10000)); % 원문 주석: play 22 KHz/(2*pi)=3.5 kHz tone
Snd('Play', [sin(1:20000) zeros(1,10000); zeros(1,10000) sin(1:20000)]); % 스테레오
Snd('Wait');  % 현재 채널의 모든 사운드 종료 대기
Snd('Quiet'); % 사운드 중지 및 대기열 비우기
```

- **[역주]** 원문 첫 번째 예시 주석은 `"22 KHz/(2*pi)=3.5 kHz tone"`이라고 적고 있으나, 본문이 명시한 기본 샘플레이트 `44100 Hz` 기준으로는 약 `7.0 kHz` 톤이 되므로 구 기본 샘플레이트(약 22 kHz) 시절 주석이 남아 있는 것으로 보입니다. 또한 단위 표기에서 `"KHz"`(대문자 `K`, 자동 링크 생성)와 `"kHz"`가 혼용되었습니다.

## 원문 미확인 사항

- `Snd('Verbosity')`의 기본값 및 레벨별 숫자 범위·의미: `미확인`
- `Snd('Oldstyle')`의 반환값 및 세션 중 `PsychPortAudio` 모드로 되돌리는 명령 유무: `미확인`
- `signal`이 3행 이상이거나 `[-1, 1]` 범위를 초과할 때의 클리핑·오류 처리: `미확인`
- 실패 시 반환되는 0이 아닌 오류 번호(`err`)의 구체적 코드 체계: `미확인`

## 관련 함수

- `PsychPortAudio`, `Beeper`, `audioplayer`, `PLAY`, `MakeBeep`, `READSND`, `WRITESND`
