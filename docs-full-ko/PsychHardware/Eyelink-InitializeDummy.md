# Eyelink('InitializeDummy') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-InitializeDummy
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('InitializeDummy') — 더미 모드로 Eyelink 초기화](../../docs/PsychHardware/Eyelink-InitializeDummy.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('InitializeDummy' [, displayCallbackFunction])
```

디버깅에 유용한 더미 모드(dummy mode)로 Eyelink를 초기화합니다.
선택적 인자 `displayCallbackFunction`은 Eyelink의 콜백(callback)을 처리할 경로(path) 상의 m-파일 이름을 등록합니다(일반적으로 PTB에서 카메라 이미지를 표시하기 위해 `'PsychEyelinkDispatchCallback'`을 사용합니다). 이 인자를 생략하면 콜백이 생성되지 않습니다.

반환값: 정상이면 `0`, 오류가 발생하면 `-1`을 반환합니다.
