# Datapixx('SetPropixxTScopeMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetPropixxTScopeMode') — T-Scope 모드 설정](../../docs/PsychHardware/Datapixx-SetPropixxTScopeMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetPropixxTScopeMode' [, mode=0]);
```

PROPixx TScope 모드를 설정합니다. `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: PROPixx DRAM에 저장된 이진 이미지(Binary images).
- `1`: 베이스 페이지(base page)에 저장된 단일 비디오 이미지.
- `2`: 업로드된 프로그램에 따른 비디오 이미지 시퀀스.

### 관련 항목 (See also)

`SetPropixxTScopeProgramAddress`
