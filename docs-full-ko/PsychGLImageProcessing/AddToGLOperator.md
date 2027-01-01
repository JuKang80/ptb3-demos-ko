# AddToGLOperator — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AddToGLOperator
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AddToGLOperator — GLOperator에 GLSL 셰이더 연산 추가](../../docs/PsychGLImageProcessing/AddToGLOperator.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
AddToGLOperator(gloperator, opname, shaderhandle [, blittercfg] [, luttexid])
```

GL 연산자(`gloperator`)에 추가 GLSL 이미지 처리 셰이더(shader)를 추가합니다.

- `opname`: 추가할 셰이더의 이름으로, 순수하게 디버그 목적입니다.
- `shaderhandle`: 추가할 셰이더의 GLSL 핸들입니다.
- `blittercfg`: 특수 매개변수가 포함된 선택적 블리터(blitter) 구성 문자열입니다.
- `luttexid`: 룩업 테이블(lookup-table)로 사용할 텍스처의 선택적 숫자형 OpenGL 핸들입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/AddToGLOperator.m`
