# crs-voyager : Cyber Reasoning System (CRS) for bug-fixing with OpenSource LLMs

**crs-voyager** is a bug-fixing CRS that integrates with the [OSS-CRS framework](https://github.com/ossf/oss-crs).
This first instance of the crs-voyager project is based on the Claude codex leak [claw-code]() but the architecture is designed to be LLM-agnostic. It should support future open-source models.  

> **Note**
>
> This repository was created for educational purposes as I learn about Cyber Reasoning Systems. The code here is experimental and not intended for production use. If you are looking to build a production-ready CRS, please take inspiration from official CRS implementation within the [OSS-CRS framework](https://github.com/ossf/oss-crs).

## Prerequisites

Python ≥ 3.10, Docker, Git and ['uv'](https://github.com/astral-sh/uv), plus a local clone of OSS-CRS and an OSS-Fuzz-format target. See the [OSS-CRS quick start guide](https://github.com/ossf/oss-crs#quick-start).

