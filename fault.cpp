#include <cmath>
#include <iostream>
#include <iomanip>
#include <stdexcept>
#include <string>
// Balanced three-phase bolted fault, Thevenin impedance per phase.
double fault(double v,double r,double x){
 if(!std::isfinite(v)||!std::isfinite(r)||!std::isfinite(x)||v<=0||r<0||x<0||std::hypot(r,x)==0) throw std::invalid_argument("Invalid voltage or impedance");
 return v/(std::sqrt(3.0)*std::hypot(r,x));
}
int main(int argc,char** argv){try{
 if(argc==2 && std::string(argv[1])=="--test"){
  int count=0; auto check=[&](bool ok){if(!ok) throw std::runtime_error("Test failed"); ++count;};
  check(std::abs(fault(400,.03,.04)-4618.8021535)<1e-5);
  check(std::abs(fault(400,.06,.08)-fault(400,.03,.04)/2)<1e-8);
  check(std::abs(fault(800,.03,.04)-2*fault(400,.03,.04))<1e-8);
  for(auto r:{0.0,-1.0}){bool caught=false;try{fault(400,r,0);}catch(const std::invalid_argument&){caught=true;}check(caught);}
  check(fault(400,.03,.04)<6000); std::cout<<count<<" C++ tests passed\n";return 0;
 }
 if(argc!=5){std::cerr<<"Usage: fault voltage_V R_ohm X_ohm breaker_kA\n";return 2;}
 double v=std::stod(argv[1]),r=std::stod(argv[2]),x=std::stod(argv[3]),rating=std::stod(argv[4]);
 if(!std::isfinite(rating)||rating<=0)throw std::invalid_argument("Invalid breaker rating");
 double ka=fault(v,r,x)/1000;
 std::cout<<std::fixed<<std::setprecision(4)<<"Fault current (kA): "<<ka<<"\nCapacity comparison: "<<(rating>=ka?"rating >= calculated current":"rating < calculated current")<<"\nNot a complete protection design or equipment approval.\n";
 }catch(const std::exception& e){std::cerr<<e.what()<<'\n';return 1;}}
