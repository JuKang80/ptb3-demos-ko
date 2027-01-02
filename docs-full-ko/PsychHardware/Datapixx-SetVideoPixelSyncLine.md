# Datapixx('SetVideoPixelSyncLine') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoPixelSyncLine
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoPixelSyncLine') — 픽셀 동기 래스터 라인 설정](../../docs/PsychHardware/Datapixx-SetVideoPixelSyncLine.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoPixelSyncLine', rasterLine [, singleLine=1] [, blankLine=1]);
```

픽셀 동기화(pixel sync) 래스터 라인 동작을 설정합니다.

Datapixx에 대한 레지스터 캐시 쓰기(register cache write)는 사용자가 지정한 픽셀 시퀀스가 발생할 때까지 지연될 수 있습니다. 이를 통해 신호 입력이나 출력을 비디오와 마이크로초 정밀도로 동기화할 수 있습니다. Datapixx의 초기화(reset) 동작은 비디오 프레임 내 어디에서나 픽셀 시퀀스를 인식하는 것입니다. `SetVideoPixelSyncLine`은 픽셀 시퀀스를 단일 래스터 라인에서만 인식할지 여부를 설정합니다.

- `rasterLine`: 래스터 라인을 지정합니다.
- `singleLine`: 기본값인 `1`은 픽셀 동기화가 `rasterLine`에서만 인식됨을 의미합니다. `singleLine`에 `0`을 전달하면 모든 래스터 라인에서 픽셀 시퀀스를 인식할 수 있습니다.
- `blankLine`: 기본값인 `1`은 `rasterLine`이 항상 검은색으로 표시됨을 의미합니다. 이는 디스플레이 시청자에게 픽셀 시퀀스의 존재를 효과적으로 숨깁니다. `blankLine`에 `0`을 전달하면 `rasterLine`을 일반 비디오로 표시합니다.

### 관련 항목 (See also)

`RegWrPixelSync`, `GetVideoStatus`
