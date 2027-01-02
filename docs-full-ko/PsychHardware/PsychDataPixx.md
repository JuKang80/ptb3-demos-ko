# PsychDataPixx — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychDataPixx
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychDataPixx — VPixx DataPixx 고수준 제어 드라이버](../../docs/PsychHardware/PsychDataPixx.md)

---

##### > Psychtoolbox > PsychHardware > DatapixxToolbox > DatapixxBasic

`PsychDataPixx` — VPixx DataPixx 장치를 위한 고수준 제어 드라이버입니다.

이 드라이버는 VPixx Technologies의 DataPixx 장치와 상호작용하기 위한 공통 고수준 기능을 제공합니다. 기본적인 장치 동작과 시각 자극 제시 시각(stimulus onset) 타임스탬핑을 위한 고수준 함수를 제공하며, `PsychImaging()` 명령과 `Screen()` 이미지 처리 파이프라인이 DataPixx의 고정밀 비디오 디스플레이 모드와 입체(stereo) 디스플레이 모드를 올바르게 설정하는 데 필요한 기능도 제공합니다.

이 드라이버는 저수준 MEX 파일인 `Datapixx()` 드라이버가 존재해야 동작합니다. 해당 MEX 파일이 없거나 정상적으로 동작하지 않으면 오류가 발생합니다.

일반적으로는 DataPixx 장치가 연결된 상태에서 이 드라이버를 사용하지만, 기본적인 코드 개발 및 테스트를 위해 `PsychDataPixx('SetDummyMode', 1);`을 호출하면 DataPixx 장치를 연결하지 않고도 실행할 수 있습니다.

DataPixx에서 시각 자극 디스플레이를 제어하는 방법은 `PsychImaging` 도움말의 관련 항목을 참고하십시오. 해당 명령이 시각 설정의 세부 사항 대부분을 자동으로 처리합니다.

## 명령어 및 문법 (Commands and their syntax)

```matlab
oldmode = PsychDataPixx('SetDummyMode' [, mode]);
```

- `mode`를 `1`로 설정하면 드라이버를 더미(dummy) 모드로 전환합니다. 더미 모드에서는 DataPixx 장치가 연결되어 있지 않아도 코드 대부분이 동작하므로, 실제 장치에 접근할 수 없는 환경에서 기본적인 코드 디버깅을 할 때 유용합니다. 시뮬레이션 장치는 초기 코드 개발에 충분한 수준의 대체로 의미 있는 값을 반환합니다.

`mode`를 `0`으로 설정하면 일반 동작 모드가 활성화됩니다. 올바른 동작을 위해 이 명령은 다른 모든 명령보다 먼저 호출해야 합니다.

---

```matlab
PsychDataPixx('Open');
```

- 기본 설정으로 장치와의 연결을 엽니다. 장치가 이미 열려 있는 경우에는 거의 아무 작업도 수행하지 않으며, 그렇지 않으면 연결을 엽니다.

나머지 다른 모든 명령을 사용하기 전에 이 함수를 먼저 호출해야 합니다.

---

```matlab
PsychDataPixx('Close');
```

- 장치와의 연결을 닫습니다. 여러 개의 가상 연결을 동시에 열어 둘 수 있습니다. 이 함수 호출이 마지막 남은 가상 연결을 닫는 경우, 장치와의 실제 물리적 연결이 닫히고 드라이버가 초기화됩니다.

`PsychImaging()`을 통해 DataPixx 그래픽 모드를 사용한 경우, 해당 온스크린 창(onscreen window)이 닫힐 때 그 연결도 자동으로 닫힙니다. 간단한 규칙으로, 이전에 `'Open'` 함수를 직접 호출한 경우에만 `'Close'` 함수를 호출하면 됩니다.

이 명령은 스크립트의 맨 마지막 명령으로 호출하십시오. `'Close'`를 호출한 뒤에는 이후의 모든 `PsychDataPixx()` 명령이 유효하지 않게 됩니다.

---

```matlab
status = PsychDataPixx('GetStatus' [,newstatus]);
```

