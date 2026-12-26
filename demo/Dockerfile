FROM python:3.12.16-bookworm@sha256:b22e52bebdec5808415a214c52d9d46018095cdd48f998fb547ff481e5c8bbba
ENV SOURCE_DATE_EPOCH=1704067200 PYTHONHASHSEED=0 MAX_CONCURRENCY=2 OPENBLAS_NUM_THREADS=1 PIP_DISABLE_PIP_VERSION_CHECK=1
ENV CFLAGS="-O1 -g0" CXXFLAGS="-O1 -g0"
COPY requirements.txt demo/build.txt /opt/pins/
RUN python -m pip download --only-binary=:all: --require-hashes -r /opt/pins/requirements.txt -r /opt/pins/build.txt -d /opt/commitkin/wheels
RUN python -m pip install --no-index --find-links=/opt/commitkin/wheels --require-hashes -r /opt/pins/build.txt
COPY meson.build meson.options /opt/source/
COPY src/ /opt/source/src/
RUN cd /opt/source && meson setup /opt/build --buildtype=plain && ninja -C /opt/build -j2 $(ninja -C /opt/build -t targets all | grep "^src/_skimage2/_shared/.*[.]so:" | cut -d: -f1)
