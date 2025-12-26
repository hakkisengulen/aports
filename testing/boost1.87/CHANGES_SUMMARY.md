# Boost 1.87 Alpine Linux Build Fixes for x86 and RISC-V

## Issues Identified
1. Missing `python-syntax-warning.patch` that was present in boost1.84
2. Stacktrace library build failures on x86 architecture (similar to boost1.86 issues)
3. Potential stacktrace issues on RISC-V architecture

## Changes Made

### 1. Added Missing Patch
- Added `python-syntax-warning.patch` to the source list
- Updated sha512sums to include the new patch

### 2. Architecture-Specific Stacktrace Handling
- Modified `_set_options()` function to conditionally disable stacktrace on problematic architectures
- Added conditional build options:
  ```bash
  case "$CARCH" in
      x86|riscv64) _options="$_options --without-stacktrace" ;;
  esac
  ```

### 3. Updated Library List
- Made stacktrace libraries conditional based on architecture
- Removed `stacktrace_basic` and `stacktrace_noop` from the default library list
- Added them back only for architectures that don't have issues

## Files Modified
- `APKBUILD` - Main build script with all fixes
- `python-syntax-warning.patch` - Added from boost1.84

## Expected Results
These changes should allow boost 1.87 to build successfully on:
- x86 (32-bit) systems
- RISC-V 64-bit systems
- All other architectures (unchanged behavior)

The fixes are based on known issues with boost stacktrace libraries on certain architectures and follow the pattern used in working boost1.84 package.