# Rebeca Python Toolkit
This is the Rebeca python runtime. It is an embeddable verion of Rebeca written entirely in Python. The rebeca language and its tools facilitate verification of actor models within a controlled discrete environment definition. To extend the utility of the models RebecaPy introduces the same actors as embeddable versions in complex uncertain environment, for example a simulation running a world model. Here, hundreds of actors, environmental factors, traffic models, regulatory protocols and the likes may be tested in concert to evaluate situations that closely emulate the real world. 

All source code should be placed in the `src/` directory.

## Contributing to RebecaPy
Note that the package is pre-release and experimental. Your feedback on improvements and bugs would be much appreciated.


## Getting Started

1. Install dependencies:
   ```bash
   python -m pip install -U pip
   python -m pip install -r requirements.txt
   ```
2. Run the a sample:
   ```bash
   python apps/rebeca/rebeca.py samples/basics/helloworld.rebeca
   ```

## Docker

The easiest way to run Rebeca programs with Docker is using the wrapper script:

```bash
./rebeca.sh myfile.rebeca
./rebeca.sh --build myfile.rebeca   # rebuild image before running
./rebeca.sh --help                  # show all options
```

The script auto-builds the image on first use and handles file mounting automatically.

### Manual Docker commands

```bash
# Build
docker build -t rebecapy .

# Run bundled samples
docker run rebecapy
docker run rebecapy samples/basics/list.rebeca

# Run your own file
docker run --rm -v $(pwd):/work:ro rebecapy /work/myfile.rebeca

# Using Docker Compose
docker compose run rebecapy samples/basics/helloworld.rebeca
```

> The image supports both ARM64 (Apple Silicon) and AMD64 (Intel) architectures.
> For cross-platform builds: `docker buildx build --platform linux/amd64,linux/arm64 -t rebecapy .`

## Project Structure

- `src/` - Source code
- `requirements.txt` - Python dependencies
- `README.md` - Project documentation
- `docs/packages` - [Class library](docs/packages/classes.md)
- `samples/` - [Rebeca samples](samples/README.md)
