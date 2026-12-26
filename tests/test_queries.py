import unittest
from demo.run_queries import run

class RankingTests(unittest.TestCase):
    def setUp(self):
        self.customer, self.product, self.supplier = run()
    def test_customer_age_groups(self):
        self.assertEqual(self.customer, [("New South Wales", "40-59", 450.0), ("Queensland", "60-79", 320.0)])
    def test_product_rank(self):
        self.assertEqual(self.product[0], ("New South Wales", "Books", 13, 1))
        self.assertEqual(self.product[-1], ("Queensland", "Books", 6, 2))
    def test_supplier_ranking(self):
        self.assertEqual(self.supplier[0], (2024, "Demo Supplier A", 14, 1))
        self.assertEqual(self.supplier[2], (2025, "Demo Supplier B", 12, 1))
