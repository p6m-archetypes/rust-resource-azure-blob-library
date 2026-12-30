local context = Context.new()
-- A fixed name: the crate lands at crates/probe_storage_azure, as a service named "probe" would
-- render it. The library reads `project_name` and nothing else.
context:set("project_name", "probe")
directory.render("contents", context)
require("rust-resource-azure-blob").render(context)
return context
