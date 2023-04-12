FROM registry.gitlab.com/clecherbauer/docker-images/debian:bullseye

USER root

ENV PATH /usr/local/bin:$PATH
ENV LANG C.UTF-8
ENV GPG_KEY 0D96DF4D4110E5C43FBFB17F2D347EA6AA65421D
ENV PYTHON_VERSION 3.10.11
ENV PYTHON_PIP_VERSION 22.0.4

COPY .build /.build
RUN /.build/build.sh

EXPOSE 80

CMD ["python3"]
