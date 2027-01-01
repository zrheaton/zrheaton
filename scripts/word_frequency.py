"""Count words in a UTF-8 text file. Example: python word_frequency.py notes.txt"""
import argparse
import string
from collections import Counter
from pathlib import Path


def remove_punctuation(word):
    return ''.join(char for char in word if char not in string.punctuation)


def word_counts(lines):
    counts = Counter()
    for line in lines:
        for word in line.lower().split():
            cleaned = remove_punctuation(word)
            if cleaned:
                counts[cleaned] += 1
    return counts


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("text_file", type=Path)
    args = parser.parse_args()
    with args.text_file.open(encoding="utf-8-sig") as source:
        for word, count in word_counts(source).most_common():
            print(word, count)
