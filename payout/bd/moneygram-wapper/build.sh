IMAGE=payout.tencentcloudcr.com/common/moneygram-wapper
TAG=$(date +%Y%m%d)

docker buildx build --platform linux/amd64  --build-arg JAR_NAME=moneygram-wrapper-0.0.1-SNAPSHOT.jar  \
  --provenance=false --sbom=false \
  -t $IMAGE:latest \
  -t $IMAGE:$TAG \
  --push .