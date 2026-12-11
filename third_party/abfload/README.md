# abfload (vendored)

Third-party ABF (Axon Binary File) reader used by `YlabNanopore`. Bundled here so users do not need a separate download from MATLAB File Exchange.

- **File**: `abfload.m` (unmodified copy, 1563 lines)
- **Origin**: <https://github.com/fcollman/abfload>, also published on MATLAB Central File Exchange as [abfload](https://www.mathworks.com/matlabcentral/fileexchange/6190-abfload) by Harald Hentschke
- **Contributors** (as listed in the source header): Harald Hentschke, Forrest Collman, Ulrich Egert (`pvpmod.m`), Michael Rabenstein
- **License**: BSD 2-Clause — see [`LICENSE`](LICENSE). This license applies to `abfload.m` only; the rest of the repository is MIT licensed.
- **SHA-256**: `a86342fbc1de9f4267747b2bfcf91291e8d349b10f0e4447d460c830dd2c6c30`

## Usage

No additional dependency files are needed (`pvpmod` is a local function inside `abfload.m`). Add the directory to the MATLAB path before launching the app:

```matlab
addpath(genpath('third_party/abfload'))
YlabNanopore
```

The app calls `abfload(file_path)` and uses the returned sampling interval. CSV/XLS/XLSX inputs do not use this function.

Do not edit `abfload.m` in place. Upstream fixes should be applied as a separate vendored update with the license and checksum kept in sync.
