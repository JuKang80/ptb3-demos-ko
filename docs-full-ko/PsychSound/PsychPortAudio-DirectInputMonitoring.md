# PsychPortAudio('DirectInputMonitoring') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychPortAudio-DirectInputMonitoring
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychPortAudio('DirectInputMonitoring') — 직접 입력 모니터링 설정](../../docs/PsychSound/PsychPortAudio-DirectInputMonitoring.md)

---

##### Psychtoolbox > PsychPortAudio.{mex*} 하위 함수

```matlab
result = PsychPortAudio('DirectInputMonitoring', pahandle, enable [, inputChannel = -1][, outputChannel = 0][, gainLevel = 0.0][, stereoPan = 0.5]);
```

장치 `'pahandle'`의 "직접 입력 모니터링(direct input monitoring)" 기능에 대한 현재 설정을 변경합니다.

**참고 (NOTE):** 이 함수는 현재 PsychPortAudio 드라이버 빌드에서 실제로 동작하지 않으며, 하위 호환성(backwards compatibility) 유지만을 위해 남아 있습니다.

이 설정이 적용되려면 장치가 열려 있어야 합니다. 변경된 설정이 장치를 닫았다가 다시 연 뒤에도 유지될지 여부는 하드웨어에 따라 달라지므로 이를 전제해서는 안 됩니다.

이른바 "제로 레이턴시 직접 입력 모니터링(Zero latency direct input monitoring)"은 일부 최신(대개 고급형) 사운드카드의 하드웨어 기능입니다. 이 기능을 사용하면 사운드 하드웨어나 호스트 컴퓨터 및 소프트웨어의 추가 중간 처리 없이 사운드카드의 오디오 입력 단자로 들어온 오디오 신호를 출력 단자로 직접 전달할 수 있습니다. 선택적 증폭과 일부 스테레오 패닝(panning) 및 라우팅만 적용하는 이러한 직접 신호 경로 덕분에 입력에서 출력까지의 피드백 지연 시간(예: 마이크에서 스피커까지)이 기술적으로 가능한 최소 수준으로 줄어듭니다. 많은 고급형 카드에서는 사실상 즉각적(instantaneous)입니다.

- `'enable'` (필수): `0`으로 설정하면 지정된 `'inputChannel'`의 모니터링이 비활성화됩니다. `1`로 설정하면 지정된 `'inputChannel'`에서 지정된 `'outputChannel'`로 나머지 선택 설정을 적용한 입력 실시간 모니터링(live-monitoring)이 활성화됩니다.

다음의 모든 설정은 선택적이며 합리적인 기본값을 가집니다. 하드웨어에 따라 일부 또는 전체 설정이 사운드 하드웨어에 의해 조용히 무시될 수 있습니다:

- `'inputChannel'` (선택): 모니터링 설정을 수정할 입력 오디오 채널을 지정합니다. 생략하거나 `-1`로 설정하면 모든 입력 채널의 설정을 수정(또는 최소한 수정 시도)합니다.
- `'outputChannel'` (선택): `'inputChannel'`이 라우팅될 출력 채널 스테레오 쌍의 기준 채널(base-channel) 인덱스를 지정합니다. `0`, `2`, `4`, ...와 같은 짝수여야 합니다. 생략하면 채널 `0`, 즉 첫 번째 출력 채널 스테레오 쌍이 사용됩니다.
- `'gainLevel'` (선택): 라우팅된 신호에 원하는 증폭기 이득(amplifier gain)을 정의합니다. 신호 감쇠(즉, 음의 이득)에는 음수, 신호 증폭(즉, 양의 이득)에는 양수를 지정합니다. 이득 지정 방식은 운영체제마다 표준화되어 있지 않으므로 원하는 효과를 얻기 위해 전달해야 하는 수치는 운영체제와 오디오 하드웨어에 따라 다릅니다. 그러나 기본 설정인 `0`은 중립 이득인 `0` 데시벨(강도 변화 없이 신호를 그대로 통과시킴)을 설정하려고 시도합니다. 이 설정은 특정 하드웨어에서 완전히 무시되거나 근사적으로만 구현될 수 있으므로 결과를 반드시 직접 확인하십시오.
- `'stereoPan'` (선택): 하드웨어가 지원하는 경우 선택된 스테레오 출력 채널 쌍의 두 출력 채널 사이에서 패닝을 선택할 수 있습니다. `0.0`~`1.0` 범위가 왼쪽 채널과 오른쪽 채널 사이를 선택하며, 기본값 `0.5`는 양쪽 채널에 동일하게 분배되는 중앙 출력을 선택합니다.

선택적 반환 인자 `'result'`에는 요청된 변경이 성공적으로 수행되었는지 보고하는 상태 코드가 반환됩니다:
- `0`: 성공.
- `1`: 일부 오류(예: 잘못된 매개변수 지정).
- `2`: 사용 중인 운영체제, 사운드 시스템, 사운드카드 장치 드라이버 및 사운드카드 하드웨어 조합이 직접 입력 모니터링을 지원하지 않음(최소한 지정된 구성에서는 미지원).
- `3`: 사용 중인 PortAudio 드라이버 플러그인이 이 기능을 지원하지 않음.

### 관련 항목 (See also)

[Open](PsychPortAudio-Open.md), `GetDeviceSettings`
