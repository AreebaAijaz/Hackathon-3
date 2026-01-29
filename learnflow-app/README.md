# LearnFlow App

AI-powered learning platform for Hackathon III - Reusable Intelligence and Cloud-Native Mastery.

## Overview

LearnFlow is a cloud-native application that uses AI agents to provide personalized learning experiences for developers. Built on Kubernetes with event-driven architecture.

## Structure

```
.claude/skills/           # Local skill definitions
```

## Architecture

- **Platform**: Kubernetes (Minikube for development)
- **Event System**: Kafka + Dapr
- **Services**: FastAPI microservices
- **Agents**: 6 specialized AI agents (Triage, Concepts, Code Review, Debug, Exercise, Progress)
- **Deployment**: Helm charts + Argo CD

## Status

Phase 1: Foundation & Setup (In Progress)
