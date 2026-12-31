# The sandbox of humaneval_plus: the toolchains of the 27 languages in one image.
# The apt packages come from the Ubuntu 26.04 archive snapshot of SNAPSHOT, with
# the versions below. Julia, Kotlin, Scala 3 and the TypeScript compiler come
# from pinned archives with their sha256. The tests and the code of the model
# run here with no network and no host files (see sandbox_main.py).
FROM ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 LC_ALL=C.UTF-8 TZ=UTC
ARG SNAPSHOT=20261215T000000Z
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates=20261130ubuntu0.26.04.1 \
    && rm -rf /var/lib/apt/lists/*
RUN apt-get update --snapshot ${SNAPSHOT} \
    && apt-get install -y --no-install-recommends swiftlang=6.1.3-4build1 \
    && rm -rf /var/lib/apt/lists/*
RUN apt-get update --snapshot ${SNAPSHOT} \
    && apt-get install -y --no-install-recommends ghc=9.10.3-4 \
    && rm -rf /var/lib/apt/lists/*
RUN apt-get update --snapshot ${SNAPSHOT} \
    && apt-get install -y --no-install-recommends dotnet-sdk-10.0=10.0.116-0ubuntu1~26.04.1 \
       openjdk-25-jdk-headless=25.0.5.1+2-1~26.04.1 clojure=1.12.0-1build2 \
    && rm -rf /var/lib/apt/lists/*
RUN apt-get update --snapshot ${SNAPSHOT} \
    && apt-get install -y --no-install-recommends gcc-15=15.2.0-16ubuntu1 g++-15=15.2.0-16ubuntu1 \
       libc6-dev=2.43-2ubuntu2.9 rustc=1.93.1ubuntu1 ocaml=5.4.0-3ubuntu1 golang-1.26-go=1.26.8-1~ubuntu0.26.04.2 \
       nodejs=22.22.1+dfsg+~cs22.19.15-1ubuntu1 python3=3.14.3-0ubuntu2 php8.5-cli=8.5.4-0ubuntu1.9 \
       php8.5-mbstring=8.5.4-0ubuntu1.9 php8.5-bcmath=8.5.4-0ubuntu1.9 ruby=1:3.3build1 ruby-minitest=5.26.1-1 \
       elixir=1.18.3.dfsg-1build1 erlang-eunit=1:27.3.4.6+dfsg-1ubuntu0.2 r-base-core=4.5.2-1ubuntu2 \
       octave=11.1.0-3 lua5.4=5.4.8-1build1 perl=5.40.1-7ubuntu0.7 gawk=1:5.3.2-1ubuntu1.1 bc=1.07.1-4build1 \
       curl=8.18.0-1ubuntu2.9 unzip=6.0-29ubuntu1 xz-utils=5.8.3-1ubuntu0.1 \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /tmp/julia.tar.gz \
       https://julialang-s3.julialang.org/bin/linux/x64/1.13/julia-1.13.5-linux-x86_64.tar.gz \
    && echo "3e43b510e4174d2cf711d181eeb6980f87116224eac9d8c9a0ec21d6ec8acad1  /tmp/julia.tar.gz" | sha256sum -c - \
    && mkdir /opt/julia && tar -xzf /tmp/julia.tar.gz -C /opt/julia --strip-components 1 && rm /tmp/julia.tar.gz
RUN curl -fsSL -o /tmp/kotlin.zip \
       https://github.com/JetBrains/kotlin/releases/download/v2.5.0/kotlin-compiler-2.5.0.zip \
    && echo "eed3e0c994d7588d27f74e80c5623a97118006d78ed2c5bb756af97903815a27  /tmp/kotlin.zip" | sha256sum -c - \
    && unzip -q /tmp/kotlin.zip -d /opt && rm /tmp/kotlin.zip \
    && curl -fsSL -o /tmp/scala3.tar.gz https://github.com/scala/scala3/releases/download/3.3.9/scala3-3.3.9.tar.gz \
    && echo "ba96214801ea01b0d0aee45f00c94d3f61ed40d0f2aa748aff11c7f136737d7c  /tmp/scala3.tar.gz" | sha256sum -c - \
    && mkdir /opt/scala3 && tar -xzf /tmp/scala3.tar.gz -C /opt/scala3 --strip-components 1 && rm /tmp/scala3.tar.gz
RUN set -e; mkdir -p /opt/ts/node_modules/@types /opt/ts/node_modules/@typescript; cd /tmp; \
    for spec in \
      "typescript-linux-x64-7.1.2 @typescript/typescript-linux-x64/-/typescript-linux-x64-7.1.2.tgz aebf2043dea481bfe914e5c5243c3cd988ab3b390a412340de0f96583938e866 @typescript/typescript-linux-x64" \
      "node-22.20.8 @types/node/-/node-22.20.8.tgz fb244d4bf3bfd174eb853db642507100ffab9061b7f5d4584fdc75e16b1f7fe2 @types/node" \
      "undici-types-6.21.0 undici-types/-/undici-types-6.21.0.tgz cfa1a9a5e18988850e548f4f6b629c58da32dc32bebb116e58ea301e516fd16d undici-types"; do \
      set -- $spec; curl -fsSL -o $1.tgz https://registry.npmjs.org/$2; echo "$3  $1.tgz" | sha256sum -c -; \
      mkdir -p /opt/ts/node_modules/$4; tar -xzf $1.tgz -C /opt/ts/node_modules/$4 --strip-components 1; rm $1.tgz; \
    done
COPY bin /opt/hep/bin
RUN set -e; chmod 755 /opt/hep/bin/*; ln -s /usr/bin/gcc-15 /opt/hep/bin/gcc; ln -s /usr/bin/g++-15 /opt/hep/bin/g++; \
    ln -s /opt/ts/node_modules/@typescript/typescript-linux-x64/lib/tsc /opt/hep/bin/tsc; \
    ln -s "$(ls -d /usr/lib/dotnet/sdk/10.*)" /opt/dotnet-sdk; \
    ln -s "$(ls -d /usr/lib/dotnet/packs/Microsoft.NETCore.App.Ref/10.*/ref/net10.0)" /opt/dotnet-ref; \
    runtime="$(basename "$(ls -d /usr/lib/dotnet/shared/Microsoft.NETCore.App/10.*)")"; \
    printf '{"runtimeOptions": {"tfm": "net10.0", "framework": {"name": "Microsoft.NETCore.App", "version": "%s"}}}\n' \
      "$runtime" > /opt/hep/dotnet.runtimeconfig.json; \
    for f in /opt/dotnet-ref/*.dll; do echo "-r:$f"; done > /opt/hep/dotnet-refs.rsp
