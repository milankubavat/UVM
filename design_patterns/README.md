# Software Design Patterns in UVM 1.2

Focused, self-contained UVM 1.2 examples demonstrating **Structural and Behavioral design patterns beyond what the UVM Base Class Library provides out of the box** (excluding Creational patterns and UVM built-ins like `uvm_factory`, `uvm_analysis_port`, `uvm_callback`, and `uvm_report_catcher`).

Every example uses **one declaration per file**, compiles cleanly with **SV++** (`sv++ -uvm`), and passes **`svlang lint --no-config --strict-waivers --conformance`** with zero errors and zero warnings.

## Pattern Catalog

| Directory | Pattern | Category | Practical UVM / DV Use Case | Test Name |
| :--- | :--- | :--- | :--- | :--- |
| `01_strategy/` | **Strategy** | Behavioral | Swapping scoreboard comparison algorithms (`In-Order`, `Out-of-Order Tag`, `Masked`) at runtime | `strategy_test` |
| `02_state/` | **State (OOP FSM)** | Behavioral | Replacing giant `case(state)` protocol FSMs (`IDLE -> TRAINING -> ACTIVE -> RECOVERY`) with modular state classes | `state_test` |
| `03_decorator/` | **Decorator** | Structural | Dynamically stacking optional codec transforms (`Raw -> Checksum -> Scramble -> Framing`) without $2^N$ subclasses | `decorator_test` |
| `04_chain_of_responsibility/` | **Chain of Responsibility** | Behavioral | Composable multi-layer packet parser (`L2 -> VLAN -> IPv4 -> Payload`) where optional layers activate or skip transparently | `cor_test` |
| `05_mediator/` | **Mediator** | Behavioral | Coordinating credit flow, RX backpressure, and power gating across TX, RX, and PWR peers with zero peer-to-peer coupling | `mediator_test` |
| `06_specification/` | **Specification** | Behavioral | Fluent boolean predicates (`and_with` / `or_with` / `negated`) for readable scoreboard filtering and checker qualification | `spec_test` |

## Quick Start

```bash
cd design_patterns

# Run all 6 design pattern simulations on SV++
python3 run.py

# Run svlang lint + UVM Methodology Guide conformance across all 6 patterns
python3 run.py --lint

# Run a single pattern
python3 run.py -p 01_strategy
python3 run.py -p 04_chain_of_responsibility --lint
```
