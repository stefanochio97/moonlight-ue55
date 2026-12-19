# Builds the NaCl module and assembles the unsigned app folder (signed later on the PC).
FROM moonlight-tizen-nacl-sdk:5.6

USER moonlight
WORKDIR /home/moonlight
ENV PATH=/home/moonlight/tizen-studio/tools/ide/bin:/home/moonlight/tizen-studio/tools:${PATH}
ENV NACL_SDK_ROOT=/home/moonlight/pepper_63

COPY --chown=moonlight . ./src
RUN cd src && make

RUN mkdir -p app/static app/pnacl/Release && \
    pepper_63/toolchain/linux_pnacl/bin/pnacl-translate -arch arm -O3 \
      src/pnacl/Release/moonlight-chrome.pexe \
      -o app/pnacl/Release/moonlight-chrome-arm.nexe && \
    cp src/index.html src/config.xml app/ && \
    cp src/icons/icon128.png app/icon.png && \
    cp -r src/static/* app/static/ && \
    printf '{\n  "program": {\n    "arm": {\n      "url": "moonlight-chrome-arm.nexe"\n    }\n  }\n}\n' > app/pnacl/Release/moonlight-chrome.nmf && \
    ls -la app app/pnacl/Release
