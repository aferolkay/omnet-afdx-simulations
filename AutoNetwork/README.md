# AutoNetwork

An identical copy of the legacy default `src/topology/AutoNetwork.ned` and
`simulations/AutoNetwork.ini`, with local copies of `SW0.txt`, `SW1.txt` and
`ClockDrift.ini`.

The only model/configuration differences are the NED package, explicit imports
of the original `ConnDef` and `Cable` types, and the INI's qualified network type:
`afdx.simulations.networks.AutoNetwork.AutoNetwork`. The root instance remains
`AutoNetwork`; all submodule names, construction order, connections, traffic,
parameters, routing entries and recording settings are preserved.

## Documentation

- [Topology, source-stream/VL tables and receiver routes (PDF)](docs/network-description.pdf)
- [Editable topology (SVG)](docs/topology.svg)
- [Complete source-stream/VL table (CSV)](docs/virtual-link-description.csv)
- [Generation instructions](docs/README.md)
- [Result equivalence report](docs/equivalence-check.json)

There are 23 end systems, two switches per redundancy plane, and 38 distinct VL
IDs across 41 source streams. Four E9 streams share `0x1900`; the tables retain
all four streams and their individual payload sizes.

## Run

After building AFDX and sourcing OMNeT++'s `setenv`, run from this directory so
the relative routing-table filenames resolve to these local copies:

```sh
../../../src/afdx_dbg -u Cmdenv \
  -n ../../../src:../..:../../../third_party/queueinglib:../../../third_party/inet/src \
  -f AutoNetwork.ini -c General --seed-set=0 --sim-time-limit=10.1s
```

The source configuration is unchanged: all sources stop at their local 10 s.
The example adds a simulation stop at 10.1 s, including a drain interval.
`ClockDrift.ini` also retains the original clock-check configurations.

## Verify against the legacy default

From the main AFDX repository root, with the same OMNeT++ environment:

```sh
python3 scripts/verify_autonetwork_copy.py \
  --output-dir /tmp/afdx-autonetwork-check
```

Use an empty output directory. The script runs both networks using the same
binary, seed 0 and 10.1 s limit, and stores separate `legacy/` and `copy/`
directories containing `.vec`, `.sca`, `.vci` and logs. It compares every line
in the `.vec` and `.sca` files, with no rounding or numerical tolerance.

Only run IDs, date/time, process IDs, output directories, the qualified network
type in the run/config headers and the root `typename` parameter are normalized.
Module and statistic names, all vector event numbers/times/values, scalar
values, summary fields, recorder attributes and every other parameter must
match exactly. Raw files therefore have different metadata; their recorded
results are identical. `.vci` files are generated indexes into each `.vec` file,
not an additional set of observations.

The checked-in verification report records the successful full run: 746 vectors,
2,683,221 samples, 1,195 scalar records and 446 statistic summaries (3,122 fields).
Both simulations reached event 8,080,674 at 10.1 s. The raw results from this
check are in `/tmp/afdx-autonetwork-equivalence` on the verification machine;
rerun the command above to regenerate them elsewhere.

To compare existing results without rerunning:

```sh
python3 scripts/verify_autonetwork_copy.py \
  --output-dir /tmp/afdx-autonetwork-check --compare-only
```

The network lives in the `simulations/networks` submodule. The verification and
documentation-generation scripts live in the parent AFDX repository.
