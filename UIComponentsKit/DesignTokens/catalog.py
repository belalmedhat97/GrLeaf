"""Export the package's native token definitions in the DTCG 2025.10 format."""
import argparse
import json
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "Sources/UIComponentsKit"
OUTPUT = HERE / "UIComponentsKit.tokens.json"


def swift(name):
    return (SOURCE / "Tokens" / (name + ".swift")).read_text()


def token(value):
    return {"$value": value}


def dimension(value):
    return token({"value": value, "unit": "px"})


def layout():
    source = swift("Layout")
    scale = {key: int(n) for key, n in re.findall(r"(\w+) = (\d+)", source)}
    sizes = {key: dimension(n) for key, n in scale.items()}
    components = {}
    for key, expression in re.findall(r"static let (\w+) = (.+)", source):
        match = re.fullmatch(r"Value\.(\w+)\.rawValue(?: ([+-]) Value\.(\w+)\.rawValue)?", expression)
        if not match:
            raise ValueError(expression)
        first, op, second = match.groups()
        if op:
            value = scale[first] + (1 if op == "+" else -1) * scale[second]
            components[key] = dimension(value)
        else:
            components[key] = token("{layout.scale." + first + "}")
    return {"$type": "dimension", "scale": sizes, "components": components}


def channel(value):
    return int(value, 16) / 255 if value.startswith("0x") else float(value)


def colors():
    palette = {}
    for path in sorted((SOURCE / "Resources").rglob("*.colorset/Contents.json")):
        words = path.parent.stem.split(".")
        key = words[0] + "".join(word.title() for word in words[1:])
        if key in palette:
            raise ValueError(f"Duplicate color asset: {key}")
        entry, = json.loads(path.read_text())["colors"]
        color = entry["color"]
        space = color["color-space"]
        parts = color["components"]
        if space == "extended-gray":
            space = "srgb"
            rgb = [channel(parts["white"])] * 3
        else:
            rgb = [channel(parts[c]) for c in ("red", "green", "blue")]
        palette[key] = token({"colorSpace": space, "components": rgb, "alpha": channel(parts["alpha"])})

    result = {"$type": "color", "palette": palette}
    stack = [result]
    for line in swift("Colors").splitlines():
        if group := re.search(r"public enum (\w+) ", line):
            name = group[1]
            if name != "Colors":
                stack.append(stack[-1].setdefault(name[0].lower() + name[1:], {}))
        elif line.strip() == "}" and len(stack) > 1:
            stack.pop()
        elif "static let" in line:
            key, asset = re.findall(r"static let (\w+) = Color\(\.(\w+)\)", line)[0]
            stack[-1][key] = token("{color.palette." + asset + "}")

    chat = swift("ChatColors")
    for mode in ("light", "dark"):
        result[mode] = {}
        for key, body in re.findall(r"static let (\w+) = adaptive\((.*?)\)", chat, re.S):
            group, role = re.findall(mode + r": Tokens.Colors\.(\w+)\.(\w+)", body)[0]
            result[mode][key] = token("{color." + group.lower() + "." + role + "}")
    opacity = float(re.findall(r"Texts.secondary.opacity\(([\d.]+)\)", chat)[0])
    secondary = result["texts"]["secondary"]["$value"][1:-1].split(".")[-1]
    result["outline"] = token(dict(palette[secondary]["$value"], alpha=opacity))
    return result


def fonts():
    faces = re.findall(r'case \.\w+: "(Inter-[^"]+)"', swift("Typographies"))
    weights = {"Regular": 400, "Medium": 500, "SemiBold": 600, "Bold": 700, "ExtraBold": 800, "Black": 900}
    for face in faces:
        if not (SOURCE / "Resources/Fonts" / (face + ".otf")).is_file():
            raise ValueError(face)
    if set(faces) != {"Inter-" + w + i for w in weights for i in ("", "Italic")} - {"Inter-RegularItalic"} | {"Inter-Italic"}:
        raise ValueError("Check Inter weight mappings")
    return {"family": {"$type": "fontFamily", "$value": "Inter"},
            "weight": {"$type": "fontWeight", **{k: token(v) for k, v in weights.items()}}}


def validate(root):
    # This profile covers only the types and whole-token references we emit.
    leaves = {}

    def visit(group, prefix="", inherited=None):
        kind = group.get("$type", inherited)
        if "$value" in group:
            if set(group) - {"$type", "$value"}:
                raise ValueError(prefix)
            leaves[prefix] = (kind, group["$value"])
            return
        for key, child in group.items():
            if key == "$type":
                continue
            if not key or key.startswith("$") or any(c in key for c in ".{}"):
                raise ValueError(key)
            visit(child, f"{prefix}.{key}" if prefix else key, kind)

    visit(root)
    for path, (kind, value) in leaves.items():
        seen = {path}
        while isinstance(value, str) and value.startswith("{"):
            target = value[1:-1]
            if not value.endswith("}") or target in seen or target not in leaves or leaves[target][0] != kind:
                raise ValueError(f"Invalid reference at {path}: {value}")
            seen.add(target)
            value = leaves[target][1]
        if kind == "color":
            valid = (value["colorSpace"] in ("srgb", "display-p3") and len(value["components"]) == 3
                     and all(type(n) in (int, float) and 0 <= n <= 1 for n in value["components"] + [value["alpha"]]))
        elif kind == "dimension":
            valid = value["unit"] == "px" and type(value["value"]) in (int, float)
        elif kind == "fontWeight":
            valid = type(value) is int and 1 <= value <= 1000
        elif kind == "fontFamily":
            valid = isinstance(value, str) and bool(value)
        else:
            valid = False
        if not valid:
            raise ValueError(path)
    return len(leaves)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="Regenerate the checked-in JSON")
    args = parser.parse_args()
    catalog = {"color": colors(), "layout": layout(), "font": fonts()}
    count = validate(catalog)
    encoded = json.dumps(catalog, indent=2, allow_nan=False) + "\n"
    if args.write:
        OUTPUT.write_text(encoded)
    if OUTPUT.read_text() != encoded:
        raise SystemExit("Catalog differs from native tokens. Review changes and run catalog.py --write.")
    print(f"Validated {count} tokens against UIComponentsKit.")
