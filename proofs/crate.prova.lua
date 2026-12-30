--- The rendered storage crate compiles.
---
--- The library renders a Cargo crate, not a prompt, so its contract is observed by rendering it
--- into the workspace a service would give it (proofs/fixtures/probe) and type-checking the result
--- in the Rust toolchain image. No host toolchain is invoked: the image build IS the compile check.

local PROBE = "proofs/fixtures/probe"

prova.group("storage_azure crate", { requires = { "docker" } }, function(g)
  g:test("the rendered crate compiles", {
    covers = "docs/design/crate.md#crate-compiles",
  }, function(t)
    local out = archetect.render{
      source = PROBE,
      destination = t:tempdir("probe"),
      defaults = true,
    }
    -- The crate is where a service's workspace globs for it, and nothing is left unrendered: a
    -- build of an empty workspace would pass and prove nothing.
    t:expect_all(function()
      t:expect(out:file("crates/probe_storage_azure/Cargo.toml")):exists()
      t:expect(out:file("crates/probe_storage_azure/src/lib.rs")):exists()
      t:expect(out):is_fully_rendered()
    end)

    local image = docker.build{ context = out.path, dockerfile = "Dockerfile" }
    t:expect(image, "built image"):never():is_nil()
  end)
end)