ENV PATH=/opt/hep/bin:/opt/julia/bin:/opt/kotlinc/bin:/opt/scala3/bin:/usr/lib/go-1.26/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    GOCACHE=/tmp/gocache GOPATH=/tmp/gopath GOFLAGS=-mod=mod GOTOOLCHAIN=local GOTELEMETRY=off CGO_ENABLED=0 \
    DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1 DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1 DOTNET_CLI_HOME=/tmp \
    JULIA_DEPOT_PATH=/tmp/julia:/opt/julia-depot: JULIA_PKG_OFFLINE=true HOME=/tmp
COPY warm /opt/hep/warm
RUN set -e; HOME=/root; cd /opt/hep/warm/go && GOCACHE=/opt/gocache go test -c -o /dev/null . ; \
    JULIA_DEPOT_PATH=/opt/julia-depot julia --startup-file=no -e 'using Test; using Printf; using Dates'; \
    chmod -R a+rX /opt/gocache /opt/julia-depot; \
    /opt/hep/bin/hep-versions > /opt/hep/versions.txt; cat /opt/hep/versions.txt
RUN apt-get update --snapshot ${SNAPSHOT} \
    && apt-get install -y --no-install-recommends erlang-dev=1:27.3.4.6+dfsg-1ubuntu0.2 \
    && rm -rf /var/lib/apt/lists/*
COPY sandbox_main.py /opt/hep/sandbox_main.py
USER 65534:65534
WORKDIR /tmp
