# Genesis

A Clarity smart contract project using Clarinet development tools and testing framework.

## Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity smart contract development tool
- [Node.js](https://nodejs.org/) - For running tests
- [Git](https://git-scm.com/) - For version control

## Setup

1. Clone the repository:
```sh
git clone <repository-url>
cd Genesis
```

2. Install dependencies:
```sh
npm install
```

## Development

This project uses Clarinet for Clarity smart contract development and testing.

### Available Commands

- Check contracts for errors:
```sh
clarinet check
```

- Run tests:
```sh
npm test
```

- Run tests with coverage and cost reporting:
```sh
npm run test:report
```

- Watch mode (automatically run tests on file changes):
```sh
npm run test:watch
```

## Project Structure

```
├── contracts/       # Clarity smart contracts
├── tests/          # Test files
├── settings/       # Network configuration files
└── Clarinet.toml   # Project configuration
```

## Testing

Tests are written using Vitest and the Clarinet SDK. The test environment