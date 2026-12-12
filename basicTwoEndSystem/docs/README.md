# basicTwoEndSystem: topology and virtual links

- [Combined topology, VL table and routes (PDF)](network-description.pdf)
- [Editable vector topology (SVG)](topology.svg)
- [VL table with implementation indexes and routes (CSV)](virtual-link-description.csv)

Derived from `basicTwoEndSystem.ned`, `basicTwoEndSystem.ini` and the configured routing tables. The documentation describes configured traffic, not measured or guaranteed latency.

Both redundancy planes are validated to have matching physical connections and route tables. Diagram E labels and NED ES indexes are shown separately to prevent naming confusion.

Regenerate from the AFDX repository root with Python and `reportlab` installed:

```sh
python3 scripts/generate_network_docs.py --network basicTwoEndSystem
```
