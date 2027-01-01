"""Preview a literal edit. Example: python preview_replacement.py notes.txt old new"""
from argparse import ArgumentParser
from difflib import unified_diff
from pathlib import Path


def replace_word(original_text, old_word, new_word):
    """Replace case-sensitive substrings, including matches inside larger words."""
    if not old_word:
        raise ValueError("Search text cannot be empty")
    return original_text.replace(old_word, new_word)


def preview(text, old, new):
    result = replace_word(text, old, new)
    return unified_diff(text.splitlines(), result.splitlines(),
                        fromfile="original", tofile="preview", lineterm="")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("path", type=Path)
    parser.add_argument("old")
    parser.add_argument("new")
    args = parser.parse_args()
    if not args.old:
        parser.error("Search text cannot be empty")
    source = args.path.read_text(encoding="utf-8-sig")
    for line in preview(source, args.old, args.new):
        print(line)
