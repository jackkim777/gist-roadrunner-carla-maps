# GIST Rear Gate

## 개요

GIST 후문 인근에서 실차 자율주행 실패가 관찰된 도로 구조를 RoadRunner와 CARLA에서 재구성한 짧은 평가 맵이다.

과거 작업명은 `Failure_case_03`이었지만 실제로 본 저장소에서 제공하는 실패 구간은 하나이다. 혼동을 줄이기 위해 외부 명칭을 `GIST_REAR_GATE`로 변경하였다.

## 디렉터리

```text
GIST_REAR_GATE/
├── roadrunner/
│   ├── source/GIST_REAR_GATE.rrscene
│   └── export/
│       ├── failure_case_03.fbx
│       ├── failure_case_03.xodr
│       ├── failure_case_03.rrdata.xml
│       ├── failure_case_03.geojson
│       ├── Failure_case_03.json
│       └── failure_case_03.fbm/
├── carla/
│   └── Content/Failure_case_03/
└── route/
    └── GIST_REAR_GATE_checkpoint_route.json
```

## 명칭 정책

| 구분 | 이름 |
|---|---|
| 논문 및 README | GIST Rear Gate / GIST 후문 실패 구간 |
| 저장소 맵 폴더 | `GIST_REAR_GATE` |
| RoadRunner 장면 복사본 | `GIST_REAR_GATE.rrscene` |
| 기존 export 파일 | `failure_case_03.*` |
| CARLA 내부 package | `Failure_case_03` |

기존 export와 Unreal asset은 상호 참조와 재현성을 위해 원래 파일명을 유지한다.

## RoadRunner 자료

- 편집 원본 장면
- FBX mesh
- OpenDRIVE 도로망
- RoadRunner semantic metadata
- GeoJSON
- 도로, 차선 및 보도용 texture

## CARLA 자료

CARLA 폴더에는 바로 복사해 사용할 수 있는 다음 자료가 포함된다.

- UE4 level (`.umap`)
- static mesh (`.uasset`)
- material 및 texture (`.uasset`)
- OpenDRIVE (`.xodr`)
- Traffic Manager binary (`.bin`)
- package 설정 (`.json`)

대상 환경은 CARLA 0.9.15 source build와 Unreal Engine 4.26이다.

## 경로

`GIST_REAR_GATE_checkpoint_route.json`에는 17개 체크포인트가 저장되어 있다. 차량은 우측통행 차로를 따라 진행하고 교차로에서 좌회전한 뒤 목표 차로로 진입하도록 구성하였다.

## 연구 활용

이 맵은 GIST 전체 맵과 달리 데이터 수집과 제한적인 fine-tuning 및 closed-loop 평가에 사용하였다. 다만 단일 짧은 경로 기반 실험이므로 다른 도로 환경에 대한 일반화 성능을 의미하지 않는다.

