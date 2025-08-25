# Architecture Decision Records (ADR)

This document tracks the architectural decisions made during the development of the Airline Platform.

## ADR-001: Microservices Architecture

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need to build a scalable airline booking platform
**Decision**: Use Spring Boot microservices with clear domain boundaries
**Consequences**: 
- ✅ Better scalability and independent deployment
- ✅ Technology diversity per service
- ✅ Easier team organization
- ❌ Increased complexity in service communication
- ❌ Distributed data management challenges

## ADR-002: GraphQL at the Edge

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need flexible API for frontend consumption
**Decision**: Use Netflix DGS GraphQL at the API Gateway level
**Consequences**:
- ✅ Single endpoint for all data needs
- ✅ Reduced over-fetching and under-fetching
- ✅ Strong typing and introspection
- ❌ Learning curve for GraphQL
- ❌ Potential N+1 query issues

## ADR-003: Java 21 and Spring Boot 3

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need modern, performant backend technology
**Decision**: Use Java 21 with Spring Boot 3.3+
**Consequences**:
- ✅ Latest LTS Java features (virtual threads, pattern matching)
- ✅ Spring Boot 3 with native support
- ✅ Long-term support and stability
- ❌ Requires Java 21+ runtime

## ADR-004: Angular 17+ Frontend

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need modern, responsive frontend framework
**Decision**: Use Angular 17+ with NgRx and Apollo GraphQL
**Consequences**:
- ✅ TypeScript for type safety
- ✅ NgRx for predictable state management
- ✅ Angular Material for consistent UI
- ❌ Steeper learning curve compared to React/Vue

## ADR-005: MySQL per Service

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need data persistence with ACID properties
**Decision**: Use MySQL 8 with separate databases per service
**Consequences**:
- ✅ Data isolation between services
- ✅ Independent schema evolution
- ✅ ACID compliance
- ❌ Distributed transactions complexity
- ❌ Data consistency challenges

## ADR-006: Docker and Kubernetes

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need containerization and orchestration
**Decision**: Use Docker for containers and Kubernetes for orchestration
**Consequences**:
- ✅ Consistent deployment across environments
- ✅ Scalability and high availability
- ✅ Industry standard
- ❌ Complexity in setup and maintenance

## ADR-007: JWT Authentication

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need stateless authentication across microservices
**Decision**: Use JWT with HS256 for MVP
**Consequences**:
- ✅ Stateless authentication
- ✅ No session storage needed
- ✅ Easy to implement
- ❌ Token size overhead
- ❌ Cannot revoke tokens easily

## ADR-008: Resilience4j Circuit Breakers

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need fault tolerance in distributed system
**Decision**: Use Resilience4j for circuit breakers, timeouts, and retries
**Consequences**:
- ✅ Prevents cascade failures
- ✅ Improves system resilience
- ✅ Configurable fallback strategies
- ❌ Additional complexity in configuration

## ADR-009: Redis for Rate Limiting

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need to protect APIs from abuse
**Decision**: Use Redis for IP-based rate limiting
**Consequences**:
- ✅ Fast in-memory storage
- ✅ Distributed rate limiting
- ✅ Configurable per route
- ❌ Additional infrastructure dependency

## ADR-010: GitHub Actions CI/CD

**Date**: 2024-12-19
**Status**: Accepted
**Context**: Need automated testing and deployment
**Decision**: Use GitHub Actions for CI/CD pipeline
**Consequences**:
- ✅ Integrated with GitHub
- ✅ Free for public repositories
- ✅ YAML-based configuration
- ❌ Limited to GitHub ecosystem
