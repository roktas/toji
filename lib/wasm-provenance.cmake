file(SHA256 "processor.mjs" loader_digest)
file(SHA256 "processor.wasm" module_digest)
file(WRITE "processor-provenance.json.tmp"
  "{\n  \"emscripten\": ${EMSCRIPTEN_VERSION},\n  \"files\": {\n"
  "    \"processor.mjs\": \"${loader_digest}\",\n    \"processor.wasm\": \"${module_digest}\"\n  }\n}\n")
file(RENAME "processor-provenance.json.tmp" "processor-provenance.json")