- 드라이버 내부 상태 전체가 담긴 구조체 `status`를 가져옵니다. 선택적으로 새 상태 `newstatus`를 드라이버에 지정할 수도 있습니다. 자신이 무엇을 하고 있는지 *정확히* 알고 있는 경우에만 새 상태를 지정하십시오.

---

```matlab
oldmode = PsychDataPixx('LogOnsetTimestamps', mode);
```

- 현재 타임스탬프 수집 모드를 선택적 반환 인자 `oldmode`로 반환하고, `mode` 인자에 따라 새 모드를 설정합니다. `mode`에는 다음 값 중 하나를 지정할 수 있습니다.
  - `0`: 모든 타임스탬프 수집 및 기록을 비활성화합니다.
  - `1`: 이 함수 호출 직후 실행되는 다음 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령에 대해 시각 자극 제시 시각 타임스탬프를 한 번만 기록한 뒤 기록을 중단합니다. 일회성(one-shot) 타임스탬프 기능입니다.
  - `2`: 이 함수를 `mode` `1` 또는 `0`으로 다시 호출할 때까지 모든 `Screen('Flip')` 및 `Screen('AsyncFlipBegin')` 시각 자극 제시 시각 타임스탬프를 계속 기록합니다.

타임스탬핑은 수집 및 기록에 약간의 연산 오버헤드(일반적으로 `'Flip'` 명령당 최대 2~3 ms의 추가 시간)가 발생하므로 기본값은 비활성화(`mode == 0`)되어 있습니다.

드라이버는 모든 타임스탬프를 버퍼에 기록하며, 아래의 타임스탬프 관련 명령으로 이 버퍼를 읽어 들일 수 있습니다.

---

```matlab
[boxTime, getsecsTime, flipCount, currentFlipcount] = PsychDataPixx('GetLastOnsetTimestamp');
```

- 가장 최근에 기록된 `'Flip'`과 관련된 시각 자극 제시 시각 타임스탬프를 가져옵니다. 이 호출은 `'Flip'` 명령이 완료된 이후(즉, `Screen('Flip')`, `Screen('AsyncFlipCheckEnd')`, 또는 `Screen('AsyncFlipEnd')` 호출이 성공적으로 끝난 이후)에만, 그리고 위의 `'LogOnsetTimestamps'` 모드를 0이 아닌 값으로 설정해 타임스탬프 기록을 활성화한 경우에만 유효한 값을 반환합니다. 항상 가장 최근에 수집된 타임스탬프를 반환합니다.
- `boxTime`: DataPixx 내부 클럭으로 측정한 자극 제시 시각(초 단위).
- `getsecsTime`: Psychtoolbox `GetSecs()` 클럭으로 측정한 자극 제시 시각(초 단위).
- `flipCount`: 반환된 타임스탬프가 가리키는 `Screen` Flip 명령의 "일련번호(serial number)".
- `currentFlipcount`: 가장 최근 `Screen` Flip 명령의 "일련번호".

`PsychDataPixx('GetPreciseTime')`을 자주 호출하여 두 클럭을 재동기화하지 않으면 `getsecsTime` 계산 결과가 부정확해집니다. `GetSecs()` 형식의 타임스탬프를 더 정확하게 얻으려면, 세션 종료 시 `PsychDataPixx('GetTimestampLog', 1)` 함수를 호출해 기록된 모든 타임스탬프를 가져오고 고정밀 타임스탬프 재매핑(remapping)을 적용하는 방법을 권장합니다.

---

```matlab
[getsecs, boxsecs, confidence] = PsychDataPixx('GetPreciseTime');
```

- DataPixx 클럭과 `GetSecs` 클럭을 모두 조회하여, 어느 `GetSecs` 시각(`getsecs`)이 어느 DataPixx 시각(`boxsecs`)에 대응하는지와 이 대응 관계의 신뢰도(`confidence`)를 계산합니다. `confidence`는 두 타임스탬프 사이의 오차 범위(margin of error)입니다.
- 이 함수는 두 클럭을 암묵적으로 동기화하여 `PsychDataPixx('GetLastOnsetTimestamp')` 호출 시 반환되는 `getsecsTime`의 정밀도를 높입니다. 장치를 열 때 자동으로 한 번 호출됩니다.

