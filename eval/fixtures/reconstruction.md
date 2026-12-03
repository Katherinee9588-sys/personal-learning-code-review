id: reconstruction
mode: Learning
scope: reconstruction
domain: system
observed:
  - entrypoint calls service.fetch()
  - response is normalised before render
inferred:
  - normalisation probably protects the UI from an envelope mismatch
unknown:
  - whether the remote endpoint actually returns that envelope
exercise: rebuild a minimal fetch-normalise-render slice with one failure test
evidence_status: static fixture only
expected_route: autonomous-reconstruction.md
