"""Runs one checked-in fixture file as an executable target."""

def _fixture_runner_impl(ctx):
    output = ctx.actions.declare_file(ctx.label.name + ".sh")
    ctx.actions.symlink(output = output, target_file = ctx.file.src, is_executable = True)
    return [DefaultInfo(executable = output)]

fixture_runner = rule(
    implementation = _fixture_runner_impl,
    attrs = {"src": attr.label(allow_single_file = True, mandatory = True)},
    executable = True,
)
