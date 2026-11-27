"""Steady-state single-phase transformer model; illustrative inputs, not field data."""
import argparse, csv, sys, math

def performance(kva, pf, core_w, copper_w, load):
    if not all(map(math.isfinite,(kva,pf,core_w,copper_w,load))) or kva<=0 or not 0<pf<=1 or min(core_w,copper_w,load)<0:
        raise ValueError('Invalid transformer parameters')
    output=kva*1000*pf*load
    copper=copper_w*load**2
    losses=core_w+copper
    return output,copper,losses,100*output/(output+losses) if output+losses else 0

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name,default in [('kva',100),('pf',.8),('core-w',500),('copper-w',1500)]: p.add_argument('--'+name,type=float,default=default)
    a=p.parse_args(); w=csv.writer(sys.stdout); w.writerow(['load_fraction','output_W','copper_loss_W','total_loss_W','efficiency_pct'])
    for x in [0,.25,.5,.75,1,1.25]: w.writerow([x,*[round(v,4) for v in performance(a.kva,a.pf,a.core_w,a.copper_w,x)]])
if __name__=='__main__': main()
