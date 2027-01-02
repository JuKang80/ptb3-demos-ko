# PTBAndIsetbioColorimetryTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PTBAndIsetbioColorimetryTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PTBAndIsetbioColorimetryTest — PTB와 isetbio 색채 계산 비교 테스트](../../docs/PsychTests/PTBAndIsetbioColorimetryTest.md)

---

##### > Psychtoolbox > PsychTests

```matlab
PTBAndIsetbioColorimetryTest
```

이 스크립트는 다양한 색채학(colorimetric) 함수에 대해 PTB와 `isetbio`(Wandell과 동료들이 개발) 루틴이 계산한 값을 비교합니다.

`isetbio`에 대한 자세한 정보는 https://github.com/isetbio/isetbio/wiki 를 참조하십시오. 이 패키지에는 PTB에 구현된 많은 색채 계산의 자체 구현이 포함되어 있습니다. 다만 Brainard와 Wandell이 완전히 독립적인 출처는 아니라는 점에 유의하십시오.

이 비교를 실행하려면 `isetbio`가 경로(path)에 등록되어 있어야 합니다. 대신 독점 `iset`이 경로에 있어도 테스트가 동작할 것입니다.

`isetbio`는 GitHub의 https://github.com/isetbio/isetbio.git 에서 내려받을 수 있습니다.

각 검증 항목은 한 번에 하나씩 확인하는 셀(cell) 단위로 묶여 있습니다.

DHB와 BAW가 시간이 너무 많아서 —
- "시계가 하나인 사람은 항상 몇 시인지 알지만, 시계가 두 개인 사람은 결코 확신하지 못한다."
- "SPM을 쓰는 사람은 시계들을 흐리게 하고 평균을 내어 몇 시인지 알 수 없게 만드는 법을 안다."

- `7/7/10 dhb`: 작성.
- `x/xx/10 baw`: ISET-4.0 리비전 351로 확인(BW).
- `2/28/13 dhb`: 독점 `iset` 대신 `vset`과 동작하도록 업데이트.
- `8/5/13 dhb`: `vset`의 후속인 `isetbio`와 동작하도록 업데이트.
- `7/31/14 dhb, ncp`: MATLAB 2014b에서 동작이 다소 다른 동일 이름의 루틴이 추가된 문제에 대응하기 위해 `isetbio`의 `xyz2lab` 호출 주변에 `cd`를 배치.
- `2/09/21 mk`: 이름이 변경된 `xyz2lab` -> `ieXYZ2LAB()` 및 `ieLAB2XYZ()`에 대한 수정.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/PTBAndIsetbioColorimetryTest.m`
