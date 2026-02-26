This repo is meant to contain the build and configuration for a podman image for
running the pi coding agent in an isolated container, run locally with podman.

The following tools should be built in by default:
* [pi-coding-agent](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent)
* [uv](https://docs.astral.sh/uv/)
* [rust installed using rustup](https://rustup.rs/)

The directory where the container is run from should be mapped to a similarly
named directory in the home directory of the container. That directory should
also be the current working directory of the container.

Also, the `~/.pi` configuration directory should be mounted between the host
machine and the container.

We'll want to be able to run the container directly into a `pi`` session, passing
any start configs that we might pass to `pi`. We can do that with a script,
which we can install to our host machine's fish config so that from anywhere, we
can start up a new interactive container.
