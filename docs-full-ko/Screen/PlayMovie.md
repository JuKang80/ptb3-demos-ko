# Screen('PlayMovie') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-PlayMovie
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('PlayMovie') — 동영상 재생 시작·중지 및 음량 조절](../../docs/Screen/PlayMovie.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[droppedframes] = Screen('PlayMovie', moviePtr, rate, [loop], [soundvolume]);
```

동영상 객체 `'moviePtr'`과 연결된 동영상의 재생을 시작합니다.

`'rate'`는 원하는 재생 속도를 정의합니다. `0`은 재생 중지, `1`은 정상 속도 정방향 재생, `-1`은 정상 속도 역방향 재생 등입니다. 모든 동영상 파일이 역방향 재생이나 정상 속도 정방향 이외의 배속 재생을 허용하는 것은 아닙니다.

`'loop'`는 `0`보다 큰 값으로 설정하면 반복 재생(looped playback)을 활성화합니다. 값 `1`은 기본 전략 또는 `Screen('OpenMovie', ...)` 호출 시 선택적 `'specialFlags1'` 설정으로 선택한 특수 전략을 사용하여 반복 재생을 활성화합니다. `1`보다 큰 값을 조합하면 서로 다른 반복 전략을 선택할 수 있습니다. 일부 동영상 파일 형식, 인코딩, 그리고 특정 GStreamer 버전의 고유한 특성(quirk)에 대응하기 위해 서로 다른 전략이 존재합니다. 플래그 `2`는 동영상을 처음으로 되감는 대신 끊김 없는 재로드(gapless reloading)를 통해 반복 재생하도록 요청합니다. 플래그 `1+4`는 되감기에 이른바 세그먼트 탐색(segment seeks)을 사용하며, `8`을 더하면(예: `1+8` 또는 `1+4+8`) 되감기 중 비디오 파이프라인을 비우도록(flush) 요청합니다. 이러한 반복 전략의 효과는 환경마다 다르지만 대개 기본 설정으로 대부분의 목적에 충분합니다. 다만 이른바 탐색 불가능한 스트림(non-seekable streams)처럼 자동으로 반복 재생할 수 없는 동영상 파일이나 네트워크 비디오 스트림도 있습니다.

`'soundvolume'`은 연결된 사운드트랙의 출력 오디오 음량을 선택합니다. `0`은 사운드 출력 음소거, `0.01`~`1.0`은 백분율(비율) 기준 음량입니다. 재생을 시작할 때 사용한 것과 동일한 매개변수를 나머지 모든 설정에 그대로 전달하고 `'soundvolume'`만 다르게 지정해 이 함수를 호출하면, 재생 도중에도 낮은 오버헤드로 음량을 변경할 수 있습니다.

재생을 중지하기 위해 이 함수를 호출하면 비디오 재생을 실시간 및 오디오 재생과 동기화하기 위해 드롭해야 했던 프레임 수를 반환합니다. 그 외의 경우에는 `0`을 반환합니다.

### 관련 항목 (See also)

[CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), `SetMovieTimeIndex`
