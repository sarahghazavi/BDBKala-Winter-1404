from pathlib import Path
import shlex
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]


class DocumentedGeneratorTests(unittest.TestCase):
    def test_all_documented_generator_entry_points_and_options(self):
        commands = [shlex.split(line) for line in (ROOT / "Phase2/README.md").read_text().splitlines()
                    if line.startswith("python3 ")]
        self.assertEqual(len(commands), 14)
        for command in commands:
            with self.subTest(script=command[1]):
                result = subprocess.run([sys.executable, str(ROOT / command[1]), "--help"],
                                        cwd=ROOT, text=True, capture_output=True, check=True)
                for argument in command[2:]:
                    if argument.startswith("--"):
                        self.assertIn(argument, result.stdout)
                self.assertEqual(result.stderr, "")


if __name__ == "__main__":
    unittest.main()
