"""Balanced three-phase radial feeder approximation; constant current, illustrative data."""
import argparse,csv,sys,math

def feeder(voltage,current,pf,r_per_km,x_per_km,length_km):
    if not all(map(math.isfinite,(voltage,current,pf,r_per_km,x_per_km,length_km))) or voltage<=0 or not 0<pf<=1 or min(current,r_per_km,x_per_km,length_km)<0: raise ValueError('Invalid feeder parameters')
    r=r_per_km*length_km; x=x_per_km*length_km
    drop=math.sqrt(3)*current*(r*pf+x*math.sqrt(1-pf**2))
    return drop,100*drop/voltage,3*current**2*r

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name,default in [('voltage',400),('pf',.8),('r-per-km',.4),('x-per-km',.08),('length-km',.1)]: p.add_argument('--'+name,type=float,default=default)
    a=p.parse_args(); w=csv.writer(sys.stdout); w.writerow(['current_A','drop_V','drop_pct','loss_W'])
    for i in [0,25,50,75,100]: w.writerow([i,*[round(v,4) for v in feeder(a.voltage,i,a.pf,a.r_per_km,a.x_per_km,a.length_km)]])
if __name__=='__main__': main()
