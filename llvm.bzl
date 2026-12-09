"""Registers the shared host LLVM toolchain repositories."""

load("@toolchains_llvm//toolchain:rules.bzl", "llvm_toolchain")

def _host_llvm_impl(module_ctx):
    # The pinned Linux LLVM build is selected by OS and architecture.
    # Avoid reading the runner's distribution metadata during generation.
    exec_os = "linux" if module_ctx.os.name.lower() == "linux" else ""
    llvm_toolchain(name = "llvm_toolchain", llvm_version = "18.1.8", exec_os = exec_os)

host_llvm = module_extension(implementation = _host_llvm_impl, os_dependent = True)
