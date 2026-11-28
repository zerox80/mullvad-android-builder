ARG BASE_IMAGE=ghcr.io/mullvad/mullvadvpn-app-build-android@sha256:4ab5fbdbca3f5ff07bb177fa30346a1aa0765ecd26693bdf810c1aa10998fb7a
FROM ${BASE_IMAGE}
ARG BASE_IMAGE
LABEL org.opencontainers.image.source="https://github.com/zerox80/mullvad-android-builder" \
      org.opencontainers.image.description="Commit-based Mullvad Android release builder"
ENV BUILDER_BASE_IMAGE=${BASE_IMAGE} \
    CARGO_TARGET_DIR=/cargo-target/target \
    CARGO_BUILD_JOBS=4 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
COPY container/builder.py /opt/mullvad-builder/builder.py
WORKDIR /build
ENTRYPOINT ["python3", "/opt/mullvad-builder/builder.py"]
CMD ["--help"]
