#!/usr/bin/env python3
"""Render the AltStore source manifest (docs/apps.json) from its template."""

import argparse
import datetime as dt
import json
from pathlib import Path


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", default="1.0.0")
    parser.add_argument("--build", default="1")
    parser.add_argument("--size", type=int, required=True)
    parser.add_argument("--sha256", required=True)
    parser.add_argument("--date", default=dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat().replace("+00:00", "Z"))
    parser.add_argument("--out", default=None)
    args = parser.parse_args()

    root = Path(__file__).resolve().parent.parent
    template = (root / "altstore" / "apps.json.template").read_text(encoding="utf-8")
    rendered = (
        template.replace("{{VERSION}}", args.version)
        .replace("{{BUILD}}", args.build)
        .replace("{{DATE}}", args.date)
        .replace("{{SIZE}}", str(args.size))
        .replace("{{SHA256}}", args.sha256.lower().strip())
    )
    data = json.loads(rendered)
    out = Path(args.out) if args.out else root / "docs" / "apps.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Wrote {out} (version={args.version}, size={args.size}, sha256={args.sha256.lower().strip()})")


if __name__ == "__main__":
    main()
