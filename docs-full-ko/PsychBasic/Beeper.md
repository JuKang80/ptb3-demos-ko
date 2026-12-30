# Beeper — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Beeper
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Beeper — 간단한 비프음 재생](../../docs/PsychBasic/Beeper.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
function Beeper(frequency, [fVolume], [durationSec]);
```

비프음(beep sound)을 재생합니다. 기본값은 400 Hz, 0.15초입니다. `frequency`는 숫자이거나 문자열 `'high'`, `'med'`, `'low'` 중 하나일 수 있습니다.

`fVolume` — `0`에서 `1` 범위로 정규화된 볼륨입니다. 기본값은 `0.4`입니다.
경고: `1`은 최대 볼륨이며 매우 크게 출력되는 경우가 많습니다!

참고(NOTE): `Beeper()`는 내부적으로 `Snd()`를 사용합니다. `Beeper()` — 즉 `Snd()` — 를 `PsychPortAudio`와 동시에 사용하려면 `"help Snd"`에서 `pahandle` 공유에 관한 설명, 특히 `Snd('Open', pahandle, 1)`에 관한 내용을 반드시 읽어 보세요!

재미있는 함수 이름을 쓰게 된 이유는 MATLAB 6에 `"beep"`이라는 내장 함수가 포함되어 있기 때문입니다.

### 변경 이력

**2006-02-15 - cburns**
- `fVolume` 매개변수 추가
- 매개변수 순서 변경

**2006-02-02 - cburns**
- 시스템 볼륨과 더 잘 맞도록 사운드 볼륨을 낮추어 조정했습니다. 기존에는 최대 볼륨이었습니다. 깜짝 놀라 바이트 바(bite bar)를 거치대에서 떼어낼 정도로 컸습니다! 또한 기본적으로 볼륨을 최대화하는 `soundsc()` 함수 대신 `sound()` 함수를 사용하도록 변경했습니다.
- 즉시 반환되어야 하는 PsychToolbox `Snd` 함수를 사용하도록 업데이트했습니다. `sound` 함수에서는 지연(delay)이 발생했습니다.

**12/2/00 Backus** - 최초 버전

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/Beeper.m`
