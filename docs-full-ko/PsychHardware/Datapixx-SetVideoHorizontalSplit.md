# Datapixx('SetVideoHorizontalSplit') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoHorizontalSplit
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoHorizontalSplit') — 이중 비디오 출력 구동 방식 설정](../../docs/PsychHardware/Datapixx-SetVideoHorizontalSplit.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoHorizontalSplit', mode(0=MIRROR,1=SPLIT,2=AUTO));
```

Datapixx에는 두 개의 독립적인 아날로그 비디오 출력인 `VGA1`과 `VGA2`가 있습니다. 이 이중 비디오 출력을 구동하는 데에는 두 가지 방식이 있습니다. "미러(mirror)" 모드에서는 두 출력이 동일한 이미지를 수신합니다. 이를 통해 검사자가 실험 중 자신만의 자극 콘솔을 볼 수 있습니다. "분할(split)" 모드에서는 이미지의 왼쪽 절반이 `VGA1`에 표시되고, 이미지의 오른쪽 절반이 `VGA2`에 표시됩니다. 이를 통해 완벽하게 동기화된 이중 디스플레이를 구성할 수 있어, 합상경(haploscope)과 같은 응용 분야에 이상적입니다.

`SetVideoHorizontalSplit`의 `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: `MIRROR`, `VGA1`과 `VGA2`가 동일한 이미지를 받습니다.
- `1`: `SPLIT`, `VGA1`/`VGA2`가 이미지의 왼쪽/오른쪽 절반을 각각 받습니다.
- `2`: `AUTO` (기본값), 수평 해상도가 수직 해상도의 두 배 이상일 때 Datapixx가 자동으로 `SPLIT`으로 전환합니다.

### 관련 항목 (See also)

`SetVideoMode`, `GetVideoStatus`
