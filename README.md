# Debian Repository Hosted on GitHub

A GPG-signed Debian package repository hosted on GitHub Pages.

## Install Packages

On Ubuntu or Debian, install the prerequisites:

```bash
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg
```

Add the repository's public GPG key:

```bash
sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://ruyangshou.github.io/deb-repo/KEY.gpg \
    | gpg --dearmor \
    | sudo tee /etc/apt/keyrings/github-ruyangshou.gpg > /dev/null

sudo chmod 644 /etc/apt/keyrings/github-ruyangshou.gpg
```

Add the APT repository:

```bash
echo "deb [signed-by=/etc/apt/keyrings/github-ruyangshou.gpg] https://ruyangshou.github.io/deb-repo ./" \
    | sudo tee /etc/apt/sources.list.d/github-ruyangshou.list
```

Install `plexus-workbench`:

```bash
sudo apt-get update
sudo apt-get install -y plexus-workbench
```

To upgrade later:

```bash
sudo apt-get update
sudo apt-get install --only-upgrade plexus-workbench
```

## Publish Packages

### Prerequisites

Install the required tools:

```bash
sudo apt-get install -y git gnupg dpkg-dev apt-utils
```

Import the repository's existing GPG private key:

```bash
gpg --import /path/to/your/secret.key
```

### Publish a new package

Clone the repository:

```bash
git clone git@github.com:ruyangshou/deb-repo.git
cd deb-repo
```

Copy the `.deb` package into the repository:

```bash
cp /path/to/plexus-workbench_1.0.0_amd64.deb .
```

Regenerate the package index, sign the repository, and push to GitHub using the existing helper script:

```bash
./refresh.sh
```

Once GitHub Pages publishes the changes, users can install or upgrade the package with APT.

## References

- [APT URL](https://ruyangshou.github.io/deb-repo/)
- [Original tutorial](https://assafmo.github.io/2019/05/02/ppa-repo-hosted-on-github.html)