---

```matlab
log = PsychDataPixx('GetTimestampLog' [, remapPrecise = 0]);
```

- 수집된 모든 시각 자극 제시 시각 타임스탬프의 전체 로그를 `log` 변수로 가져옵니다. `log`는 `n`개의 타임스탬프에 대한 `3×n` 행렬이며, 각 열이 하나의 자극 제시(즉, 기록된 `Screen('Flip')` 등의 한 번의 호출)를 나타냅니다.
  - `log(1,i)`: DataPixx 내부 클럭으로 측정한 `i`번째 타임스탬프.
  - `log(2,i)`: Psychtoolbox `GetSecs` 클럭으로 측정한 `i`번째 타임스탬프.
  - `log(3,i)`: `i`번째 샘플의 Flip 일련번호.

선택적 매개변수 `remapPrecise`를 `1`로 설정하면 비용이 큰 보정 절차를 수행해 반환 행렬의 2행에 매우 정밀한 `GetSecs()` 타임스탬프를 계산합니다. 그렇지 않으면 비용은 적지만 정밀도가 낮은 재매핑을 수행합니다. 비용이 큰 보정 절차는 최대 1초까지 걸릴 수 있으나, 정밀한 타임스탬프를 얻기 위해 강력히 권장됩니다. 자세한 내용은 아래 `BoxsecsToGetsecs` 함수 설명을 참고하십시오. 일반적으로 이 함수는 실험 세션이 끝날 때 한 번만 호출합니다.

---

```matlab
PsychDataPixx('ClearTimestampLog');
```

- 현재까지 수집된 모든 타임스탬프가 담긴 로그를 비웁니다.

---

```matlab
tgetsecs = PsychDataPixx('FastBoxsecsToGetsecs', t);
```

- DataPixx 클럭 시간으로 표현된 타임스탬프 `t`를 Psychtoolbox `GetSecs` 시간으로 변환하여 `tgetsecs`로 반환합니다. 이 변환은 `PsychDataPixx('GetPreciseTime');`을 자주 호출한 경우에만 정밀합니다. 더 정확한 재매핑이 필요하면 실행 시간은 더 걸리더라도 아래의 `PsychDataPixx('BoxsecsToGetsecs', t);`를 대신 사용하십시오.

---

```matlab
[tgetsecs, sd, ratio] = PsychDataPixx('BoxsecsToGetsecs', t);
```

- DataPixx 클럭 시간으로 표현된 타임스탬프 벡터 `t`를 Psychtoolbox `GetSecs` 타임스탬프 `tgetsecs`로 재매핑하고, 재매핑 정확도 지표를 함께 반환합니다.

이 함수는 장치가 아직 열려 있는 동안 호출해야 합니다. `PsychDataPixx('GetTimestampLog', 1);`과 동일한 보정 절차를 수행하며, 실행에 최대 1초가량 소요될 수 있습니다.

재매핑은 Psychtoolbox `GetSecs` 클럭과 DataPixx 클럭 모두에서 수집된 타임스탬프 샘플 집합에 매핑 함수를 적합(fitting)하여 수행합니다. 최적 적합 함수(best fit function)를 사용해 `t`의 DataPixx 타임스탬프를 PTB 타임스탬프 `tgetsecs`로 변환합니다. `sd`는 적합 오차에 대한 최적 적합 함수의 표준편차이며, `ratio`는 호스트 클럭과 DataPixx 클럭 간의 클럭 속도 차이 추정치입니다.

---

```matlab
PsychDataPixx('RequestPsyncedUpdate');
```

- `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')`으로 트리거되는 다음 시각 자극 제시에 동기화하여 DataPixx 레지스터 블록을 갱신하도록 요청합니다. 다음 Flip 시 필요한 PSYNC 픽셀 시퀀스를 출력하고, 장치가 해당 PSYNC 토큰을 수신하는 시점에 대기 중인 모든 설정을 적용하도록 지시합니다.

---

```matlab
count = PsychDataPixx('FlipCount');
```

- `Screen`의 `'Flip'` 계열 명령 중 하나로 마지막에 실행된 시각 자극 갱신의 "일련번호"를 반환합니다.

