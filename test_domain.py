import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parent))
from domain import evaluate

class DomainTests(unittest.TestCase):
    def test_case_1(self):
        self.assertEqual(evaluate("issued"), 'returned')

    def test_case_2(self):
        self.assertEqual(evaluate("returned"), 'returned')

    def test_invalid(self):
        with self.assertRaises(ValueError):
            evaluate("unknown")

if __name__ == '__main__':
    unittest.main()
