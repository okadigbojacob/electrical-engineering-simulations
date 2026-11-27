import unittest,math
from transformer import performance
from feeder import feeder
class Models(unittest.TestCase):
 def test_full_load(self): self.assertAlmostEqual(performance(100,.8,500,1500,1)[3],80000/82000*100)
 def test_half_load(self): self.assertEqual(performance(100,.8,500,1500,.5)[1],375)
 def test_no_load(self): self.assertEqual(performance(100,.8,500,1500,0)[2],500)
 def test_bad_transformer(self):
  with self.assertRaises(ValueError): performance(100,2,500,1500,1)
 def test_feeder(self):
  d,p,l=feeder(400,100,.8,.4,.08,.1); self.assertAlmostEqual(d,math.sqrt(3)*100*.0368); self.assertAlmostEqual(l,1200)
 def test_zero_current(self): self.assertEqual(feeder(400,0,.8,.4,.08,.1),(0,0,0))
 def test_scaling(self):
  a=feeder(400,50,.8,.4,.08,.1); b=feeder(400,100,.8,.4,.08,.1); self.assertAlmostEqual(b[0],2*a[0]); self.assertAlmostEqual(b[2],4*a[2])
 def test_bad_feeder(self):
  with self.assertRaises(ValueError): feeder(0,100,.8,.4,.08,.1)
if __name__=='__main__': unittest.main(verbosity=2)
