# Eyelink('OpenFile') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Eyelink-OpenFile
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Eyelink('OpenFile') — 트래커 컴퓨터에 EDF 데이터 파일 열기](../../docs/PsychHardware/Eyelink-OpenFile.md)

---

##### Psychtoolbox > Eyelink.{mex*} 하위 함수

```matlab
[status =] Eyelink('OpenFile', filename [, dontOpenExisting=0])
```

트래커 컴퓨터에서 EDF 파일 `filename`을 열고, 기존에 열려 있던 파일은 모두 닫습니다.
`filename`과 같은 이름의 파일이 이미 존재하면 덮어씁니다!

선택적 플래그 `dontOpenExisting`은 오직 하위 호환성을 위해서만 존재하며, 의도대로 동작한 적이 한 번도 없으므로 스크립트에서 이 플래그를 사용하거나 의존하지 말라는 경고를 주기 위한 것입니다. 현재 이 플래그를 0이 아닌 값으로 설정하면, 잠재적인 데이터 손실로부터 사용자를 보호하기 위해 Eyelink가 해당 취지의 오류 메시지와 함께 실행을 중단합니다. 원래 이 플래그를 0이 아닌 값으로 설정할 때 의도했던 목적은, 데이터 파일 `filename`이 아직 존재하지 않을 때만 파일을 열어 새로 생성하고 이미 존재하면 오류와 함께 중단하도록 하는 것이었습니다. SR-Research의 공식 확인에 따르면 이 기능은 과거에도 동작하지 않았고 현재도 동작하지 않으며, 현시점에서 이 기능을 구현하는 것은 불가능합니다.

반환값: 성공하면 `0`, 그렇지 않으면 오류 코드를 반환합니다.