---

```matlab
PsychDataPixx('ExecuteAtFlipCount', targetFlipCount, commandString);
```

- 일련번호 `targetFlipCount`에 해당하는 자극 제시를 발생시키는 `Screen('Flip')` 또는 `Screen('AsyncFlipBegin')` 명령에 동기화하여 `commandString`을 `eval()` 함수로 실행하도록 요청합니다. 현재 일련번호는 `current = PsychDataPixx('FlipCount');`를 호출해 조회할 수 있습니다. `targetFlipCount`에 빈 값을 전달하면 다음 Flip 시 실행됩니다.

`commandString` 안의 DataPixx 관련 명령은 psync 메커니즘을 통해 다음 시각 자극 제시 시점에 장치에서 실행되도록 예약됩니다.

`commandString` 내부에 모든 명령을 넣을 수 있는 것은 아닙니다. `Screen()` 호출이나 모든 OpenGL 명령은 금지됩니다. `Datapixx('RegWrRd')`처럼 DataPixx 응답을 기다리며 실행을 차단(block)할 수 있는 DataPixx 명령은 문제를 일으키며, `Datapixx('RegWrPixelSync')`와 `Datapixx('RegWrRdPixelSync')` 호출은 엄격히 금지됩니다.

이 함수는 주로 사운드, 디지털 또는 아날로그 I/O 등의 동작과 스케줄을 시각 자극 갱신에 동기화하기 위해 다른 상위 `DataPixxToolbox` 함수에서 사용됩니다.

---

```matlab
PsychDataPixx('LoadIdentityClut', win);
```

- 창 `win`에 대한 다음 자극 제시(즉, 다음 `'Flip'` 명령) 시점에 항등 CLUT(identity CLUT)을 장치에 로드합니다. 자주 쓰이는 이 작업을 위한 순수 편의 함수입니다. 일반적으로는 다음 `'Flip'` 명령 실행 시 새 `clut` 테이블을 업로드하기 위해 `Screen('LoadNormalizedGammaTable', win, clut, 2);`를 사용합니다.

---

```matlab
oldverbosity = PsychDataPixx('Verbosity' [,verbosity]);
```

- 드라이버 디버그 출력의 상세도 수준(`verbosity`)을 조회하고 선택적으로 새 수준을 설정합니다. `verbosity` 값은 다음과 같습니다.
  - `0`: 출력 없음
  - `1`: 오류만 출력
  - `2`: 경고 추가 출력
  - `3`: 일반 정보 추가 출력
  - `4`: 매우 상세한 출력

---

```matlab
oldtimeout = PsychDataPixx('PsyncTimeoutFrames' [, timeoutFrames]);
```

- 장치가 PSYNC 코드를 인식할 때까지 기다리는 타임아웃(비디오 리프레시 주기 단위)을 조회하거나 설정합니다. 기본 타임아웃은 5분에 해당하는 값으로 설정되어 있습니다. 즉, 장치가 비디오 스트림에서 PSYNC 마커 토큰을 기다리도록 지시받았으나 5분 이내에 예상 토큰을 수신하지 못하면, 토큰을 수신한 것처럼 처리를 계속 진행합니다. 이는 프로그래밍 오류나 기타 오작동으로 인해 장치가 멈추는(hang) 상황을 방지하기 위한 안전장치입니다. 기본값인 5분은 매우 넉넉한 편이며, 이 함수를 사용하면 기본값을 덮어써 1에서 65535 비디오 리프레시 주기 사이의 임의의 타임아웃을 설정할 수 있습니다.

---

다음 함수들은 DataPixx 장치와 관련된 `PsychImaging()` 호출 과정에서 Psychtoolbox가 필요한 설정을 자동으로 수행하므로, 일반적으로 사용자가 직접 호출할 필요는 없습니다(자세한 내용은 `help PsychImaging` 참고).

```matlab
PsychDataPixx('SetVideoMode', mode);
```

- DPixx 장치를 즉시 비디오 처리 모드 `mode`로 전환합니다. 사용 가능한 `mode` 설정 목록과 각 모드의 목적·동작 설명을 보려면 `"Datapixx SetVideoMode?"`를 입력하십시오.

