FROM dart:stable AS build

WORKDIR /app

RUN dart pub global activate dart_frog_cli
ENV PATH="/root/.pub-cache/bin:${PATH}"

COPY pubspec.* ./
RUN dart pub get

COPY . .

RUN dart_frog build
WORKDIR /app/build
RUN dart pub get
RUN dart build cli -t bin/server.dart -o /dist

FROM scratch
COPY --from=build /runtime/ /
COPY --from=build /dist/bundle/ /app/

EXPOSE 10000
CMD ["/app/bin/server"]