"""Registers the shared host LLVM toolchain repositories."""

load("@toolchains_llvm//toolchain:rules.bzl", "llvm_toolchain")

def _host_llvm_impl(_module_ctx):
    llvm_toolchain(name = "llvm_toolchain", llvm_version = "18.1.8")

host_llvm = module_extension(implementation = _host_llvm_impl)
