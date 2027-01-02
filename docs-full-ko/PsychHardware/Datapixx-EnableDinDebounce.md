# Datapixx('EnableDinDebounce') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-EnableDinDebounce
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('EnableDinDebounce') — 디지털 입력 30ms 디바운스 켜기](../../docs/PsychHardware/Datapixx-EnableDinDebounce.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('EnableDinDebounce');
```

디지털 입력에 30밀리초 디바운스(debounce) 간격을 활성화합니다. 첫 번째 DIN 전환은 즉시 로깅되지만, 그다음 30 ms 동안 이어지는 전환은 무시됩니다. 이 기능은 버튼 박스(button box)에서 발생하는 접점 바운스 노이즈(contact bounce noise)를 제거하는 데 사용할 수 있습니다.

예시는 `DatapixxDin*Demo` 파일들을 참고하십시오.

### 관련 항목 (See also)

`DisableDinDebounce`, `GetDinStatus`
