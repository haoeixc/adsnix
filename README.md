# NixOS ARM64 rootfs for DroidSpaces

This repository is a **build recipe**, not a prebuilt rootfs. GitHub Actions builds
an ARM64 NixOS LXC-format tarball and uploads it as a workflow artifact.

## Build

1. Create an empty GitHub repository.
2. Upload these files, preserving `.github/workflows/build.yml`.
3. Open **Actions** → **Build DroidSpaces NixOS ARM64 rootfs** → **Run workflow**.
4. When the job succeeds, open the run and download
   `nixos-droidspaces-aarch64` from **Artifacts**.
5. Copy the `.tar.xz` file to your Android phone.

The workflow uses an ARM64 GitHub-hosted runner. If your GitHub account does not
offer `ubuntu-24.04-arm`, use an ARM64 self-hosted runner or adapt the workflow
for an x86_64 cross-build.

## Import into DroidSpaces

1. First confirm **Settings → Requirements → Check Requirements** passes.
2. In **Containers**, tap **+** → **Install from file**.
3. Select `nixos-droidspaces-aarch64.tar.xz`.
4. For the first test, use a **Privileged** container and keep **Use Sparse Image**
   enabled. Start with the default networking settings.
5. Start the container and inspect its boot log. If it fails, save the complete
   log before changing settings.

## First login

The image does not set a default root password. From the container terminal,
run `passwd` as root to set one.

## Important limitations

- This is an experimental NixOS-on-DroidSpaces recipe, not a tested official
  DroidSpaces image. The LXC image format is used as a rootfs packaging method;
  Android/DroidSpaces boot compatibility still needs testing on the target phone.
- NixOS systemd may require cgroup and namespace behavior that differs between
  Android kernels. A passing DroidSpaces requirements check is necessary but
  does not guarantee this particular NixOS image will boot.
- The workflow verifies that the archive is valid xz and contains `sbin/init`;
  it cannot verify runtime boot on your phone.
- `nix.settings.sandbox = false` is set to avoid Nix build failures where nested
  namespaces are unavailable. It does not turn off DroidSpaces isolation.
