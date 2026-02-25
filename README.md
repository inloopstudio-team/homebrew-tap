# inloopstudio-team/tap

A Homebrew tap for Inloop Studio tools.

## Installation

```bash
# Add the tap
brew tap inloopstudio-team/tap

# Install inloop-brain
brew install inloop-brain
```

## Available Formulae

### `inloop-brain`

Command-line interface for the Inloop Brain Access Kit.

- **Description**: A simple command-line tool that sends prompts to the Inloop Brain Access Kit API and returns responses
- **Homepage**: https://inloop.studio
- **GitHub**: https://github.com/inloopstudio-team/inloop-brain

#### Usage

```bash
# Set your API key via environment variable
export INLOOP_BRAIN_API_KEY="your-api-key"

# Send a prompt
echo "Hello, world!" | inloop-brain

# Or with options
echo "Your prompt here" | inloop-brain --model inloop-brain --system "Be helpful"
```

See `inloop-brain --help` for all available options.

---

## Contributing

To contribute or report issues, please visit the respective project repositories.

## License

Each formula respects the license of its corresponding project.
