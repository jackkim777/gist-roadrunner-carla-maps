# GIST RoadRunner–CARLA Map Resources

GIST 캠퍼스 도로를 모델링한 자료와 실차 자율주행에서 관찰된 후문 주행 실패를 재현한 자료를 제공한다. RoadRunner는 도로 장면을 만들고 편집하는 도구이며, CARLA는 가상환경에서 차량 주행을 모의하는 시뮬레이터다.

| 맵 | 연구 활용 | CARLA에서 여는 방법 |
|---|---|---|
| [GIST 전체 맵](#gist-전체-맵-gist_map) | 캠퍼스 모델링 및 변환 검토. 학습 데이터 생성에는 사용하지 않았다. | FBX/XODR 가져오기 또는 XODR로 도로망 확인 |
| [GIST 후문 실패 구간](#gist-후문-실패-구간-gist_rear_gate) | 실차 실패 구간 재현, 데이터 수집 및 주행 평가 | 제공된 Unreal 맵 파일을 설치해 열기 |

**RoadRunner 라이선스** — 두 맵의 `.rrscene` 파일을 열거나 편집하려면 MathWorks RoadRunner를 설치하고 활성화해야 한다. RoadRunner는 유료 제품으로, 직접 구매한 라이선스나 소속 기관에서 제공하는 유효한 RoadRunner 라이선스가 필요하다. [MathWorks 설치 및 활성화 안내](https://www.mathworks.com/help/roadrunner/ug/install-and-activate-roadrunner.html)

## GIST 전체 맵 (GIST_MAP)

GIST 캠퍼스의 도로와 교차로를 RoadRunner에서 모델링한 맵이다. 캠퍼스 단위의 도로 모델링과 CARLA 변환 가능성을 검토하는 데 사용하였다.

![GIST 캠퍼스의 항공 영상과 RoadRunner 전체 맵 비교](maps/GIST_MAP/preview/roadrunner_comparison.png)

*그림 1. GIST 캠퍼스 전체 조감도. 왼쪽은 Google Earth 영상, 오른쪽은 건물과 수목을 포함한 RoadRunner 모델링 화면이다.*

[RoadRunner에서 전체 맵 열기](docs/ROADRUNNER_GUIDE.md#gist-전체-맵-열기) · [CARLA에서 전체 맵 열기](docs/CARLA_GUIDE.md#gist-전체-맵)

### 제공 파일

| 구분 | 위치 | 설명 |
|---|---|---|
| RoadRunner 장면 | `maps/GIST_MAP/roadrunner_project/Scenes/GIST_MAP.rrscene` | 편집 가능한 GIST 장면 원본 |
| RoadRunner 프로젝트 | `maps/GIST_MAP/roadrunner_project/Project/Project.rrproj` | RoadRunner 프로젝트 메타데이터 |
| 지도 원본 | `maps/GIST_MAP/roadrunner_project/Source/` | OSM 원본 및 RoadRunner 메타데이터 |
| 경량 export snapshot | `maps/GIST_MAP/export/roadrunner_snapshot_20260407/` | FBX, XODR, rrdata.xml, GeoJSON |
| CARLA OpenDRIVE snapshot | `maps/GIST_MAP/carla/opendrive_snapshot/` | 예전 CARLA 프로젝트에서 사용했던 XODR |
| CARLA import 설정 | `maps/GIST_MAP/carla/import_package/` | CARLA custom-map import용 JSON |

### CARLA 변환 및 학습 활용

초기 GIST 장면에는 캠퍼스의 도로뿐 아니라 건물, 수목 및 주변 환경 asset을 포함하였다. 그러나 전체 장면의 용량과 mesh 복잡도가 커지면서 CARLA로 import하는 과정에서 반복적인 오류와 불완전한 변환이 발생하였다.

CARLA import 안정성을 확보하기 위해 최종 단계에서는 건물과 수목 등 주행에 직접 필요하지 않은 대형 asset 대부분을 제거하고 도로 구조를 중심으로 장면을 단순화하였다. 이 과정을 통해 제한적으로 CARLA에서 불러올 수 있었지만, 변환된 결과는 RoadRunner 원본과 시각적 차이가 컸다. 따라서 GIST 전체 맵은 학습 데이터 생성에 사용하지 않았으며, 맵 구축 및 RoadRunner–CARLA 변환 가능성을 확인하기 위한 모델링 자료로만 활용하였다.

CARLA에서 전체 맵을 열려면 [CARLA 가져오기 가이드](docs/CARLA_GUIDE.md)에 따라 제공된 FBX/XODR를 가져오거나 OpenDRIVE 도로망을 동적으로 로드한다. 제공 파일의 상세 목록은 [GIST 전체 맵 파일 설명](maps/GIST_MAP/README.md)에 정리되어 있다.

### 장면 원본과 변환본의 버전

RoadRunner 장면, RoadRunner export, 예전 CARLA OpenDRIVE 파일은 서로 다른 시점에 생성되었다. 따라서 세 파일이 완전히 동일한 revision이라고 가정하면 안 된다.

- 최신 장면 원본: `GIST_MAP.rrscene`, 2026-04-17 수정
- 경량 export snapshot: 2026-04-07 생성
- 예전 CARLA OpenDRIVE snapshot: 경량 export의 XODR과 SHA256이 다른 별도 파일

RoadRunner 라이선스를 복구한 뒤 최신 장면에서 다시 export하는 것을 권장한다.

## GIST 후문 실패 구간 (GIST_REAR_GATE)

실차 자율주행에서 좌회전 후 목표 차로 진입에 실패한 GIST 후문 구간을 별도의 짧은 시나리오로 재구성하였다. 이 맵에서 17개 체크포인트로 구성된 편도 경로를 따라 학습 데이터를 수집하고 RoadGlyph 미세조정과 폐루프 주행 평가를 수행하였다.

![GIST 후문 교차로의 실제 도로 영상과 RoadRunner 재구성 비교](maps/GIST_REAR_GATE/preview/roadrunner_comparison.png)

*그림 2. GIST 후문 교차로 재구성. 왼쪽 Google Earth 영상의 빨간 선은 평가 대상 경로를 표시하며, 오른쪽은 RoadRunner에서 재구성한 교차로다.*

[RoadRunner에서 후문 맵 열기](docs/ROADRUNNER_GUIDE.md#gist-후문-장면-열기) · [CARLA에서 후문 맵 열기](docs/CARLA_GUIDE.md#gist-후문-맵-설치)

### 제공 파일

| 구분 | 위치 | 설명 |
|---|---|---|
| RoadRunner 장면 | `maps/GIST_REAR_GATE/roadrunner/source/` | 후문 구간 장면 원본 |
| RoadRunner export | `maps/GIST_REAR_GATE/roadrunner/export/` | FBX, XODR, 메타데이터 및 텍스처 |
| CARLA 에셋 | `maps/GIST_REAR_GATE/carla/Content/Failure_case_03/` | UE4.26/CARLA 0.9.15용 `.umap/.uasset` |
| 평가 경로 | `maps/GIST_REAR_GATE/route/` | 실험에 사용한 17개 체크포인트 경로 |

### CARLA 설치 및 실행

[CARLA 가이드의 후문 맵 설치 절차](docs/CARLA_GUIDE.md#gist-후문-맵-설치)에 따라 제공된 Unreal 에셋을 설치한다. Unreal 에셋의 기존 참조를 유지하기 위해 내부 경로에는 제작 당시 이름인 `Failure_case_03`을 사용한다.

```text
/Game/Failure_case_03/Maps/Failure_case_03/Failure_case_03
```

장면 원본과 경로 파일의 상세 목록은 [GIST 후문 맵 파일 설명](maps/GIST_REAR_GATE/README.md)에 정리되어 있다.

## 사용 환경

- RoadRunner 프로젝트 메타데이터: RoadRunner R2025b Update 1로 저장됨
- CARLA: 0.9.15 source build
- Unreal Engine: 4.26
- 운영체제: Windows

바이너리 asset은 버전 의존성이 있으므로 다른 버전에서는 재저장 또는 재-import가 필요할 수 있다.

## 사용법

- RoadRunner에서 프로젝트와 장면을 여는 방법: [`docs/ROADRUNNER_GUIDE.md`](docs/ROADRUNNER_GUIDE.md)
- CARLA source project로 가져오는 방법: [`docs/CARLA_GUIDE.md`](docs/CARLA_GUIDE.md)
- 알려진 한계: [`docs/HISTORY_AND_LIMITATIONS.md`](docs/HISTORY_AND_LIMITATIONS.md)

## 대용량 파일

`.fbx`, `.rrscene`, `.uasset`, `.umap` 파일은 Git LFS 대상으로 설정하였다. 저장소를 받을 때 Git LFS가 설치되어 있어야 실제 바이너리 파일을 받을 수 있다.

```powershell
git lfs install
git clone https://github.com/jackkim777/gist-roadrunner-carla-maps.git
```

## 라이선스 및 공개 범위

이 저장소에는 연구자가 작성한 장면과 메타데이터가 포함되지만, RoadRunner 또는 외부 asset의 권리는 해당 권리자에게 있다. 대용량 RoadRunner 기본 asset library는 용량과 재배포 권한 문제로 포함하지 않았다. 자세한 내용은 [`NOTICE.md`](NOTICE.md)를 참고한다.

