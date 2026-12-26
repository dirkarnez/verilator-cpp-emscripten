FROM ubuntu:latest

WORKDIR /opt
RUN git clone --depth 1 https://github.com/emscripten-core/emsdk.git

WORKDIR /opt/emsdk
RUN ./emsdk install latest && ./emsdk activate latest

WORKDIR /work

CMD [ "bash", "./build.sh" ]
