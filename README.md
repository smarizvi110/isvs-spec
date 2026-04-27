# Interactive Semantic Video Seeking (ISVS) 
**A Proposed Architecture for Non-Linear, Agentic Media Navigation**

[![Status: Research Proposal](https://img.shields.io/badge/Status-Research_Proposal-blue)](#)
[![Domain: Systems, ML & HCI](https://img.shields.io/badge/Domain-Systems_%7C_ML_%7C_HCI-success)](#)

**[Read the Full Specification (PDF)](./ISVS_Specification.pdf)**

**[LaTeX Build and Repository Details](./BUILD.md)**

## Overview
Standard video navigation interfaces rely on linear time-scalar scrubbing. This project proposes **ISVS**, a framework that redefines video navigation as a probabilistic vector search over a Riemannian (hyperbolic) semantic graph. 

By utilizing a Tri-Tiered Architecture (Bitstream Parsing $\rightarrow$ Edge SVLMs $\rightarrow$ Cloud Multimodal Indexing), ISVS decouples semantic navigation from strict chronological constraints, minimizing network backhaul while enabling highly precise, intent-driven video retrieval.

## Key Architectural Points
1. **Zero-Decode Bitstream Analysis:** Proxies deep semantic features (Visual Entropy, Kinetic Energy) by parsing NAL units (and DASH/HLS VBR manifests for DRM-protected streams) at the edge, bypassing expensive pixel-reconstruction.
2. **Hyperbolic Graph Topology:** Embeds hierarchical video relationships into a Poincaré ball ($\mathbb{B}^d$), significantly reducing geometric distortion compared to standard Euclidean retrieval.
3. **POMDP-Driven Active Planning:** Models user seeking as a Partially Observable Markov Decision Process, utilizing Monte Carlo Tree Search (MCTS) to actively suggest "Wildcard" navigational jumps that minimize Time-to-Content (TTC).

## Research Objectives
This repository contains the foundational system specification for my prospective Master's/PhD research. The immediate research roadmap focuses on:
* Validating bandwidth reduction metrics via edge-deployed sub-4-bit SVLM quantization.
* Benchmarking hyperbolic graph traversal logic against standard bi-encoder (CLIP/Video-ColBERT) baselines on datasets like LSDBench.

## Repository Structure
* [`ISVS_Specification.pdf`](./ISVS_Specification.pdf) - The compiled formal specification.
* [`src/`](./src) - The complete XeLaTeX source and bibliography.
* [`BUILD.md`](./BUILD.md) - LaTeX build instructions and repository layout details.

## Contact
Syed Muhammad Aqdas Rizvi \
BS CS, LUMS (2025) \
[s.muhammadaqdasrizvi@gmail.com](mailto:s.muhammadaqdasrizvi@gmail.com) | [smarizvi110.com](https://smarizvi110.com)