```matlab
PsychDataPixx('SetVideoHorizontalSplit', mode);
```

- DPixx 장치를 즉시 수평 분할 비디오 모드 `mode`로 전환합니다. 사용 가능한 `mode` 설정 목록과 각 모드의 목적·동작 설명을 보려면 `"Datapixx SetVideoHorizontalSplit?"`를 입력하십시오.

```matlab
PsychDataPixx('SetVideoVerticalStereo', mode);
```

- DPixx 장치를 즉시 수직 입체(vertical stereo) 비디오 모드 `mode`로 전환합니다. 사용 가능한 `mode` 설정 목록과 각 모드의 목적·동작 설명을 보려면 `"Datapixx SetVideoVerticalStereo?"`를 입력하십시오.

```matlab
PsychDataPixx('EnableVideoScanningBacklight');
```

- ViewPixx 패널의 스캐닝 백라이트(scanning backlight)를 활성화합니다.

```matlab
PsychDataPixx('DisableVideoScanningBacklight');
```

- ViewPixx 패널의 스캐닝 백라이트를 비활성화합니다.

```matlab
PsychDataPixx('EnableVideoStereoBlueline');
```

- DataPixx에서 블루라인 입체 동기화선(blue-line stereo sync lines)의 감지 및 처리를 활성화합니다.

```matlab
PsychDataPixx('DisableVideoStereoBlueline');
```

- DataPixx에서 블루라인 입체 동기화선의 감지 및 처리를 비활성화합니다.

---

내부 명령어: 일반 사용자는 직접 사용하지 마십시오!

```matlab
PsychDataPixx('PerformPostWindowOpenSetup');
```

- 장치에 창을 연 직후 `PsychImaging('OpenWindow')`가 호출합니다. DataPixx 사용에 필요한 모든 저수준 설정을 수행합니다.

```matlab
rc = PsychDataPixx('CheckGPUSanity', window, xoffset);
```

- GPU 항등 감마 테이블과 DVI-D 디스플레이 인코더에 대한 실시간 테스트를 수행합니다. 잘못된 항등 감마 테이블 문제를 교정하려고 시도하며, 최소한 공간적·시간적 디스플레이 디더링(dithering) 문제를 감지합니다. 완전히 성공하면 `rc == 0`, 실패하면 `rc > 0`을 반환합니다.

```matlab
PsychDataPixx(-1);
```

- PTB 콜백: 대기 중인 PSYNC가 있는 경우 PSYNC가 적용된 `RegWrRd` 명령을 드라이버로 즉시 출력하도록 요청합니다. 대기 중인 PSYNC가 없으면 아무 작업도 하지 않습니다(noop).

```matlab
PsychDataPixx(0);
```

- `'Flip'` 시점의 PTB 콜백: 다음 `'Flip'`을 위해 대기 중인 DPixx 관련 작업(예: DPixx CLUT 갱신, PSYNC 픽셀 시퀀스 기록, 타임스탬프 로깅 준비 등)을 수행합니다.

```matlab
PsychDataPixx(1, clut);
```

- PTB 이미지 파이프라인용 콜백: 다음 버퍼 스왑(bufferswap) 시점에 주어진 `clut`을 장치로 초고속 업로드합니다.

```matlab
PsychDataPixx(2);
```

- 버퍼 스왑이 성공적으로 완료된 직후 호출되는 PTB 이미지 파이프라인용 콜백: 스왑 카운터 증가, 타임스탬프 기록 등 필요한 후속 작업을 수행합니다.

```matlab
PsychDataPixx(3);
```

- DataPixx 온스크린 창을 닫을 때 호출되는 콜백: 장치의 항등 CLUT 복원, 기본 비디오 모드 및 설정 복원, 장치 연결 종료, 데이터 구조 정리 등 종료 시 필요한 모든 작업을 수행합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/DatapixxToolbox/DatapixxBasic/PsychDataPixx.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/DatapixxToolbox/DatapixxBasic/PsychDataPixx.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/DatapixxToolbox/DatapixxBasic/PsychDataPixx.m))
