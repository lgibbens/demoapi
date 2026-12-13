FROM registry.redhat.io/ubi9/python-314-minimal:9.9-1796914464
COPY --from=ghcr.io/astral-sh/uv:0.6 /uv /usr/local/bin/uv

USER 0
WORKDIR /src
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-install-project --no-python-downloads
COPY app ./app
RUN chown -R 1001:0 /src && chmod -R g=u /src

FROM registry.redhat.io/ubi9/python-314-minimal:9.9-1796914464
WORKDIR /src
COPY --from=build --chown=1001:0 /src /src
USER 1001
ENV PATH="/src/.venv/bin:$PATH"
CMD ["fastapi", "run", "app/main.py", "--host", "0.0.0.0", "--port", "8080"]
