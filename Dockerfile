ARG IMAGE=python
ARG IMAGE_TAG="3.14-alpine"
FROM ${IMAGE}:${IMAGE_TAG}
WORKDIR /tmp
RUN pip install --upgrade pip
COPY ./pyproject.toml ./
RUN pip install . --break-system-packages
COPY *.* /tmp/
CMD ["pip", "list"]

